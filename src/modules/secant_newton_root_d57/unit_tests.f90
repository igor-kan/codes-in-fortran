program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nroot_types
    use m_nroot_core
    use m_nroot_inv
    use m_nroot_val
    implicit none
block
        real(dp) :: r
        r = newton_nth_root(27.0_dp, 3, 2.0_dp, 20)
        call assert_close_dp(r, 3.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
