program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jaceig_types
    use m_jaceig_core
    use m_jaceig_conc
    use m_jaceig_inv
    implicit none
block
        real(dp) :: mat(2, 2), ev(2), vec(2, 2)
        mat = reshape([5.0_dp, 2.0_dp, 2.0_dp, 5.0_dp], [2, 2])
        call jacobi_sym_eig(2, mat, ev, vec)
        call assert_close_dp(ev(1) * ev(2), 21.0_dp, 1.0e-10_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
