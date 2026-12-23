module m_sp7_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_sp7_types
    use m_sp7_err
    use m_sp7_ifc
    implicit none
contains
pure function pell_fundamental(d) result(res)
        integer, intent(in) :: d
        type(pell_res_t) :: res
        integer :: m, den, a0, a, pm2, pm1, qm2, qm1, p, q, k
        res%d = d
        res%steps = 0
        res%x = 0
        res%y = 0
        if (d < 2 .or. d > 20) return
        a0 = int(sqrt(real(d, dp)))
        if (a0 * a0 == d) return
        m = 0
        den = 1
        a = a0
        pm2 = 0
        pm1 = 1
        qm2 = 1
        qm1 = 0
        do k = 1, 100
            p = a * pm1 + pm2
            q = a * qm1 + qm2
            if (p * p - d * q * q == 1) then
                res%x = p
                res%y = q
                res%steps = k
                return
            end if
            m = den * a - m
            den = (d - m * m) / den
            a = (a0 + m) / den
            pm2 = pm1
            pm1 = p
            qm2 = qm1
            qm1 = q
        end do
    end function pell_fundamental

    pure function sp7_demo() result(s)
        real(dp) :: s
        type(pell_res_t) :: r
        r = pell_fundamental(2)
        s = real(r%x + r%y + r%steps, dp)
    end function sp7_demo
end module m_sp7_core
