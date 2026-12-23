program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwreig_types
    use m_pwreig_core
    use m_pwreig_inv
    use m_pwreig_val
    implicit none
block
        real(dp) :: a(2, 2), lam, v(2)
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
        call power_dom_eig(2, a, 60, lam, v)
        call assert_close_dp(lam, 3.0_dp, 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
