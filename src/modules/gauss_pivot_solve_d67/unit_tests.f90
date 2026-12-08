program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_gs67_types
    use m_gs67_core
    use m_gs67_inv
    use m_gs67_val
    implicit none
block
        real(dp) :: a(2, 2), b(2), a3(3, 3), b3(3)
        real(dp) :: sing(2, 2), bs(2), swap(2, 2), bsw(2)
        type(gauss_res_t) :: r
        a = reshape([2.0_dp, 1.0_dp, 1.0_dp, 3.0_dp], [2, 2])
        b = [5.0_dp, 10.0_dp]
        r = gauss_solve(a, b)
        if (.not. r%ok) error stop 'gauss 2x2 failed'
        call assert_close_dp(r%x(1), 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%x(2), 3.0_dp, 1.0e-12_dp)
        a3 = reshape([4.0_dp, -1.0_dp, 0.0_dp, -1.0_dp, 4.0_dp, -1.0_dp, &
                      0.0_dp, -1.0_dp, 3.0_dp], [3, 3])
        b3 = [15.0_dp, 10.0_dp, 10.0_dp]
        r = gauss_solve(a3, b3)
        if (.not. r%ok) error stop 'gauss 3x3 failed'
        call assert_close_dp(r%x(1), 5.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%x(2), 5.0_dp, 1.0e-10_dp)
        call assert_close_dp(r%x(3), 5.0_dp, 1.0e-10_dp)
        sing = reshape([1.0_dp, 2.0_dp, 2.0_dp, 4.0_dp], [2, 2])
        bs = [1.0_dp, 2.0_dp]
        r = gauss_solve(sing, bs)
        if (r%ok) error stop 'gauss accepted a singular matrix'
        swap = reshape([0.0_dp, 1.0_dp, 1.0_dp, 0.0_dp], [2, 2])
        bsw = [2.0_dp, 3.0_dp]
        r = gauss_solve(swap, bsw)
        if (.not. r%ok) error stop 'gauss pivoting failed'
        call assert_close_dp(r%x(1), 3.0_dp, 1.0e-12_dp)
        call assert_close_dp(r%x(2), 2.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
