program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_cs65_types
    use m_cs65_core
    use m_cs65_conc
    use m_cs65_inv
    implicit none
block
        real(dp) :: xs(3), x, cd, ce, hc
        type(cs_res_t) :: r
        integer :: fid, i
        xs = [0.4_dp, 0.7_dp, 1.3_dp]
        hc = 1.0e-3_dp
        do fid = 1, 4
            do i = 1, 3
                x = xs(i)
                r = cs_step(fid, x, 1.0e-20_dp)
                ce = abs(r%deriv - cs_exact(fid, x))
                cd = abs((cs_value(fid, x + hc) - cs_value(fid, x - hc)) / (2.0_dp * hc) - cs_exact(fid, x))
                if (ce > 1.0e-11_dp) error stop 'complex-step accuracy lost'
                if (ce >= cd) error stop 'complex step not better than central difference'
            end do
        end do
        r = cs_step(2, 0.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%deriv, 1.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
