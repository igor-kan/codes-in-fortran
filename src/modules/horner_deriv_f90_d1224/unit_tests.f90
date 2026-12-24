program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_horn24_types
    use m_horn24_core
    use m_horn24_inv
    use m_horn24_val
    implicit none
block
        real(dp) :: c(4), pv, pd
        c = [2.0_dp, -3.0_dp, 0.0_dp, 5.0_dp]
        call horner_vd(4, c, 2.0_dp, pv, pd)
        call assert_close_dp(pv, 9.0_dp, 1.0e-12_dp)
        call assert_close_dp(pd, 12.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
