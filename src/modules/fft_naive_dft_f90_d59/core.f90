module m_dftf_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_dftf_types
    use m_dftf_err
    use m_dftf_ifc
    implicit none
contains
function dft_parseval_energy(x, n) result(e_freq)
        integer, intent(in) :: n
        real(dp), intent(in) :: x(n)
        real(dp) :: e_freq, re, im, ang, pi_val
        integer :: k, j
        pi_val = 4.0_dp * atan(1.0_dp)
        e_freq = 0.0_dp
        do k = 0, n - 1
            re = 0.0_dp; im = 0.0_dp
            do j = 0, n - 1
                ang = 2.0_dp * pi_val * real(k * j, dp) / real(n, dp)
                re = re + x(j + 1) * cos(ang)
                im = im - x(j + 1) * sin(ang)
            end do
            e_freq = e_freq + (re * re + im * im)
        end do
        e_freq = e_freq / real(n, dp)
    end function dft_parseval_energy
end module m_dftf_core
