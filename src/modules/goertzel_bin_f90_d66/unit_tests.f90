program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gz66_types
    use m_gz66_core
    use m_gz66_inv
    use m_gz66_val
    implicit none
block
        real(dp) :: x(8), t
        type(goertzel_res_t) :: a, b
        integer :: k, i
        x = 3.0_dp
        a = goertzel_bin(x, 0)
        call assert_close_dp(a%re, 24.0_dp, 1.0e-12_dp)
        call assert_close_dp(a%im, 0.0_dp, 1.0e-12_dp)
        call assert_close_dp(a%mag, 24.0_dp, 1.0e-12_dp)
        do k = 1, 7
            b = goertzel_bin(x, k)
            call assert_close_dp(b%mag, 0.0_dp, 1.0e-11_dp)
        end do
        do i = 1, 8
            t = acos(-1.0_dp) * 2.0_dp * real(2 * (i - 1), dp) / 8.0_dp
            x(i) = cos(t)
        end do
        a = goertzel_bin(x, 2)
        call assert_close_dp(a%mag, 4.0_dp, 1.0e-11_dp)
        b = dft_bin(x, 2)
        call assert_close_dp(a%re, b%re, 1.0e-11_dp)
        call assert_close_dp(a%im, b%im, 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
