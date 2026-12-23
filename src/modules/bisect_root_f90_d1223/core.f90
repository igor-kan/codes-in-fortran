module m_bisec_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisec_types
    use m_bisec_err
    use m_bisec_ifc
    implicit none
contains
function bisect_root(fn, a_in, b_in, tol) result(root)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: a_in, b_in, tol
        real(dp) :: a, b, mid, fa, fm, root
        integer :: k
        a = a_in; b = b_in; fa = fn(a)
        do k = 1, 80
            mid = 0.5_dp * (a + b)
            fm = fn(mid)
            if (abs(fm) < tol .or. (b - a) < tol) then
                root = mid; return
            end if
            if (fa * fm <= 0.0_dp) then
                b = mid
            else
                a = mid; fa = fm
            end if
        end do
        root = 0.5_dp * (a + b)
    end function bisect_root
end module m_bisec_core
