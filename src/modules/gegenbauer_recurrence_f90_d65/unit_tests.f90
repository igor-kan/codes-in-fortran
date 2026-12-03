program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gc65_types
    use m_gc65_core
    use m_gc65_inv
    use m_gc65_val
    implicit none
block
        real(dp) :: x
        x = 0.3_dp
        call assert_close_dp(gegenbauer_cn(0, 0.5_dp, x), 1.0_dp, 1.0e-14_dp)
        call assert_close_dp(gegenbauer_cn(2, 0.5_dp, x), 0.5_dp * (3.0_dp * x * x - 1.0_dp), 1.0e-13_dp)
        call assert_close_dp(gegenbauer_cn(3, 0.5_dp, x), 0.5_dp * (5.0_dp * x ** 3 - 3.0_dp * x), 1.0e-13_dp)
        call assert_close_dp(gegenbauer_cn(2, 1.0_dp, x), 4.0_dp * x * x - 1.0_dp, 1.0e-13_dp)
        call assert_close_dp(gegenbauer_cn(3, 1.0_dp, x), 8.0_dp * x ** 3 - 4.0_dp * x, 1.0e-13_dp)
        call assert_close_dp(gegenbauer_cn(1, 0.0_dp, 0.5_dp), 0.0_dp, 1.0e-14_dp)
        call assert_close_dp(gegenbauer_series([0.0_dp, 0.0_dp, 1.0_dp], 0.5_dp, x), &
            gegenbauer_cn(2, 0.5_dp, x), 1.0e-13_dp)
        call assert_close_dp(gegenbauer_series([2.0_dp, -1.0_dp, 0.5_dp, 0.25_dp], 1.0_dp, x), &
            2.0_dp - gegenbauer_cn(1, 1.0_dp, x) + 0.5_dp * gegenbauer_cn(2, 1.0_dp, x) &
            + 0.25_dp * gegenbauer_cn(3, 1.0_dp, x), 1.0e-13_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
