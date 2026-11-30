module m_lev63_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lev63_types
    use m_lev63_err
    use m_lev63_ifc
    implicit none
contains
pure function levinson_solve(r, y) result(res)
        real(dp), intent(in) :: r(:), y(:)
        type(lev_res_t) :: res
        real(dp), allocatable :: x(:), z(:), rev(:)
        real(dp) :: t0, alpha, cx, cz, epsx, epsz, tx, tz, ck, sd
        integer :: n, k, m, j
        n = size(r)
        allocate(x(n), z(n), rev(n))
        x = 0.0_dp
        z = 0.0_dp
        rev = 0.0_dp
        if (n < 1) then
            allocate(res%x(0))
            res%resid = 0.0_dp
            return
        end if
        t0 = r(1)
        x(1) = y(1) / t0
        if (n > 1) then
            z(1) = r(2) / t0
            alpha = t0 - r(2) * z(1)
            do k = 1, n - 1
                cx = 0.0_dp
                cz = 0.0_dp
                do j = 1, k
                    ck = r(k - j + 2)
                    cx = cx + ck * x(j)
                    cz = cz + ck * z(j)
                end do
                do j = 1, k
                    rev(j) = z(k - j + 1)
                end do
                epsx = y(k + 1) - cx
                tx = epsx / alpha
                if (k < n - 1) then
                    epsz = r(k + 2) - cz
                    tz = epsz / alpha
                end if
                do j = 1, k
                    x(j) = x(j) - tx * rev(j)
                end do
                if (k < n - 1) then
                    do j = 1, k
                        z(j) = z(j) - tz * rev(j)
                    end do
                    z(k + 1) = tz
                    alpha = alpha * (1.0_dp - tz * tz)
                end if
                x(k + 1) = tx
            end do
        end if
        allocate(res%x(n))
        res%x = x
        res%resid = 0.0_dp
        do m = 1, n
            sd = 0.0_dp
            do j = 1, n
                sd = sd + r(abs(m - j) + 1) * x(j)
            end do
            res%resid = max(res%resid, abs(sd - y(m)))
        end do
    end function levinson_solve

    pure function lev_demo(r, y) result(s)
        real(dp), intent(in) :: r(:), y(:)
        real(dp) :: s
        type(lev_res_t) :: res
        res = levinson_solve(r, y)
        s = sum(res%x)
    end function lev_demo
end module m_lev63_core
