program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_we64_types
    use m_we64_core
    use m_we64_inv
    use m_we64_val
    implicit none
block
        real(dp) :: partial(10), total, ratio
        type(wynn_res_t) :: r
        integer :: i
        ratio = 0.5_dp
        total = 0.0_dp
        do i = 1, 10
            total = total + ratio ** (i - 1)
            partial(i) = total
        end do
        r = wynn_epsilon(partial)
        call assert_close_dp(r%value, 2.0_dp, 1.0e-9_dp)
        if (r%order < 2) error stop 'accelerated order too low'
        partial = 3.25_dp
        r = wynn_epsilon(partial)
        call assert_close_dp(r%value, 3.25_dp, 1.0e-12_dp)
        if (r%order /= 0) error stop 'constant sequence should not accelerate'
        r = wynn_epsilon([1.0_dp])
        call assert_close_dp(r%value, 1.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
