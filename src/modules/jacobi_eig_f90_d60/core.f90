module m_jaceig_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_jaceig_types
    use m_jaceig_err
    use m_jaceig_ifc
    implicit none
contains
subroutine jacobi_sym_eig(n, a_in, evals, v_out)
        integer, intent(in) :: n
        real(dp), intent(in) :: a_in(n, n)
        real(dp), intent(out) :: evals(n), v_out(n, n)
        real(dp) :: a(n, n), tau, t, c, s, app, aqq, apq, aip, aiq, vip, viq
        integer :: sweep, p, q, i
        a = a_in
        v_out = 0.0_dp
        do i = 1, n
            v_out(i, i) = 1.0_dp
        end do
        do sweep = 1, 25
            do p = 1, n - 1
                do q = p + 1, n
                    if (abs(a(p, q)) < 1.0e-14_dp) cycle
                    tau = (a(q, q) - a(p, p)) / (2.0_dp * a(p, q))
                    if (tau >= 0.0_dp) then
                        t = 1.0_dp / (tau + sqrt(1.0_dp + tau*tau))
                    else
                        t = -1.0_dp / (-tau + sqrt(1.0_dp + tau*tau))
                    end if
                    c = 1.0_dp / sqrt(1.0_dp + t*t)
                    s = t * c
                    app = a(p, p); aqq = a(q, q); apq = a(p, q)
                    a(p, p) = app - t * apq
                    a(q, q) = aqq + t * apq
                    a(p, q) = 0.0_dp; a(q, p) = 0.0_dp
                    do i = 1, n
                        if (i /= p .and. i /= q) then
                            aip = a(i, p); aiq = a(i, q)
                            a(i, p) = c * aip - s * aiq; a(p, i) = a(i, p)
                            a(i, q) = s * aip + c * aiq; a(q, i) = a(i, q)
                        end if
                        vip = v_out(i, p); viq = v_out(i, q)
                        v_out(i, p) = c * vip - s * viq
                        v_out(i, q) = s * vip + c * viq
                    end do
                end do
            end do
        end do
        do i = 1, n
            evals(i) = a(i, i)
        end do
    end subroutine jacobi_sym_eig
end module m_jaceig_core
