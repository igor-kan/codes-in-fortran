module m_hun63_ut
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun63_types
    implicit none
contains
    pure function selected_cost(cost, assign) result(g)
        real(dp), intent(in) :: cost(:, :)
        integer, intent(in) :: assign(:)
        real(dp) :: g
        integer :: i
        g = 0.0_dp
        do i = 1, size(assign)
            if (assign(i) >= 1) g = g + cost(i, assign(i))
        end do
    end function selected_cost
end module m_hun63_ut
program test_unit
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun63_types
    use m_hun63_core
    use m_hun63_inv
    use m_hun63_val
    implicit none
block
        use m_hun63_ut, only: selected_cost
        real(dp) :: c3(3, 3), c2(2, 3), c1m(3, 1)
        type(hung_res_t) :: r
        c3 = reshape([4.0_dp, 2.0_dp, 3.0_dp, 1.0_dp, 0.0_dp, 2.0_dp, &
            3.0_dp, 5.0_dp, 2.0_dp], [3, 3])
        r = hungarian_solve(c3)
        call assert_close_dp(r%cost, 5.0_dp, 1.0e-12_dp)
        call assert_close_dp(selected_cost(c3, r%assign), r%cost, 1.0e-12_dp)
        if (r%matched /= 3) error stop 'square matching size'
        c2 = reshape([1.0_dp, 4.0_dp, 5.0_dp, 0.0_dp, 3.0_dp, 2.0_dp], [2, 3])
        r = hungarian_solve(c2)
        call assert_close_dp(r%cost, 1.0_dp, 1.0e-12_dp)
        call assert_close_dp(selected_cost(c2, r%assign), r%cost, 1.0e-12_dp)
        if (r%matched /= 2) error stop 'wide matching size'
        c1m = reshape([9.0_dp, 2.0_dp, 7.0_dp], [3, 1])
        r = hungarian_solve(c1m)
        call assert_close_dp(r%cost, 2.0_dp, 1.0e-12_dp)
        call assert_close_dp(selected_cost(c1m, r%assign), r%cost, 1.0e-12_dp)
        if (r%matched /= 1) error stop 'tall matching size'
    end block
    block
        integer :: st
        call check_pos_n(1, st)
        if (st /= 0) error stop 'val failed'
    end block
end program test_unit
