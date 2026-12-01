program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_wh64_types
    use m_wh64_core
    use m_wh64_inv
    use m_wh64_val
    implicit none
block
        real(dp) :: x(8), y(8)
        type(fwht_res_t) :: f, g
        integer :: i
        x = [1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp, 5.0_dp, 6.0_dp, 7.0_dp, 8.0_dp]
        f = fwht_forward(x)
        call assert_close_dp(f%data(1), 36.0_dp, 1.0e-12_dp)
        call assert_close_dp(f%data(2), -4.0_dp, 1.0e-12_dp)
        g = fwht_inverse(f%data)
        do i = 1, 8
            y(i) = abs(g%data(i) - x(i))
        end do
        call assert_close_dp(maxval(y), 0.0_dp, 1.0e-12_dp)
        if (f%n /= 8) error stop 'unexpected transform length'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
