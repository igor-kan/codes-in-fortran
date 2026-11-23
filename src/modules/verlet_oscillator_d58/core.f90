module m_verl_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_verl_types
    use m_verl_err
    use m_verl_ifc
    implicit none
contains
pure function verlet_harmonic_energy(x0, v0, dt, steps) result(energy)
        real(dp), intent(in) :: x0, v0, dt
        integer, intent(in) :: steps
        real(dp) :: x, v, a, a_next, energy
        integer :: i
        x = x0; v = v0
        do i = 1, steps
            a = -x
            x = x + v * dt + 0.5_dp * a * dt * dt
            a_next = -x
            v = v + 0.5_dp * (a + a_next) * dt
        end do
        energy = 0.5_dp * (x * x + v * v)
    end function verlet_harmonic_energy
end module m_verl_core
