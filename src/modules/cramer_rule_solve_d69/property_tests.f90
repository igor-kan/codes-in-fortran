program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crs69_types
    use m_crs69_core
    use m_crs69_conc
    use m_crs69_inv
    implicit none
type(cramer_res_t) :: r
    real(dp) :: a(3, 3), b(3), target(3)
    integer :: trial, i
    do trial = 1, 5
        a = 0.0_dp
        do i = 1, 3
            a(i, i) = 4.0_dp + real(trial, dp) + 0.5_dp * real(i, dp)
            target(i) = real(mod(5 * trial + 2 * i, 9) - 4, dp) / 2.0_dp
        end do
        a(1, 2) = 1.0_dp
        a(2, 1) = 1.0_dp
        a(2, 3) = -0.5_dp
        b = matmul(a, target)
        r = cramer_solve(a, b)
        if (.not. r%ok) error stop 'cramer property failed'
        call assert_close_dp(maxval(abs(r%x - target)), 0.0_dp, 1.0e-10_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
