module m_bez72_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bez72_types
    use m_bez72_err
    use m_bez72_ifc
    implicit none
contains
pure function bezier_eval(ctrl, t) result(res)
        real(dp), intent(in) :: ctrl(:, :), t
        type(bezier_res_t) :: res
        real(dp) :: work(2, 8), dwork(2, 8)
        integer :: n, r, i
        n = size(ctrl, 2)
        res%degree = n - 1
        res%p = 0.0_dp
        res%d = 0.0_dp
        if (n < 1 .or. n > 8) return
        work = 0.0_dp
        do i = 1, n
            work(:, i) = ctrl(:, i)
        end do
        do r = 1, n - 1
            do i = 1, n - r
                work(:, i) = (1.0_dp - t) * work(:, i) + t * work(:, i + 1)
            end do
        end do
        res%p = work(:, 1)
        if (n >= 2) then
            dwork = 0.0_dp
            do i = 1, n - 1
                dwork(:, i) = real(n - 1, dp) * (ctrl(:, i + 1) - ctrl(:, i))
            end do
            do r = 1, n - 2
                do i = 1, n - 1 - r
                    dwork(:, i) = (1.0_dp - t) * dwork(:, i) + t * dwork(:, i + 1)
                end do
            end do
            res%d = dwork(:, 1)
        end if
    end function bezier_eval

    pure function bez_demo() result(s)
        real(dp) :: s
        real(dp) :: ctrl(2, 3)
        type(bezier_res_t) :: r
        ctrl(:, 1) = [0.0_dp, 0.0_dp]
        ctrl(:, 2) = [1.0_dp, 2.0_dp]
        ctrl(:, 3) = [2.0_dp, 0.0_dp]
        r = bezier_eval(ctrl, 0.5_dp)
        s = r%p(1) + r%p(2) + r%d(1) + real(r%degree, dp)
    end function bez_demo
end module m_bez72_core
