module m_he67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_he67_types
    use m_he67_err
    use m_he67_ifc
    implicit none
contains
pure function heun_rhs(fid, t, y) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: t, y
        real(dp) :: v
        select case (fid)
        case (1)
            v = y
        case (2)
            v = -y
        case (3)
            v = t + y
        case default
            v = 1.0_dp
        end select
    end function heun_rhs

    pure function heun_integrate(fid, t0, y0, dt, n) result(res)
        integer, intent(in) :: fid, n
        real(dp), intent(in) :: t0, y0, dt
        type(heun_res_t) :: res
        real(dp) :: t, y, k1, k2
        integer :: i
        t = t0
        y = y0
        do i = 1, n
            k1 = heun_rhs(fid, t, y)
            k2 = heun_rhs(fid, t + dt, y + dt * k1)
            y = y + 0.5_dp * dt * (k1 + k2)
            t = t + dt
        end do
        res%y = y
        res%t = t
        res%steps = n
    end function heun_integrate

    pure function heun_demo() result(s)
        real(dp) :: s
        type(heun_res_t) :: r
        r = heun_integrate(1, 0.0_dp, 1.0_dp, 0.01_dp, 100)
        s = r%y + r%t + real(r%steps, dp)
    end function heun_demo
end module m_he67_core
