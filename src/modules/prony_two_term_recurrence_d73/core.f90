module m_pr7_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_pr7_types
    use m_pr7_err
    use m_pr7_ifc
    implicit none
contains
pure function prony_fit2(seq) result(res)
        real(dp), intent(in) :: seq(:)
        type(prony_res_t) :: res
        real(dp) :: x0, x1, x2, x3, det, pnext
        if (size(seq) < 4) return
        x0 = seq(1)
        x1 = seq(2)
        x2 = seq(3)
        x3 = seq(4)
        det = x1 * x1 - x0 * x2
        if (abs(det) < 1.0e-12_dp) return
        res%a1 = (x2 * x1 - x0 * x3) / det
        res%a2 = (x1 * x3 - x2 * x2) / det
        pnext = res%a1 * x3 + res%a2 * x2
        res%next_val = pnext
        if (size(seq) >= 5) then
            res%residual = abs(seq(5) - pnext)
        end if
        res%ok = .true.
    end function prony_fit2

    pure function pr7_demo() result(s)
        real(dp) :: s
        type(prony_res_t) :: r
        r = prony_fit2([2.0_dp, 5.0_dp, 13.0_dp, 35.0_dp, 97.0_dp])
        s = r%next_val + r%a1 - r%a2
    end function pr7_demo
end module m_pr7_core
