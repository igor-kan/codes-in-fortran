program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vd66_types
    use m_vd66_core
    use m_vd66_inv
    use m_vd66_val
    implicit none
block
        real(dp) :: xs(4), bs(4), coef(4), val
        type(vander_res_t) :: r
        integer :: i, k
        xs = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp]
        coef = [1.0_dp, -2.0_dp, 0.5_dp, -0.25_dp]
        do i = 1, 4
            val = 0.0_dp
            do k = 4, 1, -1
                val = val * xs(i) + coef(k)
            end do
            bs(i) = val
        end do
        r = vander_solve(xs, bs)
        if (r%n /= 4) error stop 'vandermonde size mismatch'
        do k = 1, 4
            call assert_close_dp(r%c(k), coef(k), 1.0e-10_dp)
        end do
        call assert_close_dp(r%resid, 0.0_dp, 1.0e-9_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
