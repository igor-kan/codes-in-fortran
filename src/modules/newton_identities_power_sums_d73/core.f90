module m_ni7_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_ni7_types
    use m_ni7_err
    use m_ni7_ifc
    implicit none
contains
pure function power_sums_elem(p) result(res)
        real(dp), intent(in) :: p(:)
        type(elem_sym_res_t) :: res
        real(dp) :: ek(0:4), acc, term
        integer :: k, i
        res%order = 0
        res%e = 0.0_dp
        res%ok = .false.
        if (size(p) < 4) return
        ek = 0.0_dp
        ek(0) = 1.0_dp
        do k = 1, 4
            acc = 0.0_dp
            do i = 1, k
                term = ek(k - i) * p(i)
                if (mod(i, 2) == 1) then
                    acc = acc + term
                else
                    acc = acc - term
                end if
            end do
            ek(k) = acc / real(k, dp)
        end do
        res%e(1:4) = ek(1:4)
        res%order = 4
        res%ok = .true.
    end function power_sums_elem

    pure function ni7_demo() result(s)
        real(dp) :: s
        type(elem_sym_res_t) :: r
        r = power_sums_elem([10.0_dp, 30.0_dp, 100.0_dp, 354.0_dp])
        s = r%e(1) + r%e(2) + r%e(3) + r%e(4)
    end function ni7_demo
end module m_ni7_core
