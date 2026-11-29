module m_pwr62_ut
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
end module m_pwr62_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pwr62_types
    use m_pwr62_core
    use m_pwr62_inv
    use m_pwr62_val
    implicit none
block
        use m_pwr62_ut, only: eigen_residual
        real(dp) :: a(2, 2), b(3, 3), v0(2), v1(3)
        type(eig_res_t) :: r
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
        v0 = [1.0_dp, -0.5_dp]
        r = power_eigen(a, v0, 1.0e-12_dp, 500)
        call assert_close_dp(r%lambda, 3.0_dp, 1.0e-9_dp)
        call assert_close_dp(norm2(r%vec), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(eigen_residual(a, r), 0.0_dp, 1.0e-8_dp)
        b = 0.0_dp
        b(1, 1) = 3.0_dp
        b(1, 2) = 1.0_dp
        b(2, 2) = 1.0_dp
        b(2, 3) = 2.0_dp
        b(3, 3) = 0.5_dp
        v1 = [1.0_dp, 1.0_dp, 1.0_dp]
        r = power_eigen(b, v1, 1.0e-13_dp, 3000)
        call assert_close_dp(r%lambda, 3.0_dp, 1.0e-8_dp)
        call assert_close_dp(eigen_residual(b, r), 0.0_dp, 1.0e-8_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
