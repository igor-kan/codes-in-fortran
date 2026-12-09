program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nvl68_types
    use m_nvl68_core
    use m_nvl68_inv
    use m_nvl68_val
    implicit none
real(dp) :: xs2(2), ys2(2), xs3(3), ys3(3), xs4(4), ys4(4)
    xs2 = [0.0_dp, 1.0_dp]
    ys2 = [1.0_dp, 3.0_dp]
    call assert_close_dp(neville_eval(xs2, ys2, 0.5_dp), 2.0_dp, 1.0e-12_dp)
    call assert_close_dp(neville_eval(xs2, ys2, 1.0_dp), 3.0_dp, 1.0e-12_dp)
    xs3 = [0.0_dp, 1.0_dp, 2.0_dp]
    ys3 = [1.0_dp, 4.0_dp, 9.0_dp]
    call assert_close_dp(neville_eval(xs3, ys3, 3.0_dp), 16.0_dp, 1.0e-10_dp)
    xs4 = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp]
    ys4 = [1.0_dp, 3.0_dp, 5.0_dp, 7.0_dp]
    call assert_close_dp(neville_eval(xs4, ys4, 1.5_dp), 4.0_dp, 1.0e-10_dp)
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
