program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pchip_types
    use m_pchip_core
    use m_pchip_inv
    use m_pchip_val
    implicit none
block
        real(dp) :: xk(4), yk(4)
        xk = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp]
        yk = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp]
        call assert_close_dp(pchip_eval(xk, yk, 0.0_dp), 0.0_dp, 1.0e-14_dp)
        call assert_close_dp(pchip_eval(xk, yk, 2.0_dp), 2.0_dp, 1.0e-14_dp)
        call assert_close_dp(pchip_eval(xk, yk, 0.5_dp), 0.5_dp, 1.0e-12_dp)
        call assert_close_dp(pchip_eval(xk, yk, 2.5_dp), 2.5_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
