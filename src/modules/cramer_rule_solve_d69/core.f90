module m_crs69_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crs69_types
    use m_crs69_err
    use m_crs69_ifc
    implicit none
contains
pure function det3(m) result(d)
        real(dp), intent(in) :: m(3, 3)
        real(dp) :: d
        d = m(1, 1) * (m(2, 2) * m(3, 3) - m(2, 3) * m(3, 2)) &
          - m(1, 2) * (m(2, 1) * m(3, 3) - m(2, 3) * m(3, 1)) &
          + m(1, 3) * (m(2, 1) * m(3, 2) - m(2, 2) * m(3, 1))
    end function det3

    pure function cramer_solve(a, b) result(res)
        real(dp), intent(in) :: a(3, 3), b(3)
        type(cramer_res_t) :: res
        real(dp) :: m(3, 3), d
        integer :: j
        res%x = 0.0_dp
        res%det = 0.0_dp
        res%ok = .false.
        d = det3(a)
        res%det = d
        if (abs(d) < 1.0e-14_dp) return
        do j = 1, 3
            m = a
            m(:, j) = b
            res%x(j) = det3(m) / d
        end do
        res%ok = .true.
    end function cramer_solve

    pure function cramer_demo() result(s)
        real(dp) :: s
        real(dp) :: a(3, 3), b(3)
        type(cramer_res_t) :: r
        a = reshape([2.0_dp, 0.0_dp, 0.0_dp, 0.0_dp, 3.0_dp, 0.0_dp, &
                     0.0_dp, 0.0_dp, 4.0_dp], [3, 3])
        b = [2.0_dp, 6.0_dp, 12.0_dp]
        r = cramer_solve(a, b)
        s = r%x(1) + r%x(2) + r%x(3) + r%det
    end function cramer_demo
end module m_crs69_core
