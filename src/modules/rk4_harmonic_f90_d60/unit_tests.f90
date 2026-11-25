program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4_types
    use m_rk4_core
    use m_rk4_inv
    use m_rk4_val
    implicit none
block
        real(dp) :: x, v, dt, pi_val
        integer :: k
        pi_val = 4.0_dp * atan(1.0_dp)
        x = 1.0_dp
        v = 0.0_dp
        dt = (2.0_dp * pi_val) / 200.0_dp
        do k = 1, 200
            call rk4_step_harm(1.0_dp, dt, x, v)
        end do
        call assert_close_dp(x, 1.0_dp, 1.0e-6_dp)
        call assert_close_dp(v, 0.0_dp, 1.0e-6_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
