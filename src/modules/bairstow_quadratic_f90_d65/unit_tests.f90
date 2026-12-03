program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bs65_types
    use m_bs65_core
    use m_bs65_inv
    use m_bs65_val
    implicit none
block
        real(dp) :: a(4)
        type(bairstow_res_t) :: r
        a = [1.0_dp, -1.0_dp, -1.0_dp, -2.0_dp]
        r = bairstow_factor(a, 0.95_dp, 1.05_dp, 1.0e-12_dp, 60)
        if (.not. r%converged) error stop 'Bairstow did not converge'
        call assert_close_dp(r%u, 1.0_dp, 1.0e-8_dp)
        call assert_close_dp(r%v, 1.0_dp, 1.0e-8_dp)
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
        call assert_close_dp(bairstow_remainder(a, r%u, r%v), 0.0_dp, 1.0e-8_dp)
        if (r%iters < 1) error stop 'no Bairstow iterations'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
