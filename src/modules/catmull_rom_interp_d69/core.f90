module m_crm69_core
    use, intrinsic :: iso_fortran_env, only: dp => real64
    use m_crm69_types
    use m_crm69_err
    use m_crm69_ifc
    implicit none
contains
pure function catmull_segment(p0, p1, p2, p3, t) result(res)
        real(dp), intent(in) :: p0, p1, p2, p3, t
        type(catmull_res_t) :: res
        real(dp) :: t2, t3
        t2 = t * t
        t3 = t2 * t
        res%value = 0.5_dp * (2.0_dp * p1 + (-p0 + p2) * t &
                   + (2.0_dp * p0 - 5.0_dp * p1 + 4.0_dp * p2 - p3) * t2 &
                   + (-p0 + 3.0_dp * p1 - 3.0_dp * p2 + p3) * t3)
        res%t = t
    end function catmull_segment

    pure function catmull_demo() result(s)
        real(dp) :: s
        type(catmull_res_t) :: r
        r = catmull_segment(0.0_dp, 1.0_dp, 4.0_dp, 9.0_dp, 0.5_dp)
        s = r%value + r%t
    end function catmull_demo
end module m_crm69_core
