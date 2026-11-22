module m_nroot_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nroot_types
    use m_nroot_err
    use m_nroot_ifc
    implicit none
contains
pure function newton_nth_root(c, n, x0, iters) result(x)
        real(dp), intent(in) :: c, x0
        integer, intent(in) :: n, iters
        real(dp) :: x, fx, dfx
        integer :: k
        x = x0
        do k = 1, iters
            fx = x**n - c
            dfx = real(n, dp) * (x**(n - 1))
            if (abs(dfx) < 1.0e-15_dp) exit
            x = x - fx / dfx
        end do
    end function newton_nth_root
end module m_nroot_core
