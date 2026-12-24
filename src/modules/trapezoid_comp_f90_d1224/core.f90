module m_trap24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_trap24_types
    use m_trap24_err
    use m_trap24_ifc
    implicit none
contains
function trap_integrate(fn, a, b, n) result(area)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: a, b
        integer, intent(in) :: n
        real(dp) :: h, s, area
        integer :: i
        h = (b - a) / dble(n)
        s = 0.5_dp * (fn(a) + fn(b))
        do i = 1, n - 1
            s = s + fn(a + dble(i) * h)
        end do
        area = h * s
    end function trap_integrate
end module m_trap24_core
