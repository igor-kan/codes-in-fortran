module m_jac62_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jac62_types
    implicit none
contains
    pure function jacobi_residual(mat, res) result(r)
        real(dp), intent(in) :: mat(:, :)
        type(jacobi_res_t), intent(in) :: res
        real(dp) :: r
        real(dp), allocatable :: d(:, :), gap(:, :)
        integer :: n, i
        n = size(mat, 1)
        allocate(d(n, n), gap(n, n))
        d = 0.0_dp
        do i = 1, n
            d(i, i) = res%vals(i)
        end do
        gap = matmul(mat, res%vecs) - matmul(res%vecs, d)
        r = maxval(abs(gap))
    end function jacobi_residual
end module m_jac62_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jac62_types
    use m_jac62_core
    use m_jac62_inv
    use m_jac62_val
    implicit none
block
        use m_jac62_ut, only: jacobi_residual
        real(dp) :: a(2, 2), b(3, 3)
        type(jacobi_res_t) :: r
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 2.0_dp], [2, 2])
        r = jacobi_eigen(a, 1.0e-13_dp, 100)
        call assert_close_dp(minval(r%vals), 1.0_dp, 1.0e-10_dp)
        call assert_close_dp(maxval(r%vals), 3.0_dp, 1.0e-10_dp)
        call assert_close_dp(jacobi_residual(a, r), 0.0_dp, 1.0e-10_dp)
        if (r%rotations < 1) error stop 'no Jacobi rotation applied'
        b = 0.0_dp
        b(1, 1) = 4.0_dp
        b(2, 2) = 1.0_dp
        b(3, 3) = 1.0_dp
        b(2, 3) = 2.0_dp
        b(3, 2) = 2.0_dp
        r = jacobi_eigen(b, 1.0e-13_dp, 100)
        call assert_close_dp(sum(r%vals), 6.0_dp, 1.0e-10_dp)
        call assert_close_dp(minval(r%vals), -1.0_dp, 1.0e-10_dp)
        call assert_close_dp(maxval(r%vals), 4.0_dp, 1.0e-10_dp)
        call assert_close_dp(jacobi_residual(b, r), 0.0_dp, 1.0e-9_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
