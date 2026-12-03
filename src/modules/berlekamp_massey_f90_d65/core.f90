module m_bm65_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_bm65_types
    use m_bm65_err
    use m_bm65_ifc
    implicit none
contains
pure function berlekamp_massey(seq) result(res)
        integer, intent(in) :: seq(:)
        type(bm_res_t) :: res
        integer, allocatable :: c(:), b(:), t(:)
        integer :: n, nn, i, disc, m, lfsr
        n = size(seq)
        allocate(c(0:n), b(0:n), t(0:n))
        c = 0
        b = 0
        c(0) = 1
        b(0) = 1
        lfsr = 0
        m = 1
        do nn = 1, n
            disc = mod(seq(nn), 2)
            do i = 1, lfsr
                if (nn - i >= 1) disc = mod(disc + c(i) * seq(nn - i), 2)
            end do
            if (disc == 0) then
                m = m + 1
            else
                t = c
                do i = m, n
                    c(i) = mod(c(i) + b(i - m), 2)
                end do
                if (2 * lfsr <= nn - 1) then
                    lfsr = nn - lfsr
                    b = t
                    m = 1
                else
                    m = m + 1
                end if
            end if
        end do
        allocate(res%conn(0:lfsr))
        do i = 0, lfsr
            res%conn(i) = mod(c(i), 2)
        end do
        res%lfsr_len = lfsr
        res%n = n
    end function berlekamp_massey

    pure function bm_residual(seq, conn, deg) result(res)
        integer, intent(in) :: seq(:), conn(0:), deg
        integer :: res, nn, i, acc
        res = 0
        if (deg < 0) then
            res = 1
            return
        end if
        do nn = deg + 1, size(seq)
            acc = mod(seq(nn), 2)
            do i = 1, deg
                acc = mod(acc + conn(i) * seq(nn - i), 2)
            end do
            if (acc /= 0) then
                res = 1
                return
            end if
        end do
    end function bm_residual

    pure function bm_demo() result(v)
        real(dp) :: v
        integer :: s(20), i
        type(bm_res_t) :: r
        s(1) = 1
        s(2) = 0
        s(3) = 1
        do i = 4, 20
            s(i) = mod(s(i - 1) + s(i - 3), 2)
        end do
        r = berlekamp_massey(s)
        v = real(r%lfsr_len, dp)
    end function bm_demo
end module m_bm65_core
