module m_rch68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rch68_types
    use m_rch68_err
    use m_rch68_ifc
    implicit none
contains
pure function rich_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = x * x
        case (2)
            v = sin(x)
        case (3)
            v = exp(x)
        case default
            v = x ** 3
        end select
    end function rich_f

    pure function richardson_deriv(fid, x, h0, levels) result(res)
        integer, intent(in) :: fid, levels
        real(dp), intent(in) :: x, h0
        type(richardson_res_t) :: res
        integer, parameter :: maxlev = 12
        integer :: nlev, i, k
        real(dp) :: h, r(0:maxlev, 0:maxlev)
        res%deriv = 0.0_dp
        res%error_est = huge(1.0_dp)
        res%levels = 0
        if (abs(h0) < 1.0e-300_dp) return
        nlev = max(0, min(levels, maxlev))
        r = 0.0_dp
        do i = 0, nlev
            h = h0 / real(2 ** i, dp)
            r(i, 0) = (rich_f(fid, x + h) - rich_f(fid, x - h)) / (2.0_dp * h)
        end do
        do i = 1, nlev
            do k = 1, i
                r(i, k) = r(i, k - 1) + (r(i, k - 1) - r(i - 1, k - 1)) / &
                          real(4 ** k - 1, dp)
            end do
        end do
        res%deriv = r(nlev, nlev)
        if (nlev >= 1) then
            res%error_est = abs(r(nlev, nlev) - r(nlev - 1, nlev - 1))
        end if
        res%levels = nlev
    end function richardson_deriv

    pure function richardson_demo() result(s)
        real(dp) :: s
        type(richardson_res_t) :: r
        r = richardson_deriv(1, 1.5_dp, 0.25_dp, 6)
        s = r%deriv + r%error_est + real(r%levels, dp)
    end function richardson_demo
end module m_rch68_core
