program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dftf_types
    use m_dftf_core
    use m_dftf_conc
    use m_dftf_inv
    implicit none
block
        real(dp) :: x(6), ef, et
        x = [2.0_dp, -3.0_dp, 1.0_dp, 4.0_dp, -1.0_dp, 5.0_dp]
        ef = dft_parseval_energy(x, 6)
        et = sum(x * x)
        call assert_close_dp(ef, et, 1.0e-10_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
