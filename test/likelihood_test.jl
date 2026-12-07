@testitem "likelihood : normal" tags=[:utils] begin
    using Test, Distributions, LinearAlgebra

    resp = [6.0, 1.0]
    err = [0.1, 0.2]

    # vector contains std dev
    d = normal_dist(resp, err)
    @test d isa MvNormal
    @test length(d) == length(resp)
    @test mean(d) ≈ resp
    @test sqrt.(var(d)) ≈ err
    @test cov(d) ≈ Diagonal(err .^ 2)

    # a matrix is the covariance itself
    Σ = [1.0 0.5; 0.5 2.0]
    d = normal_dist(resp, Σ)
    @test d isa MvNormal
    @test mean(d) ≈ resp
    @test cov(d) ≈ Σ
end

@testitem "likelihood : uniform" tags=[:utils] begin
    using Test, Distributions

    resp = [6.0, 1.0]
    err = [0.1, 0.4]

    # uniform over [resp - err/2, resp + err/2]
    u = uniform_dist(resp, err)
    @test length(u) == length(resp)
    @test minimum(u) ≈ [5.95, 0.8]
    @test maximum(u) ≈ [6.05, 1.2]
    @test mean(u) ≈ resp
    @test var(u) ≈ err .^ 2 ./ 12

    # samples stay within the bounds
    s = rand(u, 1000)
    @test all(minimum(u) .<= s .<= maximum(u))
end
