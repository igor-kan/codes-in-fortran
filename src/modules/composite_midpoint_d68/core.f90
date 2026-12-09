module m_mid68_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_mid68_types
    use m_mid68_err
    use m_mid68_ifc
    implicit none
contains
pure function mid_f(fid, x) result(v)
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
    end function mid_f

    pure function midpoint_rule(fid, a, b, n) result(res)
        integer, intent(in) :: fid, n
        real(dp), intent(in) :: a, b
        type(midpoint_res_t) :: res
        real(dp) :: width, s
        integer :: i
        if (n < 1) then
            res%integral = 0.0_dp
            res%h = 0.0_dp
            res%panels = 0
            return
        end if
        width = (b - a) / real(n, dp)
        s = 0.0_dp
        do i = 1, n
            s = s + mid_f(fid, a + width * (real(i, dp) - 0.5_dp))
        end do
        res%integral = width * s
        res%h = width
        res%panels = n
    end function midpoint_rule

    pure function midpoint_demo() result(s)
        real(dp) :: s
        type(midpoint_res_t) :: r
        r = midpoint_rule(1, 0.0_dp, 1.0_dp, 10)
        s = r%integral + r%h + real(r%panels, dp)
    end function midpoint_demo
end module m_mid68_core
