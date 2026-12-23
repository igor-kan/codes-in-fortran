module m_vlet_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vlet_types
    use m_vlet_err
    use m_vlet_ifc
    implicit none
contains
pure subroutine verlet_step(omega, dt, x, v)
        real(dp), intent(in) :: omega, dt
        real(dp), intent(inout) :: x, v
        real(dp) :: w2, a0, a1
        w2 = omega * omega
        a0 = -w2 * x
        x = x + v * dt + 0.5_dp * a0 * dt * dt
        a1 = -w2 * x
        v = v + 0.5_dp * (a0 + a1) * dt
    end subroutine verlet_step
end module m_vlet_core
