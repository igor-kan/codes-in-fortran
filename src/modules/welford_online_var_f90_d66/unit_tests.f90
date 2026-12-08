program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_wf66_types
    use m_wf66_core
    use m_wf66_inv
    use m_wf66_val
    implicit none
block
        real(dp) :: v(8)
        type(welford_t) :: w
        v = [2.0_dp, 4.0_dp, 4.0_dp, 4.0_dp, 5.0_dp, 5.0_dp, 7.0_dp, 9.0_dp]
        w = welford_stats(v)
        if (w%n /= 8) error stop 'welford count mismatch'
        call assert_close_dp(w%mean, 5.0_dp, 1.0e-13_dp)
        call assert_close_dp(w%m2, 32.0_dp, 1.0e-12_dp)
        call assert_close_dp(w%variance, 32.0_dp / 7.0_dp, 1.0e-12_dp)
        w = welford_stats([7.0_dp])
        call assert_close_dp(w%variance, 0.0_dp, 1.0e-14_dp)
        w = welford_stats([1.0_dp, 1.0_dp, 1.0_dp])
        call assert_close_dp(w%mean, 1.0_dp, 1.0e-14_dp)
        call assert_close_dp(w%variance, 0.0_dp, 1.0e-14_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
