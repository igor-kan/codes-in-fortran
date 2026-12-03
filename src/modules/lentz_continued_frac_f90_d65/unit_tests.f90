program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lc65_types
    use m_lc65_core
    use m_lc65_inv
    use m_lc65_val
    implicit none
block
        real(dp) :: a(48), b(48)
        type(lentz_res_t) :: r
        integer :: k
        a = 1.0_dp
        b = 2.0_dp
        r = lentz_fraction(1.0_dp, a, b, 1.0e-13_dp, 200)
        if (.not. r%converged) error stop 'root fraction did not converge'
        call assert_close_dp(r%value, sqrt(2.0_dp), 1.0e-12_dp)
        if (r%iters < 1) error stop 'no continued-fraction iterations'

        a = 1.0_dp
        b = 1.0_dp
        r = lentz_fraction(0.0_dp, a, b, 1.0e-13_dp, 200)
        call assert_close_dp(r%value, 0.5_dp * (sqrt(5.0_dp) - 1.0_dp), 1.0e-11_dp)

        a(1) = 2.0_dp
        a(2) = 3.0_dp
        a(3) = 0.0_dp
        do k = 1, 3
            b(k) = real(k, dp)
        end do
        r = lentz_fraction(1.0_dp, a(1:3), b(1:3), 1.0e-14_dp, 50)
        call assert_close_dp(r%value, 1.8_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
