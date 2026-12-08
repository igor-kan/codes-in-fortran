program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_he67_types
    use m_he67_core
    use m_he67_inv
    use m_he67_val
    implicit none
block
        type(heun_res_t) :: r
        r = heun_integrate(1, 0.0_dp, 1.0_dp, 0.0005_dp, 2000)
        call assert_close_dp(r%y, exp(1.0_dp), 1.0e-5_dp)
        call assert_close_dp(r%t, 1.0_dp, 1.0e-12_dp)
        if (r%steps /= 2000) error stop 'heun step count mismatch'
        r = heun_integrate(2, 0.0_dp, 1.0_dp, 0.0005_dp, 2000)
        call assert_close_dp(r%y, exp(-1.0_dp), 1.0e-5_dp)
        r = heun_integrate(4, 0.0_dp, 0.0_dp, 0.1_dp, 10)
        call assert_close_dp(r%y, 1.0_dp, 1.0e-12_dp)
        r = heun_integrate(3, 0.0_dp, 0.0_dp, 0.0005_dp, 2000)
        call assert_close_dp(r%y, exp(1.0_dp) - 2.0_dp, 1.0e-4_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
