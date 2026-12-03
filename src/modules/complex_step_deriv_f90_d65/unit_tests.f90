program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_cs65_types
    use m_cs65_core
    use m_cs65_inv
    use m_cs65_val
    implicit none
block
        type(cs_res_t) :: r
        integer :: fid
        do fid = 1, 4
            r = cs_step(fid, 0.6_dp, 1.0e-20_dp)
            call assert_close_dp(r%deriv, cs_exact(fid, 0.6_dp), 1.0e-12_dp)
            call assert_close_dp(r%step, 1.0e-20_dp, 1.0e-30_dp)
        end do
        r = cs_step(9, 0.6_dp, 1.0e-20_dp)
        call assert_close_dp(r%deriv, 0.0_dp, 1.0e-14_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
