program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rqt68_types
    use m_rqt68_core
    use m_rqt68_conc
    use m_rqt68_inv
    implicit none
type(rayleigh_res_t) :: r
    real(dp) :: a(3, 3), v0(3), d0, d1, d2
    integer :: trial, i
    do trial = 1, 8
        d0 = 1.0_dp + 0.1_dp * real(trial, dp)
        d1 = 2.0_dp + 0.1_dp * real(trial, dp)
        d2 = 3.0_dp + 0.25_dp * real(trial, dp)
        a = 0.0_dp
        a(1, 1) = d0
        a(2, 2) = d1
        a(3, 3) = d2
        do i = 1, 3
            v0(i) = 1.0_dp + 0.1_dp * real(i, dp)
        end do
        r = rayleigh_iter(a, v0, 1.0e-11_dp, 1000)
        if (.not. r%ok) error stop 'rayleigh property failed'
        call assert_close_dp(r%lambda, d2, 1.0e-7_dp)
        call assert_close_dp(abs(r%vec(3)), 1.0_dp, 1.0e-6_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
