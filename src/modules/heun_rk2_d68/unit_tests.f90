program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun68_types
    use m_hun68_core
    use m_hun68_inv
    use m_hun68_val
    implicit none
type(heun_res_t) :: r
    r = heun_integrate(2, 0.0_dp, 1.0_dp, 1.0_dp, 5000)
    if (.not. r%ok) error stop 'heun exponential decay failed'
    call assert_close_dp(r%y, exp(-1.0_dp), 1.0e-6_dp)
    r = heun_integrate(1, 0.0_dp, 1.0_dp, 1.0_dp, 5000)
    call assert_close_dp(r%y, exp(1.0_dp), 1.0e-6_dp)
    r = heun_integrate(4, 0.0_dp, 2.0_dp, 0.0_dp, 10)
    call assert_close_dp(r%y, 2.0_dp, 1.0e-12_dp)
    r = heun_integrate(3, 0.0_dp, 1.0_dp, 1.0_dp, 5000)
    call assert_close_dp(r%y, sqrt(exp(1.0_dp)), 1.0e-6_dp)
    r = heun_integrate(1, 0.0_dp, 1.0_dp, 1.0_dp, 0)
    if (r%ok) error stop 'heun accepted zero steps'
    call assert_close_dp(r%y, 1.0_dp, 1.0e-12_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
