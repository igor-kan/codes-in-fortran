module m_vd66_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_vd66_types
    use m_vd66_err
    use m_vd66_ifc
    implicit none
contains
pure function vander_solve(nodes, rhs) result(res)
        real(dp), intent(in) :: nodes(:), rhs(:)
        type(vander_res_t) :: res
        real(dp), allocatable :: dd(:), c(:), q(:)
        real(dp) :: val
        integer :: n, i, j
        n = size(nodes)
        allocate(dd(n), c(n), q(n))
        dd = rhs(1:n)
        do j = 2, n
            do i = n, j, -1
                dd(i) = (dd(i) - dd(i - 1)) / (nodes(i) - nodes(i - j + 1))
            end do
        end do
        c = 0.0_dp
        q = 0.0_dp
        c(1) = dd(1)
        q(1) = 1.0_dp
        do i = 2, n
            do j = i, 2, -1
                q(j) = q(j - 1) - nodes(i - 1) * q(j)
            end do
            q(1) = -nodes(i - 1) * q(1)
            do j = 1, i
                c(j) = c(j) + dd(i) * q(j)
            end do
        end do
        allocate(res%c(n))
        res%c = c
        res%n = n
        res%resid = 0.0_dp
        do i = 1, n
            val = res%c(n)
            do j = n - 1, 1, -1
                val = val * nodes(i) + res%c(j)
            end do
            res%resid = max(res%resid, abs(val - rhs(i)))
        end do
    end function vander_solve

    pure function vander_demo() result(s)
        real(dp) :: s
        type(vander_res_t) :: r
        r = vander_solve([0.0_dp, 1.0_dp, 2.0_dp], [1.0_dp, 4.0_dp, 11.0_dp])
        s = r%c(1) + r%c(2) + r%c(3) + r%resid
    end function vander_demo
end module m_vd66_core
