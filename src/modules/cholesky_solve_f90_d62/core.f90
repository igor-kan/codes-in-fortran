module m_chol62_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_chol62_types
    use m_chol62_err
    use m_chol62_ifc
    implicit none
contains
pure function cholesky_solve(a, b) result(res)
        real(dp), intent(in) :: a(:, :), b(:)
        type(chol_res_t) :: res
        real(dp), allocatable :: l(:, :), y(:), x(:)
        real(dp) :: s
        integer :: n, i, j
        n = size(a, 1)
        allocate(l(n, n), y(n), x(n))
        l = 0.0_dp
        y = 0.0_dp
        x = 0.0_dp
        res%ok = .true.
        do j = 1, n
            s = a(j, j) - dot_product(l(j, 1:j-1), l(j, 1:j-1))
            if (s <= 0.0_dp) then
                res%ok = .false.
                exit
            end if
            l(j, j) = sqrt(s)
            do i = j + 1, n
                l(i, j) = (a(i, j) - dot_product(l(i, 1:j-1), l(j, 1:j-1))) / l(j, j)
            end do
        end do
        if (res%ok) then
            do i = 1, n
                y(i) = (b(i) - dot_product(l(i, 1:i-1), y(1:i-1))) / l(i, i)
            end do
            do i = n, 1, -1
                x(i) = (y(i) - dot_product(l(i+1:n, i), x(i+1:n))) / l(i, i)
            end do
        end if
        allocate(res%lower(n, n))
        res%lower = l
        allocate(res%sol(n))
        res%sol = x
    end function cholesky_solve

    pure function chol_sol_sum(a, b) result(s)
        real(dp), intent(in) :: a(:, :), b(:)
        real(dp) :: s
        type(chol_res_t) :: r
        r = cholesky_solve(a, b)
        s = sum(r%sol)
    end function chol_sol_sum
end module m_chol62_core
