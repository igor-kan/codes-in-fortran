module m_rmb68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rmb68_types
    use m_rmb68_err
    use m_rmb68_ifc
    implicit none
contains
pure function romb_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = x * x
        case (2)
            v = exp(x)
        case (3)
            v = x ** 3
        case default
            v = 1.0_dp
        end select
    end function romb_f

    pure function romberg_rule(fid, a, b, levels) result(res)
        integer, intent(in) :: fid, levels
        real(dp), intent(in) :: a, b
        type(romberg_res_t) :: res
        integer, parameter :: maxlev = 10
        integer :: nlev, i, k, j
        real(dp) :: h, s, r(0:maxlev, 0:maxlev)
        nlev = max(0, min(levels, maxlev))
        r = 0.0_dp
        r(0, 0) = 0.5_dp * (b - a) * (romb_f(fid, a) + romb_f(fid, b))
        do i = 1, nlev
            h = (b - a) / real(2 ** i, dp)
            s = 0.0_dp
            do j = 1, 2 ** (i - 1)
                s = s + romb_f(fid, a + (2.0_dp * real(j, dp) - 1.0_dp) * h)
            end do
            r(i, 0) = 0.5_dp * r(i - 1, 0) + h * s
            do k = 1, i
                r(i, k) = r(i, k - 1) + (r(i, k - 1) - r(i - 1, k - 1)) / &
                          real(4 ** k - 1, dp)
            end do
        end do
        res%integral = r(nlev, nlev)
        res%levels = nlev
        res%ok = .true.
    end function romberg_rule

    pure function romberg_demo() result(s)
        real(dp) :: s
        type(romberg_res_t) :: r
        r = romberg_rule(1, 0.0_dp, 1.0_dp, 6)
        s = r%integral + real(r%levels, dp)
    end function romberg_demo
end module m_rmb68_core
