program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jaceig_types
    use m_jaceig_core
    use m_jaceig_inv
    use m_jaceig_val
    implicit none
block
        real(dp) :: mat(3, 3), ev(3), vec(3, 3), tr
        mat = reshape([2.0_dp, 1.0_dp, 0.0_dp, &
                       1.0_dp, 2.0_dp, 1.0_dp, &
                       0.0_dp, 1.0_dp, 2.0_dp], [3, 3])
        call jacobi_sym_eig(3, mat, ev, vec)
        tr = ev(1) + ev(2) + ev(3)
        call assert_close_dp(tr, 6.0_dp, 1.0e-11_dp)
        call assert_close_dp(minval(ev), 2.0_dp - sqrt(2.0_dp), 1.0e-10_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
