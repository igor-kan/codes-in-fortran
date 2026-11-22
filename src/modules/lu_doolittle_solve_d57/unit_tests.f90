program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_doolu_types
    use m_doolu_core
    use m_doolu_inv
    use m_doolu_val
    implicit none
block
        real(dp) :: a(3, 3), b(3), x(3)
        a = reshape([2.0_dp,4.0_dp,2.0_dp, 1.0_dp,5.0_dp,2.0_dp, -1.0_dp,2.0_dp,4.0_dp], [3,3])
        b = [1.0_dp, 16.0_dp, 12.0_dp]
        call lu_solve(a, b, x, 3)
        call assert_close_dp(dot_product(a(1,:), x), b(1), 1.0e-11_dp)
        call assert_close_dp(dot_product(a(2,:), x), b(2), 1.0e-11_dp)
        call assert_close_dp(dot_product(a(3,:), x), b(3), 1.0e-11_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
