module m_girk_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_girk_types
    use m_girk_err
    use m_girk_ifc
    implicit none
contains
pure function gauss2_step(fn, y0, h) result(y1)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: y0, h
        real(dp) :: y1, k1, k2, n1, n2, a11, a12, a21, a22, sq3
        integer :: it
        sq3 = sqrt(3.0_dp)
        a11 = 0.25_dp
        a12 = 0.25_dp - sq3 / 6.0_dp
        a21 = 0.25_dp + sq3 / 6.0_dp
        a22 = 0.25_dp
        k1 = fn(y0)
        k2 = fn(y0)
        do it = 1, 60
            n1 = fn(y0 + h * (a11 * k1 + a12 * k2))
            n2 = fn(y0 + h * (a21 * k1 + a22 * k2))
            if (abs(n1 - k1) + abs(n2 - k2) < 1.0e-15_dp) then
                k1 = n1
                k2 = n2
                exit
            end if
            k1 = n1
            k2 = n2
        end do
        y1 = y0 + 0.5_dp * h * (k1 + k2)
    end function gauss2_step

    pure function integrate_gauss2(fn, y0, h, nsteps) result(y)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: y0, h
        integer, intent(in) :: nsteps
        real(dp) :: y
        integer :: k
        y = y0
        do k = 1, nsteps
            y = gauss2_step(fn, y, h)
        end do
    end function integrate_gauss2
end module m_girk_core
