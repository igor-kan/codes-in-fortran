module m_ndd_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ndd_types
    use m_ndd_err
    use m_ndd_ifc
    implicit none
contains
pure subroutine divided_difference_table(xk, yk, coef)
        real(dp), intent(in) :: xk(:), yk(:)
        real(dp), intent(out) :: coef(:)
        real(dp) :: tab(size(xk))
        integer :: n, i, j
        n = size(xk)
        tab = yk
        coef(1) = tab(1)
        do j = 2, n
            do i = n, j, -1
                tab(i) = (tab(i) - tab(i - 1)) / (xk(i) - xk(i - j + 1))
            end do
            coef(j) = tab(j)
        end do
    end subroutine divided_difference_table

    pure function newton_eval(xk, coef, xq) result(v)
        real(dp), intent(in) :: xk(:), coef(:), xq
        real(dp) :: v
        integer :: n, i
        n = size(coef)
        v = coef(n)
        do i = n - 1, 1, -1
            v = v * (xq - xk(i)) + coef(i)
        end do
    end function newton_eval

    pure function newton_divided_diff(xk, yk, xq) result(res)
        real(dp), intent(in) :: xk(:), yk(:), xq
        type(ndd_res_t) :: res
        real(dp) :: cfs(NDD_MAX_NODES)
        integer :: n
        n = size(xk)
        if (n < 1 .or. n > NDD_MAX_NODES .or. size(yk) /= n) then
            res%value = 0.0_dp
            return
        end if
        call divided_difference_table(xk, yk, cfs(1:n))
        res%n = n
        res%coef(1:n) = cfs(1:n)
        res%value = newton_eval(xk, cfs(1:n), xq)
    end function newton_divided_diff
end module m_ndd_core
