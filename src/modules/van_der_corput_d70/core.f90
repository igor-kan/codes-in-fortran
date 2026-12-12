module m_vdc70_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vdc70_types
    use m_vdc70_err
    use m_vdc70_ifc
    implicit none
contains
pure function vdc_sequence(n, base) result(res)
        integer, intent(in) :: n, base
        type(vdc_res_t) :: res
        integer :: i, k
        real(dp) :: b, v, f
        res%base = base
        res%n = n
        if (n <= 0 .or. base < 2) then
            allocate(res%values(0))
            return
        end if
        allocate(res%values(n))
        b = real(base, dp)
        do i = 1, n
            k = i
            v = 0.0_dp
            f = 1.0_dp / b
            do while (k > 0)
                v = v + f * real(mod(k, base), dp)
                k = k / base
                f = f / b
            end do
            res%values(i) = v
        end do
    end function vdc_sequence

    pure function vdc_demo() result(s)
        real(dp) :: s
        type(vdc_res_t) :: r
        r = vdc_sequence(8, 3)
        s = sum(r%values) + real(r%base, dp) + real(r%n, dp)
    end function vdc_demo
end module m_vdc70_core
