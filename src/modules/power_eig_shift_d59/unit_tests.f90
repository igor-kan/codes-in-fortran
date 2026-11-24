program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_eigsh_types
    use m_eigsh_core
    use m_eigsh_inv
    use m_eigsh_val
    implicit none
block
        real(dp) :: l1, l2
        call sym2_eigs(2.0_dp, 1.0_dp, 2.0_dp, l1, l2)
        call assert_close_dp(l1, 3.0_dp, 1.0e-12_dp)
        call assert_close_dp(l2, 1.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
