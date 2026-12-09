program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rmb68_types
    use m_rmb68_core
    use m_rmb68_inv
    use m_rmb68_val
    implicit none
type(romberg_res_t) :: r
    r = romberg_rule(1, 0.0_dp, 1.0_dp, 6)
    call assert_close_dp(r%integral, 1.0_dp / 3.0_dp, 1.0e-12_dp)
    r = romberg_rule(2, 0.0_dp, 1.0_dp, 6)
    call assert_close_dp(r%integral, exp(1.0_dp) - 1.0_dp, 1.0e-11_dp)
    r = romberg_rule(3, 0.0_dp, 2.0_dp, 6)
    call assert_close_dp(r%integral, 4.0_dp, 1.0e-11_dp)
    r = romberg_rule(4, 0.0_dp, 1.0_dp, 4)
    call assert_close_dp(r%integral, 1.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
