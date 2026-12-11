module m_syn69_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_syn69_types
    use m_syn69_err
    use m_syn69_ifc
    implicit none
contains
pure function synth_divide(a, r) result(res)
        real(dp), intent(in) :: a(:), r
        type(synth_res_t) :: res
        integer :: n, i
        n = size(a) - 1
        if (n < 1) then
            allocate(res%quotient(0))
            res%remainder = 0.0_dp
            res%degree = 0
            return
        end if
        allocate(res%quotient(n))
        res%quotient(1) = a(1)
        do i = 2, n
            res%quotient(i) = a(i) + r * res%quotient(i - 1)
        end do
        res%remainder = a(n + 1) + r * res%quotient(n)
        res%degree = n - 1
    end function synth_divide

    pure function poly_eval(a, x) result(v)
        real(dp), intent(in) :: a(:), x
        real(dp) :: v
        integer :: i
        v = 0.0_dp
        do i = 1, size(a)
            v = v * x + a(i)
        end do
    end function poly_eval

    pure function synth_demo() result(s)
        real(dp) :: s
        type(synth_res_t) :: r
        r = synth_divide([1.0_dp, -3.0_dp, 2.0_dp], 1.0_dp)
        s = r%remainder + real(r%degree, dp) + sum(r%quotient)
    end function synth_demo
end module m_syn69_core
