program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mid68_types
    use m_mid68_core
    use m_mid68_inv
    use m_mid68_val
    implicit none
type(midpoint_res_t) :: r
    r = midpoint_rule(4, 0.0_dp, 1.0_dp, 1)
    call assert_close_dp(r%integral, 1.5_dp, 1.0e-13_dp)
    r = midpoint_rule(1, 0.0_dp, 1.0_dp, 4000)
    call assert_close_dp(r%integral, 1.0_dp / 3.0_dp, 1.0e-6_dp)
    r = midpoint_rule(2, 0.0_dp, 1.0_dp, 4000)
    call assert_close_dp(r%integral, exp(1.0_dp) - 1.0_dp, 1.0e-6_dp)
    r = midpoint_rule(3, 0.0_dp, 3.141592653589793_dp, 2000)
    call assert_close_dp(r%integral, 2.0_dp, 1.0e-4_dp)
    r = midpoint_rule(1, 0.0_dp, 1.0_dp, 0)
    call assert_close_dp(r%integral, 0.0_dp, 1.0e-13_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
