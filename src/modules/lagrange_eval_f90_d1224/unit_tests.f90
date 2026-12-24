program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_lag24_types
    use m_lag24_core
    use m_lag24_inv
    use m_lag24_val
    implicit none
block
        real(dp) :: xs(4), ys(4), got
        xs = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp]
        ys = xs * xs + 1.0_dp
        got = lagrange_at(4, xs, ys, 1.5_dp)
        call assert_close_dp(got, 3.25_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
