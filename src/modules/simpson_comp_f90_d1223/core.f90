module m_simps_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_simps_types
    use m_simps_err
    use m_simps_ifc
    implicit none
contains
function simpson_13(fn, a, b, n_even) result(area)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: a, b
        integer, intent(in) :: n_even
        real(dp) :: area, h, s
        integer :: i
        h = (b - a) / dble(n_even)
        s = fn(a) + fn(b)
        do i = 1, n_even - 1
            if (mod(i, 2) == 1) then
                s = s + 4.0_dp * fn(a + dble(i) * h)
            else
                s = s + 2.0_dp * fn(a + dble(i) * h)
            end if
        end do
        area = (h / 3.0_dp) * s
    end function simpson_13
end module m_simps_core
