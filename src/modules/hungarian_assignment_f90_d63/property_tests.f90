module m_hun63_pt
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun63_types
    implicit none
contains
    recursive subroutine permute(cost, perm, k, n, best)
        real(dp), intent(in) :: cost(:, :)
        integer, intent(inout) :: perm(:)
        integer, intent(in) :: k, n
        real(dp), intent(inout) :: best
        real(dp) :: s
        integer :: i, tmp
        if (k > n) then
            s = 0.0_dp
            do i = 1, n
                s = s + cost(i, perm(i))
            end do
            if (s < best) best = s
            return
        end if
        do i = k, n
            tmp = perm(k)
            perm(k) = perm(i)
            perm(i) = tmp
            call permute(cost, perm, k + 1, n, best)
            tmp = perm(k)
            perm(k) = perm(i)
            perm(i) = tmp
        end do
    end subroutine permute

    function brute_square(cost) result(best)
        real(dp), intent(in) :: cost(:, :)
        real(dp) :: best
        integer :: perm(size(cost, 1)), i, n
        n = size(cost, 1)
        do i = 1, n
            perm(i) = i
        end do
        best = huge(1.0_dp)
        call permute(cost, perm, 1, n, best)
    end function brute_square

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
end module m_hun63_pt
program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_hun63_types
    use m_hun63_core
    use m_hun63_conc
    use m_hun63_inv
    implicit none
block
        use m_hun63_pt, only: brute_square, selected_cost
        real(dp) :: c(4, 4), d(4, 4), e(4, 4)
        type(hung_res_t) :: r
        integer :: i, j, k
        do k = 1, 3
            do i = 1, 4
                do j = 1, 4
                    c(i, j) = real(mod(i * 7 + j * 5 + k * 3, 11), dp)
                end do
            end do
            r = hungarian_solve(c)
            call assert_close_dp(r%cost, brute_square(c), 1.0e-12_dp)
            call assert_close_dp(selected_cost(c, r%assign), r%cost, 1.0e-12_dp)
            if (r%matched /= 4) error stop 'property matching size'
            if (minval(r%assign) < 1 .or. maxval(r%assign) > 4) then
                error stop 'property assignment range'
            end if
        end do
        d = 0.0_dp
        d(1, 1) = 1.0_dp
        d(2, 2) = 0.5_dp
        d(3, 3) = -2.0_dp
        d(4, 4) = 3.0_dp
        r = hungarian_solve(d)
        call assert_close_dp(r%cost, -2.0_dp, 1.0e-12_dp)
        e = 2.0_dp * d
        r = hungarian_solve(e)
        call assert_close_dp(r%cost, -4.0_dp, 1.0e-12_dp)
    end block
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
