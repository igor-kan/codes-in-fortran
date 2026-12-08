module m_hl66_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hl66_types
    use m_hl66_err
    use m_hl66_ifc
    implicit none
contains
pure function halley_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = exp(x) - 2.0_dp
        case (2)
            v = x ** 3 - 2.0_dp * x - 5.0_dp
        case (3)
            v = cos(x) - x
        case (4)
            v = x * x - 2.0_dp
        case default
            v = 0.0_dp
        end select
    end function halley_f

    pure function halley_fp(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = exp(x)
        case (2)
            v = 3.0_dp * x * x - 2.0_dp
        case (3)
            v = -sin(x) - 1.0_dp
        case (4)
            v = 2.0_dp * x
        case default
            v = 0.0_dp
        end select
    end function halley_fp

    pure function halley_fpp(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = exp(x)
        case (2)
            v = 6.0_dp * x
        case (3)
            v = -cos(x)
        case (4)
            v = 2.0_dp
        case default
            v = 0.0_dp
        end select
    end function halley_fpp

    pure function halley_solve(fid, x0, tol, max_it) result(res)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x0, tol
        integer, intent(in) :: max_it
        type(halley_res_t) :: res
        real(dp) :: x, f, f1, f2, den, step
        integer :: it
        x = x0
        res%root = x
        res%resid = abs(halley_f(fid, x))
        res%step = huge(1.0_dp)
        res%iters = 0
        res%converged = .false.
        do it = 1, max_it
            f = halley_f(fid, x)
            f1 = halley_fp(fid, x)
            f2 = halley_fpp(fid, x)
            den = 2.0_dp * f1 * f1 - f * f2
            if (abs(den) < 1.0e-300_dp) exit
            step = 2.0_dp * f * f1 / den
            x = x - step
            res%root = x
            res%iters = it
            res%step = abs(step)
            res%resid = abs(halley_f(fid, x))
            if (res%resid <= tol .or. res%step <= tol * max(1.0_dp, abs(x))) then
                res%converged = .true.
                exit
            end if
        end do
    end function halley_solve

    pure function halley_demo() result(s)
        real(dp) :: s
        type(halley_res_t) :: r
        r = halley_solve(4, 1.5_dp, 1.0e-13_dp, 40)
        s = r%root + r%resid
    end function halley_demo
end module m_hl66_core
