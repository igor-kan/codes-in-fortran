module m_sor1d_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sor1d_types
    use m_sor1d_err
    use m_sor1d_ifc
    implicit none
contains
subroutine sor_laplace_1d(u, n, u_left, u_right, omega, sweeps)
        integer, intent(in) :: n, sweeps
        real(dp), intent(in) :: u_left, u_right, omega
        real(dp), intent(out) :: u(n)
        integer :: k, i
        real(dp) :: gs
        u = 0.0_dp
        u(1) = u_left; u(n) = u_right
        do k = 1, sweeps
            do i = 2, n - 1
                gs = 0.5_dp * (u(i - 1) + u(i + 1))
                u(i) = (1.0_dp - omega) * u(i) + omega * gs
            end do
        end do
    end subroutine sor_laplace_1d
end module m_sor1d_core
