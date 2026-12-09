module m_hun68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun68_types
    use m_hun68_err
    use m_hun68_ifc
    implicit none
contains
pure function heun_f(fid, t, y) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: t, y
        real(dp) :: v
        select case (fid)
        case (1)
            v = y
        case (2)
            v = -y
        case (3)
            v = t * y
        case default
            v = 1.0_dp
        end select
    end function heun_f

    pure function heun_integrate(fid, t0, t1, y0, nstep) result(res)
        integer, intent(in) :: fid, nstep
        real(dp), intent(in) :: t0, t1, y0
        type(heun_res_t) :: res
        real(dp) :: t, y, h, k1, k2
        integer :: i
        res%y = y0
        res%steps = 0
        res%ok = .false.
        if (nstep < 1) return
        h = (t1 - t0) / real(nstep, dp)
        y = y0
        do i = 1, nstep
            t = t0 + h * real(i - 1, dp)
            k1 = heun_f(fid, t, y)
            k2 = heun_f(fid, t + h, y + h * k1)
            y = y + 0.5_dp * h * (k1 + k2)
        end do
        res%y = y
        res%steps = nstep
        res%ok = .true.
    end function heun_integrate

    pure function heun_demo() result(s)
        real(dp) :: s
        type(heun_res_t) :: r
        r = heun_integrate(2, 0.0_dp, 1.0_dp, 1.0_dp, 100)
        s = r%y + real(r%steps, dp)
    end function heun_demo
end module m_hun68_core
