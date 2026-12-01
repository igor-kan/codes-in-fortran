module m_gs64_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gs64_types
    use m_gs64_err
    use m_gs64_ifc
    implicit none
contains
pure function bowl(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = (x - 2.5_dp) ** 2 + 1.0_dp
    end function bowl

    pure function quartic(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = x**4 - 4.0_dp * x**2 + x
    end function quartic

    pure function golden_minimize(f, a, b, tol, max_it) result(res)
        procedure(scalar_fn) :: f
        real(dp), intent(in) :: a, b, tol
        integer, intent(in) :: max_it
        type(golden_res_t) :: res
        real(dp) :: left, right, c, d, fc, fd
        integer :: it
        left = a
        right = b
        c = right - GOLDEN_RATIO_RECIP * (right - left)
        d = left + GOLDEN_RATIO_RECIP * (right - left)
        fc = f(c)
        fd = f(d)
        res%iters = 0
        do it = 1, max_it
            if (abs(right - left) <= tol) exit
            if (fc < fd) then
                right = d
                d = c
                fd = fc
                c = right - GOLDEN_RATIO_RECIP * (right - left)
                fc = f(c)
            else
                left = c
                c = d
                fc = fd
                d = left + GOLDEN_RATIO_RECIP * (right - left)
                fd = f(d)
            end if
            res%iters = it
        end do
        if (fc < fd) then
            res%xmin = c
            res%fmin = fc
        else
            res%xmin = d
            res%fmin = fd
        end if
    end function golden_minimize

    pure function golden_demo() result(s)
        real(dp) :: s
        type(golden_res_t) :: r
        r = golden_minimize(bowl, -5.0_dp, 5.0_dp, 1.0e-8_dp, 100)
        s = r%fmin
    end function golden_demo
end module m_gs64_core
