program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gr64_types
    use m_gr64_core
    use m_gr64_inv
    use m_gr64_val
    implicit none
block
        real(dp) :: c(1:3), d(1:3)
        c = [2.0_dp, -3.0_dp, 1.0_dp]
        d = graeffe_square(c)
        call assert_close_dp(d(1), 4.0_dp, 1.0e-12_dp)
        call assert_close_dp(d(2), -5.0_dp, 1.0e-12_dp)
        call assert_close_dp(d(3), 1.0_dp, 1.0e-12_dp)
        d = graeffe_square(d)
        call assert_close_dp(d(1), 16.0_dp, 1.0e-12_dp)
        call assert_close_dp(d(2), -17.0_dp, 1.0e-12_dp)
        call assert_close_dp(d(3), 1.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
