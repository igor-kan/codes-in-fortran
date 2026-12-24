module m_heun24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_heun24_types
    use m_heun24_err
    use m_heun24_ifc
    implicit none
contains
pure function heun_decay(k_rate, y0, dt, steps) result(y)
        real(dp), intent(in) :: k_rate, y0, dt
        integer, intent(in) :: steps
        real(dp) :: y, y_pred, k1, k2
        integer :: i
        y = y0
        do i = 1, steps
            k1 = -k_rate * y
            y_pred = y + dt * k1
            k2 = -k_rate * y_pred
            y = y + 0.5_dp * dt * (k1 + k2)
        end do
    end function heun_decay
end module m_heun24_core
