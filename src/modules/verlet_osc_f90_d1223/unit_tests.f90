program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vlet_types
    use m_vlet_core
    use m_vlet_inv
    use m_vlet_val
    implicit none
block
        real(dp) :: x, v
        integer :: k
        x = 1.0_dp; v = 0.0_dp
        do k = 1, 50
            call verlet_step(1.5_dp, 0.02_dp, x, v)
        end do
        do k = 1, 50
            call verlet_step(1.5_dp, -0.02_dp, x, v)
        end do
        call assert_close_dp(x, 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(v, 0.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
