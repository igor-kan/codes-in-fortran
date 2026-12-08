module m_ja67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ja67_types
    use m_ja67_err
    use m_ja67_ifc
    implicit none
contains
pure function jacobi_solve(a, b, tol, max_it) result(res)
        real(dp), intent(in) :: a(:, :), b(:), tol
        integer, intent(in) :: max_it
        type(jacobi_res_t) :: res
        real(dp), allocatable :: xold(:), xnew(:)
        real(dp) :: s, diff
        integer :: n, i, j, it
        n = size(b)
        allocate(res%x(n), xold(n), xnew(n))
        xold = 0.0_dp
        xnew = 0.0_dp
        res%x = 0.0_dp
        res%resid = huge(1.0_dp)
        res%iters = 0
        res%converged = .false.
        do it = 1, max_it
            do i = 1, n
                s = b(i)
                do j = 1, n
                    if (j /= i) s = s - a(i, j) * xold(j)
                end do
                xnew(i) = s / a(i, i)
            end do
            diff = maxval(abs(xnew - xold))
            xold = xnew
            res%x = xnew
            res%iters = it
            res%resid = maxval(abs(matmul(a, xnew) - b))
            if (diff <= tol) then
                res%converged = .true.
                exit
            end if
        end do
    end function jacobi_solve

    pure function jacobi_demo() result(s)
        real(dp) :: s
        real(dp) :: a(3, 3), b(3)
        type(jacobi_res_t) :: r
        a = reshape([4.0_dp, -1.0_dp, 0.0_dp, -1.0_dp, 4.0_dp, -1.0_dp, &
                     0.0_dp, -1.0_dp, 3.0_dp], [3, 3])
        b = [15.0_dp, 10.0_dp, 10.0_dp]
        r = jacobi_solve(a, b, 1.0e-12_dp, 500)
        s = r%x(1) + r%x(2) + r%x(3) + r%resid
    end function jacobi_demo
end module m_ja67_core
