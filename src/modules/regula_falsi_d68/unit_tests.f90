program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rf68_types
    use m_rf68_core
    use m_rf68_inv
    use m_rf68_val
    implicit none
type(falsi_res_t) :: r
    r = regula_falsi(1, 0.0_dp, 2.0_dp, 1.0e-12_dp, 5000)
    if (.not. r%converged) error stop 'regula falsi sqrt2 failed'
    call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-10_dp)
    r = regula_falsi(2, 0.0_dp, 1.0_dp, 1.0e-12_dp, 5000)
    if (.not. r%converged) error stop 'regula falsi cosine failed'
    call assert_close_dp(r%root, 0.7390851332151607_dp, 1.0e-10_dp)
    r = regula_falsi(3, 1.0_dp, 2.0_dp, 1.0e-12_dp, 5000)
    if (.not. r%converged) error stop 'regula falsi cubic failed'
    call assert_close_dp(r%root, 1.5213797068045676_dp, 1.0e-9_dp)
    r = regula_falsi(1, 2.0_dp, 3.0_dp, 1.0e-12_dp, 5000)
    if (r%converged) error stop 'regula falsi accepted unbracketed interval'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
