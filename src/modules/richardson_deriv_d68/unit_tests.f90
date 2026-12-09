program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rch68_types
    use m_rch68_core
    use m_rch68_inv
    use m_rch68_val
    implicit none
type(richardson_res_t) :: r
    r = richardson_deriv(1, 1.5_dp, 0.5_dp, 6)
    call assert_close_dp(r%deriv, 3.0_dp, 1.0e-10_dp)
    r = richardson_deriv(2, 0.5_dp, 0.5_dp, 6)
    call assert_close_dp(r%deriv, cos(0.5_dp), 1.0e-10_dp)
    r = richardson_deriv(3, 0.5_dp, 0.5_dp, 6)
    call assert_close_dp(r%deriv, exp(0.5_dp), 1.0e-9_dp)
    r = richardson_deriv(4, 2.0_dp, 0.5_dp, 6)
    call assert_close_dp(r%deriv, 12.0_dp, 1.0e-9_dp)
    r = richardson_deriv(1, 1.5_dp, 0.5_dp, 0)
    if (r%levels /= 0) error stop 'richardson level zero failed'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
