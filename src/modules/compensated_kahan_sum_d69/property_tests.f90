program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_cks69_types
    use m_cks69_core
    use m_cks69_conc
    use m_cks69_inv
    implicit none
type(ksum_res_t) :: r
    real(dp) :: xs(50), expected
    integer :: trial, i
    do trial = 1, 6
        do i = 1, 50
            xs(i) = real(i, dp) / real(trial, dp)
        end do
        expected = 0.5_dp * 50.0_dp * 51.0_dp / real(trial, dp)
        r = neumaier_sum(xs)
        call assert_close_dp(r%total, expected, 1.0e-10_dp)
        call assert_close_dp(real(r%n, dp), 50.0_dp, 1.0e-12_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
