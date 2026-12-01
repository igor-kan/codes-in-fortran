program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_br64_types
    use m_br64_core
    use m_br64_inv
    use m_br64_val
    implicit none
block
        real(dp) :: x0(2)
        type(broyden_res_t) :: r
        x0 = [1.5_dp, 2.0_dp]
        r = broyden_solve(x0, 1.0e-12_dp, 50)
        call assert_close_dp(r%x(1), 2.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%x(2), 4.0_dp, 1.0e-9_dp)
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
        if (r%iters < 1) error stop 'no Broyden iterations'
        x0 = [3.0_dp, 5.0_dp]
        r = broyden_solve(x0, 1.0e-12_dp, 60)
        call assert_close_dp(r%x(1), 2.0_dp, 1.0e-7_dp)
        call assert_close_dp(r%x(2), 4.0_dp, 1.0e-7_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
