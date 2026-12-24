program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_welf24_types
    use m_welf24_core
    use m_welf24_inv
    use m_welf24_val
    implicit none
block
        real(dp) :: x(4), mu, sv
        x = 1.0e9_dp + [4.0_dp, 7.0_dp, 13.0_dp, 16.0_dp]
        call welford_stats(4, x, mu, sv)
        call assert_close_dp(mu, 1.0e9_dp + 10.0_dp, 1.0e-5_dp)
        call assert_close_dp(sv, 30.0_dp, 1.0e-7_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
