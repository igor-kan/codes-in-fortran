program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_agm72_types
    use m_agm72_core
    use m_agm72_inv
    use m_agm72_val
    implicit none
type(agm_res_t) :: r
    real(dp), parameter :: pi_ref = 3.1415926535897932384626433832795_dp
    r = agm_pi(1.0e-15_dp, 20)
    call assert_close_dp(r%value, pi_ref, 1.0e-12_dp)
    if (r%iterations < 1 .or. r%iterations > 20) error stop 'agm iterations'
    if (r%residual > 1.0e-15_dp) error stop 'agm residual'
    r = agm_pi(1.0e-6_dp, 20)
    call assert_close_dp(r%value, pi_ref, 1.0e-6_dp)
    if (r%residual > 1.0e-6_dp) error stop 'agm loose residual'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
