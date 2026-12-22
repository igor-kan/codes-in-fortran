program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_agm72_types
    use m_agm72_core
    use m_agm72_conc
    use m_agm72_inv
    implicit none
type(agm_res_t) :: r
    real(dp), parameter :: pi_ref = 3.1415926535897932384626433832795_dp
    real(dp) :: tol
    integer :: trial
    do trial = 1, 8
        tol = 10.0_dp ** (-trial)
        r = agm_pi(tol, 20)
        if (r%iterations < 1 .or. r%iterations > 20) error stop 'agm prop iter'
        if (r%residual > tol) error stop 'agm prop residual'
        if (abs(r%value - pi_ref) > 10.0_dp * tol) error stop 'agm prop value'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
