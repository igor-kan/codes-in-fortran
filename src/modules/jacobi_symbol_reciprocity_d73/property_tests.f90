program test_props
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_js7_types
    use m_js7_core
    use m_js7_conc
    use m_js7_inv
    implicit none
type(jacobi_res_t) :: r
    integer :: n, a, b, m, v1, v2, v3, jmn, jnm, signv
    integer :: g, gtmp, rem
    do n = 3, 19, 2
        do a = 1, 8
            do b = 1, 8
                r = jacobi_symbol(a, n)
                v1 = r%value
                r = jacobi_symbol(b, n)
                v2 = r%value
                r = jacobi_symbol(a * b, n)
                v3 = r%value
                if (v3 /= v1 * v2) error stop 'jacobi prop mult'
                g = a
                gtmp = n
                do while (gtmp /= 0)
                    rem = mod(g, gtmp)
                    g = gtmp
                    gtmp = rem
                end do
                if (g > 1) then
                    if (v1 /= 0) error stop 'jacobi prop zero'
                else
                    if (abs(v1) /= 1) error stop 'jacobi prop unit'
                end if
            end do
        end do
    end do
    do m = 3, 15, 2
        do n = 3, 15, 2
            g = m
            gtmp = n
            do while (gtmp /= 0)
                rem = mod(g, gtmp)
                g = gtmp
                gtmp = rem
            end do
            if (g /= 1) cycle
            r = jacobi_symbol(m, n)
            jmn = r%value
            r = jacobi_symbol(n, m)
            jnm = r%value
            if (mod(m, 4) == 3 .and. mod(n, 4) == 3) then
                signv = -1
            else
                signv = 1
            end if
            if (jmn * jnm /= signv) error stop 'jacobi prop reciprocity'
        end do
    end do
    block
        real(dp) :: m(2, 2), nrms(2)
        m = reshape([1.0_dp, 2.0_dp, 3.0_dp, 4.0_dp], [2, 2])
        call batch_norms(m, nrms)
        call assert_close_dp(nrms(1), 5.0_dp, 1.0e-12_dp)
    end block
end program test_props
