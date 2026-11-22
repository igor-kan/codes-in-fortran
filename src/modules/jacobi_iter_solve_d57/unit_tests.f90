program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jacit_types
    use m_jacit_core
    use m_jacit_inv
    use m_jacit_val
    implicit none
block
        real(dp) :: a(2, 2), b(2), x(2)
        a = reshape([5.0_dp, 1.0_dp, 1.0_dp, 5.0_dp], [2, 2])
        b = [6.0_dp, 6.0_dp]
        call jacobi_solve(a, b, x, 2, 40)
        call assert_close_dp(x(1), 1.0_dp, 1.0e-9_dp)
        call assert_close_dp(x(2), 1.0_dp, 1.0e-9_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
