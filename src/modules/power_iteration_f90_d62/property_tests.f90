module m_pwr62_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwr62_types
    implicit none
contains
    pure function eigen_residual(mat, res) result(r)
        real(dp), intent(in) :: mat(:, :)
        type(eig_res_t), intent(in) :: res
        real(dp) :: r
        r = norm2(matmul(mat, res%vec) - res%lambda * res%vec)
    end function eigen_residual

    pure function rayleigh_gap(mat, res) result(g)
        real(dp), intent(in) :: mat(:, :)
        type(eig_res_t), intent(in) :: res
        real(dp) :: g
        g = abs(dot_product(res%vec, matmul(mat, res%vec)) - res%lambda)
    end function rayleigh_gap
end module m_pwr62_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwr62_types
    use m_pwr62_core
    use m_pwr62_conc
    use m_pwr62_inv
    implicit none
block
        use m_pwr62_pt, only: eigen_residual, rayleigh_gap
        real(dp) :: m(3, 3), v0(3)
        type(eig_res_t) :: r
        integer :: i
        m = 0.0_dp
        do i = 1, 3
            m(i, i) = real(i, dp)
        end do
        m(1, 2) = 0.5_dp
        m(2, 1) = 0.5_dp
        m(2, 3) = 0.25_dp
        m(3, 2) = 0.25_dp
        v0 = [1.0_dp, 0.5_dp, -0.25_dp]
        r = power_eigen(m, v0, 1.0e-12_dp, 4000)
        call assert_close_dp(norm2(r%vec), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(rayleigh_gap(m, r), 0.0_dp, 1.0e-9_dp)
        call assert_close_dp(eigen_residual(m, r), 0.0_dp, 1.0e-8_dp)
        if (r%lambda <= 2.9_dp) error stop 'dominant eigenvalue too small'
        if (r%iters > 4000) error stop 'power iteration did not stop'
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
