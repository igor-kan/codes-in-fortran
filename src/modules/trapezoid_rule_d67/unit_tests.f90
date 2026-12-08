program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tz67_types
    use m_tz67_core
    use m_tz67_inv
    use m_tz67_val
    implicit none
block
        type(trap_res_t) :: r
        r = trapezoid(1, 0.0_dp, 1.0_dp, 1)
        call assert_close_dp(r%integral, 0.5_dp, 1.0e-13_dp)
        r = trapezoid(4, 0.0_dp, 1.0_dp, 7)
        call assert_close_dp(r%integral, 1.5_dp, 1.0e-13_dp)
        r = trapezoid(2, 0.0_dp, 1.0_dp, 4000)
        call assert_close_dp(r%integral, exp(1.0_dp) - 1.0_dp, 1.0e-5_dp)
        r = trapezoid(3, 0.0_dp, 3.141592653589793_dp, 64)
        call assert_close_dp(r%integral, 2.0_dp, 1.0e-3_dp)
        r = trapezoid(1, 0.0_dp, 1.0_dp, 0)
        call assert_close_dp(r%integral, 0.0_dp, 1.0e-13_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
