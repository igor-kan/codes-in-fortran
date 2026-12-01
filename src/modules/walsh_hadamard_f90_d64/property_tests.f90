program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_wh64_types
    use m_wh64_core
    use m_wh64_conc
    use m_wh64_inv
    implicit none
block
        real(dp) :: x(16), energy_x, energy_f
        type(fwht_res_t) :: f, g
        integer :: i
        do i = 1, 16
            x(i) = sin(real(i, dp))
        end do
        f = fwht_forward(x)
        energy_x = sum(x * x)
        energy_f = sum(f%data * f%data)
        call assert_close_dp(energy_f, 16.0_dp * energy_x, 1.0e-10_dp)
        g = fwht_inverse(f%data)
        call assert_close_dp(maxval(abs(g%data - x)), 0.0_dp, 1.0e-11_dp)
        call assert_close_dp(f%data(1), sum(x), 1.0e-11_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
