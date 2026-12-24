module m_trap24_ut_fn
    use, intrinsic :: iso_fortran_env, only: dp => real64
    implicit none
contains
    pure function f_lin24(x) result(y)
        real(dp), intent(in) :: x
        real(dp) :: y
        y = 3.0_dp * x + 1.0_dp
    end function f_lin24
end module m_trap24_ut_fn
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_trap24_types
    use m_trap24_core
    use m_trap24_inv
    use m_trap24_val
    implicit none
block
        use m_trap24_ut_fn
        real(dp) :: q
        q = trap_integrate(f_lin24, 0.0_dp, 4.0_dp, 8)
        call assert_close_dp(q, 28.0_dp, 1.0e-12_dp)
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
