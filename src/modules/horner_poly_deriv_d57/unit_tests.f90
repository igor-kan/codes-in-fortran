program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_horn_types
    use m_horn_core
    use m_horn_inv
    use m_horn_val
    implicit none
block
        real(dp) :: c(3), pv, pd
        c = [5.0_dp, -3.0_dp, 2.0_dp]
        call horner_val_deriv(c, 3, 4.0_dp, pv, pd)
        call assert_close_dp(pv, 25.0_dp, 1.0e-12_dp)
        call assert_close_dp(pd, 13.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
