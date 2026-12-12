program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mc70_types
    use m_mc70_core
    use m_mc70_inv
    use m_mc70_val
    implicit none
type(pi_mc_res_t) :: r
    real(dp) :: e1, e2
    r = mc_pi(200000, 12345)
    if (r%samples /= 200000) error stop 'mc samples mismatch'
    if (r%hits < 0 .or. r%hits > r%samples) error stop 'mc hits out of range'
    call assert_close_dp(r%estimate, 4.0_dp * real(r%hits, dp) / real(r%samples, dp), 1.0e-12_dp)
    call assert_close_dp(r%estimate, 3.141592653589793_dp, 5.0e-2_dp)
    r = mc_pi(1000, 99)
    e1 = r%estimate
    r = mc_pi(1000, 99)
    e2 = r%estimate
    call assert_close_dp(e1, e2, 1.0e-15_dp)
    r = mc_pi(0, 5)
    call assert_close_dp(r%estimate, 0.0_dp, 1.0e-15_dp)
    if (r%hits /= 0) error stop 'mc empty hits'
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
