module m_fft62_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fft62_types
    use m_fft62_core, only: fft_pow2, ifft_pow2
    implicit none
contains
    pure function roundtrip_error(x) result(e)
        complex(dp), intent(in) :: x(:)
        real(dp) :: e
        complex(dp), allocatable :: back(:)
        type(fft_res_t) :: f
        f = fft_pow2(x)
        back = ifft_pow2(f%spec)
        e = maxval(abs(back - x))
    end function roundtrip_error

    pure function energy_gap(x) result(e)
        complex(dp), intent(in) :: x(:)
        real(dp) :: e
        type(fft_res_t) :: f
        f = fft_pow2(x)
        e = abs(real(size(x), dp) * sum(abs(x)**2) - sum(abs(f%spec)**2))
    end function energy_gap
end module m_fft62_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_fft62_types
    use m_fft62_core
    use m_fft62_conc
    use m_fft62_inv
    implicit none
block
        use m_fft62_pt, only: roundtrip_error, energy_gap
        complex(dp) :: x(8), shifted(8)
        real(dp) :: vals(8)
        integer :: i
        do i = 1, 8
            vals(i) = exp(-0.2_dp * real(i, dp)) * cos(0.7_dp * real(i, dp))
        end do
        x = cmplx(vals, 0.0_dp, dp)
        call assert_close_dp(roundtrip_error(x), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(energy_gap(x), 0.0_dp, 1.0e-10_dp)
        shifted(1) = x(8)
        do i = 2, 8
            shifted(i) = x(i - 1)
        end do
        call assert_close_dp(fft_peak_mag(shifted), fft_peak_mag(x), 1.0e-11_dp)
        if (fft_peak_mag(x) < abs(sum(x))) error stop 'peak magnitude below DC bound'
        call assert_close_dp(roundtrip_error(shifted), 0.0_dp, 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
