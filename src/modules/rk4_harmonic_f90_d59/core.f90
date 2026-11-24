module m_rk4h_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_rk4h_types
    use m_rk4h_err
    use m_rk4h_ifc
    implicit none
contains
pure function rk4_harmonic_rad(x0, v0, dt, steps) result(norm2)
        real(dp), intent(in) :: x0, v0, dt
        integer, intent(in) :: steps
        real(dp) :: x, v, kx1, kv1, kx2, kv2, kx3, kv3, kx4, kv4, norm2
        integer :: i
        x = x0; v = v0
        do i = 1, steps
            kx1 = v; kv1 = -x
            kx2 = v + 0.5_dp*dt*kv1; kv2 = -(x + 0.5_dp*dt*kx1)
            kx3 = v + 0.5_dp*dt*kv2; kv3 = -(x + 0.5_dp*dt*kx2)
            kx4 = v + dt*kv3; kv4 = -(x + dt*kx3)
            x = x + (dt/6.0_dp)*(kx1 + 2.0_dp*kx2 + 2.0_dp*kx3 + kx4)
            v = v + (dt/6.0_dp)*(kv1 + 2.0_dp*kv2 + 2.0_dp*kv3 + kv4)
        end do
        norm2 = x*x + v*v
    end function rk4_harmonic_rad
end module m_rk4h_core
