program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vdc70_types
    use m_vdc70_core
    use m_vdc70_conc
    use m_vdc70_inv
    implicit none
type(vdc_res_t) :: r
    integer :: trial, i
    real(dp) :: bval
    do trial = 2, 5
        r = vdc_sequence(40, trial)
        if (r%n /= 40) error stop 'vdc prop n'
        if (size(r%values) /= 40) error stop 'vdc prop size'
        if (r%base /= trial) error stop 'vdc prop base'
        do i = 1, 40
            if (r%values(i) < 0.0_dp) error stop 'vdc prop low'
            if (r%values(i) >= 1.0_dp) error stop 'vdc prop high'
        end do
        bval = real(trial, dp)
        call assert_close_dp(r%values(1), 1.0_dp / bval, 1.0e-14_dp)
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
