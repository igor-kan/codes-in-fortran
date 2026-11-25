module m_rk4_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4_types
    use m_rk4_err
    use m_rk4_ifc
    implicit none
contains
pure subroutine rk4_step_harm(omega, dt, x, v)
        real(dp), intent(in) :: omega, dt
        real(dp), intent(inout) :: x, v
        real(dp) :: k1x, k1v, k2x, k2v, k3x, k3v, k4x, k4v, w2
        w2 = omega * omega
        k1x = v
        k1v = -w2 * x
        k2x = v + 0.5_dp * dt * k1v
        k2v = -w2 * (x + 0.5_dp * dt * k1x)
        k3x = v + 0.5_dp * dt * k2v
        k3v = -w2 * (x + 0.5_dp * dt * k2x)
        k4x = v + dt * k3v
        k4v = -w2 * (x + dt * k3x)
        x = x + (dt / 6.0_dp) * (k1x + 2.0_dp*k2x + 2.0_dp*k3x + k4x)
        v = v + (dt / 6.0_dp) * (k1v + 2.0_dp*k2v + 2.0_dp*k3v + k4v)
    end subroutine rk4_step_harm
end module m_rk4_core
