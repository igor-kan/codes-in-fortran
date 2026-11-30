module m_hun63_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun63_types
    use m_hun63_err
    use m_hun63_ifc
    implicit none
contains
pure function hungarian_solve(cost) result(res)
        real(dp), intent(in) :: cost(:, :)
        type(hung_res_t) :: res
        real(dp), allocatable :: a(:, :), u(:), v(:), minv(:)
        integer, allocatable :: p(:), way(:)
        logical, allocatable :: used(:)
        real(dp) :: big, cur, delta
        integer :: m, n, s, i, j, i0, j0, j1
        m = size(cost, 1)
        n = size(cost, 2)
        allocate(res%assign(m))
        res%assign = 0
        res%cost = 0.0_dp
        res%matched = 0
        if (m < 1 .or. n < 1) return
        s = max(m, n)
        allocate(a(s, s), u(0:s), v(0:s), p(0:s), way(0:s))
        allocate(minv(0:s), used(0:s))
        big = maxval(abs(cost)) * real(s + 1, dp) + 1.0_dp
        a = big
        a(1:m, 1:n) = cost
        u = 0.0_dp
        v = 0.0_dp
        p = 0
        way = 0
        do i = 1, s
            p(0) = i
            j0 = 0
            minv = huge(1.0_dp)
            used = .false.
            do
                used(j0) = .true.
                i0 = p(j0)
                delta = huge(1.0_dp)
                j1 = 0
                do j = 1, s
                    if (.not. used(j)) then
                        cur = a(i0, j) - u(i0) - v(j)
                        if (cur < minv(j)) then
                            minv(j) = cur
                            way(j) = j0
                        end if
                        if (minv(j) < delta) then
                            delta = minv(j)
                            j1 = j
                        end if
                    end if
                end do
                do j = 0, s
                    if (used(j)) then
                        u(p(j)) = u(p(j)) + delta
                        v(j) = v(j) - delta
                    else
                        if (j >= 1) minv(j) = minv(j) - delta
                    end if
                end do
                j0 = j1
                if (p(j0) == 0) exit
            end do
            do
                j1 = way(j0)
                p(j0) = p(j1)
                j0 = j1
                if (j0 == 0) exit
            end do
        end do
        do j = 1, s
            if (p(j) >= 1 .and. p(j) <= m .and. j <= n) then
                res%assign(p(j)) = j
            end if
        end do
        do i = 1, m
            if (res%assign(i) >= 1) then
                res%cost = res%cost + cost(i, res%assign(i))
                res%matched = res%matched + 1
            end if
        end do
    end function hungarian_solve

    pure function hung_default() result(c1)
        real(dp) :: c1
        real(dp) :: cost(2, 2)
        type(hung_res_t) :: r
        cost = reshape([4.0_dp, 2.0_dp, 1.0_dp, 3.0_dp], [2, 2])
        r = hungarian_solve(cost)
        c1 = r%cost
    end function hung_default
end module m_hun63_core
