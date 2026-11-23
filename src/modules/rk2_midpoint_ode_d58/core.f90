module m_rk2m_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk2m_types
    use m_rk2m_err
    use m_rk2m_ifc
    implicit none
contains
pure function rk2_midpoint(y0, rate, h, steps) result(y)
        real(dp), intent(in) :: y0, rate, h
        integer, intent(in) :: steps
        real(dp) :: y, k1, k2
        integer :: i
        y = y0
        do i = 1, steps
            k1 = rate * y
            k2 = rate * (y + 0.5_dp * h * k1)
            y = y + h * k2
        end do
    end function rk2_midpoint
end module m_rk2m_core
