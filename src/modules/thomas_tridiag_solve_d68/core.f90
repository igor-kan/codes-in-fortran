module m_thm68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_thm68_types
    use m_thm68_err
    use m_thm68_ifc
    implicit none
contains
pure function tri_resid(lo, di, up, x, rhs) result(r)
        real(dp), intent(in) :: lo(:), di(:), up(:), x(:), rhs(:)
        real(dp) :: r, ax
        integer :: n, i
        n = size(di)
        r = 0.0_dp
        do i = 1, n
            ax = di(i) * x(i)
            if (i > 1) ax = ax + lo(i - 1) * x(i - 1)
            if (i < n) ax = ax + up(i) * x(i + 1)
            r = max(r, abs(ax - rhs(i)))
        end do
    end function tri_resid

    pure function thomas_solve(lo, di, up, rhs) result(res)
        real(dp), intent(in) :: lo(:), di(:), up(:), rhs(:)
        type(thomas_res_t) :: res
        real(dp), allocatable :: cp(:), gw(:)
        real(dp) :: den
        integer :: n, i
        n = size(di)
        allocate(cp(n), gw(n), res%x(n))
        cp = 0.0_dp
        gw = 0.0_dp
        res%x = 0.0_dp
        res%resid = huge(1.0_dp)
        res%ok = .false.
        if (size(rhs) /= n) return
        if (size(lo) /= n - 1 .or. size(up) /= n - 1) return
        if (n < 1) return
        if (n == 1) then
            if (abs(di(1)) < 1.0e-14_dp) return
            res%x(1) = rhs(1) / di(1)
            res%ok = .true.
            res%resid = abs(di(1) * res%x(1) - rhs(1))
            return
        end if
        den = di(1)
        if (abs(den) < 1.0e-14_dp) return
        cp(1) = up(1) / den
        gw(1) = rhs(1) / den
        do i = 2, n - 1
            den = di(i) - lo(i - 1) * cp(i - 1)
            if (abs(den) < 1.0e-14_dp) return
            cp(i) = up(i) / den
            gw(i) = (rhs(i) - lo(i - 1) * gw(i - 1)) / den
        end do
        den = di(n) - lo(n - 1) * cp(n - 1)
        if (abs(den) < 1.0e-14_dp) return
        gw(n) = (rhs(n) - lo(n - 1) * gw(n - 1)) / den
        res%x(n) = gw(n)
        do i = n - 1, 1, -1
            res%x(i) = gw(i) - cp(i) * res%x(i + 1)
        end do
        res%ok = .true.
        res%resid = tri_resid(lo, di, up, res%x, rhs)
    end function thomas_solve

    pure function thomas_demo() result(s)
        real(dp) :: s
        real(dp) :: lo(1), di(2), up(1), rhs(2)
        type(thomas_res_t) :: r
        lo = [-1.0_dp]
        di = [2.0_dp, 2.0_dp]
        up = [-1.0_dp]
        rhs = [1.0_dp, 1.0_dp]
        r = thomas_solve(lo, di, up, rhs)
        s = r%x(1) + r%x(2) + r%resid
    end function thomas_demo
end module m_thm68_core
