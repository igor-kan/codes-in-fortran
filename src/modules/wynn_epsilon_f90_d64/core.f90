module m_we64_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_we64_types
    use m_we64_err
    use m_we64_ifc
    implicit none
contains
pure function wynn_epsilon(partial) result(res)
        real(dp), intent(in) :: partial(:)
        type(wynn_res_t) :: res
        real(dp), allocatable :: e(:, :)
        real(dp) :: denom, scale
        logical :: clean_level
        integer :: n, level, i, best, max_clean
        n = size(partial)
        if (n < 1) then
            res%value = 0.0_dp
            res%order = 0
            return
        end if
        if (maxval(partial) - minval(partial) <= 1.0e-14_dp) then
            res%value = partial(1)
            res%order = 0
            return
        end if
        allocate(e(0:n, 0:n))
        e = 0.0_dp
        do i = 1, n
            e(0, i - 1) = partial(i)
        end do
        max_clean = 0
        do level = 1, n - 1
            clean_level = .true.
            do i = 0, n - 1 - level
                denom = e(level - 1, i + 1) - e(level - 1, i)
                scale = 1.0_dp + abs(e(level - 1, i + 1)) + abs(e(level - 1, i))
                if (abs(denom) > 1.0e-12_dp * scale) then
                    if (level == 1) then
                        e(level, i) = 1.0_dp / denom
                    else
                        e(level, i) = e(level - 2, i + 1) + 1.0_dp / denom
                    end if
                else
                    clean_level = .false.
                    exit
                end if
            end do
            if (.not. clean_level) exit
            max_clean = level
        end do
        best = 0
        do level = 2, max_clean, 2
            best = level
        end do
        res%value = e(best, 0)
        res%order = best
    end function wynn_epsilon

    pure function wynn_demo(partial) result(s)
        real(dp), intent(in) :: partial(:)
        real(dp) :: s
        type(wynn_res_t) :: r
        r = wynn_epsilon(partial)
        s = r%value
    end function wynn_demo
end module m_we64_core
