module m_tz67_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_tz67_types
    use m_tz67_err
    use m_tz67_ifc
    implicit none
contains
pure function trap_f(fid, x) result(v)
        integer, intent(in) :: fid
        real(dp), intent(in) :: x
        real(dp) :: v
        select case (fid)
        case (1)
            v = x * x
        case (2)
            v = exp(x)
        case (3)
            v = sin(x)
        case default
            v = 1.0_dp + x
        end select
    end function trap_f

    pure function trapezoid(fid, a, b, n) result(res)
        integer, intent(in) :: fid, n
        real(dp), intent(in) :: a, b
        type(trap_res_t) :: res
        real(dp) :: width, s
        integer :: i
        if (n < 1) then
            res%integral = 0.0_dp
            res%h = 0.0_dp
            res%panels = 0
            return
        end if
        width = (b - a) / real(n, dp)
        s = 0.5_dp * (trap_f(fid, a) + trap_f(fid, b))
        do i = 1, n - 1
            s = s + trap_f(fid, a + width * real(i, dp))
        end do
        res%integral = width * s
        res%h = width
        res%panels = n
    end function trapezoid

    pure function trapezoid_demo() result(s)
        real(dp) :: s
        type(trap_res_t) :: r
        r = trapezoid(1, 0.0_dp, 1.0_dp, 10)
        s = r%integral + r%h + real(r%panels, dp)
    end function trapezoid_demo
end module m_tz67_core
