module m_br65_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_br65_types
    use m_br65_err
    use m_br65_ifc
    implicit none
contains
pure function bareiss_det(A) result(res)
        integer, intent(in) :: A(:, :)
        type(bareiss_res_t) :: res
        integer, allocatable :: M(:, :)
        integer :: n, k, i, j, p, t, prev, sign
        n = size(A, 1)
        res%det = 0
        res%swaps = 0
        if (n <= 0) then
            res%det = 1
            return
        end if
        if (size(A, 2) /= n) then
            res%det = 0
            return
        end if
        allocate(M(n, n))
        M = A
        prev = 1
        sign = 1
        do k = 1, n - 1
            if (M(k, k) == 0) then
                p = 0
                do i = k + 1, n
                    if (M(i, k) /= 0) then
                        p = i
                        exit
                    end if
                end do
                if (p == 0) then
                    res%det = 0
                    return
                end if
                do j = 1, n
                    t = M(k, j)
                    M(k, j) = M(p, j)
                    M(p, j) = t
                end do
                sign = -sign
                res%swaps = res%swaps + 1
            end if
            do i = k + 1, n
                do j = k + 1, n
                    M(i, j) = (M(i, j) * M(k, k) - M(i, k) * M(k, j)) / prev
                end do
            end do
            prev = M(k, k)
            do i = k + 1, n
                M(i, k) = 0
            end do
        end do
        res%det = sign * M(n, n)
    end function bareiss_det

    pure function bareiss_demo() result(d)
        integer :: d
        integer :: A(4, 4)
        type(bareiss_res_t) :: r
        A = reshape([2, 1, 0, 3, 1, -1, 2, 0, 0, 4, 1, 1, 3, 0, 2, 5], [4, 4])
        r = bareiss_det(A)
        d = r%det
    end function bareiss_demo
end module m_br65_core
