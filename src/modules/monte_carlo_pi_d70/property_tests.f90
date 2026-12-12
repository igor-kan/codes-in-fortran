program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mc70_types
    use m_mc70_core
    use m_mc70_conc
    use m_mc70_inv
    implicit none
type(pi_mc_res_t) :: r
    real(dp) :: expected
    integer :: trial
    do trial = 1, 5
        r = mc_pi(20000 + 1000 * trial, 100 + trial)
        if (r%samples /= 20000 + 1000 * trial) error stop 'mc prop samples'
        if (r%hits < 0 .or. r%hits > r%samples) error stop 'mc prop hits'
        expected = 4.0_dp * real(r%hits, dp) / real(r%samples, dp)
        call assert_close_dp(r%estimate, expected, 1.0e-12_dp)
        if (r%estimate < 2.5_dp .or. r%estimate > 3.7_dp) error stop 'mc prop estimate'
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
