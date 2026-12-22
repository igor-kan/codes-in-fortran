module m_prk72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_prk72_types
    use m_prk72_err
    use m_prk72_ifc
    implicit none
contains
pure function pagerank_power(adj, damping, tol, max_it) result(res)
        real(dp), intent(in) :: adj(:, :), damping, tol
        integer, intent(in) :: max_it
        type(pr_res_t) :: res
        real(dp) :: x(6), xnew(6), outdeg(6), resid
        integer :: n, i, j, k
        n = size(adj, 1)
        res%n = n
        res%ranks = 0.0_dp
        res%iterations = 0
        res%residual = 0.0_dp
        if (n < 1 .or. n > 6) return
        do i = 1, n
            outdeg(i) = sum(adj(i, 1:n))
            x(i) = 1.0_dp / real(n, dp)
        end do
        resid = 1.0_dp
        do k = 1, max_it
            xnew = (1.0_dp - damping) / real(n, dp)
            do i = 1, n
                if (outdeg(i) > 0.0_dp) then
                    do j = 1, n
                        xnew(j) = xnew(j) + damping * x(i) * adj(i, j) / outdeg(i)
                    end do
                else
                    do j = 1, n
                        xnew(j) = xnew(j) + damping * x(i) / real(n, dp)
                    end do
                end if
            end do
            resid = 0.0_dp
            do j = 1, n
                resid = resid + abs(xnew(j) - x(j))
            end do
            x(1:n) = xnew(1:n)
            res%iterations = k
            if (resid <= tol) exit
        end do
        res%ranks(1:n) = x(1:n)
        res%residual = resid
    end function pagerank_power

    pure function prk_demo() result(s)
        real(dp) :: s
        real(dp) :: adj(2, 2)
        type(pr_res_t) :: r
        adj = 0.0_dp
        adj(1, 2) = 1.0_dp
        adj(2, 2) = 1.0_dp
        r = pagerank_power(adj, 0.85_dp, 1.0e-14_dp, 200)
        s = r%ranks(1) + r%ranks(2) + 0.001_dp * real(r%iterations, dp)
    end function prk_demo
end module m_prk72_core
