program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_iqi68_types
    use m_iqi68_core
    use m_iqi68_inv
    use m_iqi68_val
    implicit none
type(iqi_res_t) :: r
    r = inverse_quadratic(1, 1.0_dp, 2.0_dp, 1.5_dp, 1.0e-12_dp, 200)
    if (.not. r%converged) error stop 'inverse quadratic sqrt2 failed'
    call assert_close_dp(r%root, sqrt(2.0_dp), 1.0e-10_dp)
    r = inverse_quadratic(2, 0.5_dp, 1.0_dp, 0.7_dp, 1.0e-12_dp, 200)
    if (.not. r%converged) error stop 'inverse quadratic cosine failed'
    call assert_close_dp(r%root, 0.7390851332151607_dp, 1.0e-9_dp)
    r = inverse_quadratic(3, 1.5_dp, 2.5_dp, 2.0_dp, 1.0e-12_dp, 200)
    if (.not. r%converged) error stop 'inverse quadratic cubic failed'
    call assert_close_dp(r%root, 2.0945514815423265_dp, 1.0e-9_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
