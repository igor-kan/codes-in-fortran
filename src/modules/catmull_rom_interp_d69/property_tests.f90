program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crm69_types
    use m_crm69_core
    use m_crm69_conc
    use m_crm69_inv
    implicit none
type(catmull_res_t) :: r
    real(dp) :: a, b, t, expected
    integer :: trial
    do trial = 1, 6
        a = -1.0_dp + 0.5_dp * real(trial, dp)
        b = 0.25_dp * real(trial, dp) + 0.5_dp
        t = 0.1_dp * real(trial, dp)
        expected = a + b * (1.0_dp + t)
        r = catmull_segment(a, a + b, a + 2.0_dp * b, a + 3.0_dp * b, t)
        call assert_close_dp(r%value, expected, 1.0e-11_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
