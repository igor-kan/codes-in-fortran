program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bisect_types
    use m_bisect_core
    use m_bisect_inv
    use m_bisect_val
    implicit none
block
        real(dp) :: r
        r = bisect_cuberoot(64.0_dp, 0.0_dp, 10.0_dp, 55)
        call assert_close_dp(r, 4.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
