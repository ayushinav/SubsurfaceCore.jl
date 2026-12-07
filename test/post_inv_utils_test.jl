@testitem "get_model_list" tags=[:utils] begin
    using Test, Distributions, MCMCChains

    include("test_model.jl")

    # 3 samples of a 2-element x1 drawn in the log10 domain, x2 fixed
    vals = [0.0 1.0; 2.0 -1.0; 0.5 0.3]
    chains = Chains(reshape(vals, 3, 2, 1), [Symbol("m[:x1][1]"), Symbol("m[:x1][2]")])
    modelD = testModelDistribution(product_distribution([Normal(), Normal()]), [4.0])

    m_list = get_model_list(chains, modelD; trans_utils=(x1=pow_tf, x2=log_tf))

    @test length(m_list) == 3
    @test all(m -> m isa testModel, m_list)
    # sampled fields are moved to the model domain
    @test m_list[2].x1 ≈ exp10.([2.0, -1.0])
    
    # fixed fields are neither transformed nor shared with the prior or between samples
    @test all(m -> m.x2 == [4.0], m_list)
    @test modelD.x2 == [4.0]
    @test m_list[1].x2 !== modelD.x2
    @test m_list[1].x2 !== m_list[2].x2
end
