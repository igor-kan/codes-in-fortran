module m_lc65_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lc65_types
    use m_lc65_err
    use m_lc65_ifc
    implicit none
contains
pure function lentz_fraction(b0, a, b, tol, max_it) result(res)
        real(dp), intent(in) :: b0, a(:), b(:), tol
        integer, intent(in) :: max_it
        type(lentz_res_t) :: res
        real(dp) :: tiny, f, c, d, delta
        integer :: j, n
        n = min(size(a), size(b))
        tiny = 1.0e-30_dp
        res%iters = 0
        res%delta = 0.0_dp
        res%converged = .false.
        if (n < 1) then
            res%value = b0
            res%converged = .true.
            return
        end if
        f = tiny
        c = f
        d = 0.0_dp
        do j = 1, min(n, max_it)
            d = b(j) + a(j) * d
            if (abs(d) < tiny) d = tiny
            c = b(j) + a(j) / c
            if (abs(c) < tiny) c = tiny
            d = 1.0_dp / d
            delta = c * d
            f = f * delta
            res%iters = j
            res%delta = abs(delta - 1.0_dp)
            if (res%delta <= tol) then
                res%converged = .true.
                exit
            end if
        end do
        res%value = b0 + f
    end function lentz_fraction

    pure function cf_backward(b0, a, b) result(v)
        real(dp), intent(in) :: b0, a(:), b(:)
        real(dp) :: v
        integer :: j, n
        n = min(size(a), size(b))
        if (n < 1) then
            v = b0
            return
        end if
        v = b(n)
        do j = n - 1, 1, -1
            v = b(j) + a(j + 1) / v
        end do
        v = b0 + a(1) / v
    end function cf_backward

    pure function lentz_demo() result(v)
        real(dp) :: v
        real(dp) :: a(24), b(24)
        type(lentz_res_t) :: r
        a = 1.0_dp
        b = 2.0_dp
        r = lentz_fraction(1.0_dp, a, b, 1.0e-13_dp, 100)
        v = r%value
    end function lentz_demo
end module m_lc65_core
