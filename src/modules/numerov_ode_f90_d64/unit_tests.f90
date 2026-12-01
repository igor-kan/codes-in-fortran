program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_nv64_types
    use m_nv64_core
    use m_nv64_inv
    use m_nv64_val
    implicit none
block
        type(numerov_res_t) :: r
        real(dp) :: err
        integer :: i
        r = numerov_cos(1.0_dp, 0.05_dp, 100)
        err = 0.0_dp
        do i = 0, 100
            err = max(err, abs(r%y(i) - cos(0.05_dp * real(i, dp))))
        end do
        call assert_close_dp(err, 0.0_dp, 5.0e-7_dp)
        call assert_close_dp(r%y(0), 1.0_dp, 1.0e-14_dp)
        call assert_close_dp(r%y(100), cos(5.0_dp), 5.0e-7_dp)
        if (r%n /= 100) error stop 'unexpected integration length'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
