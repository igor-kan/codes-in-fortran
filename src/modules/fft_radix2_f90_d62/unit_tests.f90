module m_fft62_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fft62_types
    use m_fft62_core, only: fft_pow2
    implicit none
contains
    subroutine assert_close_spec(got, expected, tol)
        complex(dp), intent(in) :: got(:), expected(:)
        real(dp), intent(in) :: tol
        if (size(got) /= size(expected)) error stop 'fft size mismatch'
        if (maxval(abs(got - expected)) > tol) error stop 'fft spectrum mismatch'
    end subroutine assert_close_spec

    pure function parseval_gap(x) result(g)
        complex(dp), intent(in) :: x(:)
        real(dp) :: g
        type(fft_res_t) :: r
        r = fft_pow2(x)
        g = abs(real(size(x), dp) * sum(abs(x)**2) - sum(abs(r%spec)**2))
    end function parseval_gap
end module m_fft62_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fft62_types
    use m_fft62_core
    use m_fft62_inv
    use m_fft62_val
    implicit none
block
        use m_fft62_ut, only: assert_close_spec, parseval_gap
        complex(dp) :: x4(4), expected(4), x8(8)
        complex(dp) :: back(8)
        real(dp) :: y(8)
        type(fft_res_t) :: r, fr
        integer :: i
        x4 = cmplx(0.0_dp, 0.0_dp, dp)
        x4(1) = cmplx(1.0_dp, 0.0_dp, dp)
        expected = cmplx(1.0_dp, 0.0_dp, dp)
        r = fft_pow2(x4)
        call assert_close_spec(r%spec, expected, 1.0e-12_dp)
        x4 = cmplx(1.0_dp, 0.0_dp, dp)
        expected = cmplx(0.0_dp, 0.0_dp, dp)
        expected(1) = cmplx(4.0_dp, 0.0_dp, dp)
        r = fft_pow2(x4)
        call assert_close_spec(r%spec, expected, 1.0e-12_dp)
        do i = 1, 8
            y(i) = real(i, dp) / 8.0_dp
        end do
        x8 = cmplx(y, 0.0_dp, dp)
        fr = fft_pow2(x8)
        back = ifft_pow2(fr%spec)
        call assert_close_spec(back, x8, 1.0e-12_dp)
        call assert_close_dp(parseval_gap(x8), 0.0_dp, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
