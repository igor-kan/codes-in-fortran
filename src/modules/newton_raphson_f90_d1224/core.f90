module m_nr24_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nr24_types
    use m_nr24_err
    use m_nr24_ifc
    implicit none
contains
function nr_solve(fn, x0, tol) result(root)
        procedure(scalar_fn) :: fn
        real(dp), intent(in) :: x0, tol
        real(dp) :: x, fx, dfx, h, root
        integer :: k
        x = x0; h = 1.0e-6_dp
        do k = 1, 40
            fx = fn(x)
            if (abs(fx) < tol) exit
            dfx = (fn(x + h) - fn(x - h)) / (2.0_dp * h)
            x = x - fx / dfx
        end do
        root = x
    end function nr_solve
end module m_nr24_core
