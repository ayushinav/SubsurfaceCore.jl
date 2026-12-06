"""
    normal_dist(resp::AbstractVector, err_resp::AbstractVector)
    normal_dist(resp::AbstractVector, cov_resp::AbstractMatrix)

returns a multivariate normal distribution centered around `resp`. If the second argument is a vector,
it contains the standard deviations of the data. If it is a matrix, it is the covariance matrix.
"""
function normal_dist(resp::AbstractVector, err_resp::AbstractVector)
    MultivariateNormal(resp, Diagonal(err_resp .^ 2))
end

function normal_dist(resp::AbstractVector, cov_resp::AbstractMatrix)
    MultivariateNormal(resp, cov_resp)
end

"""
    uniform_dist(resp::AbstractVector, err_resp::AbstractVector)

returns a uniform distribution ∈ [`resp`-`err_resp`/2, `resp`+`err_resp`/2]
"""
function uniform_dist(resp::AbstractVector, err_resp::AbstractVector)
    product_distribution([Uniform(resp[k] - err_resp[k] / 2, resp[k] + err_resp[k] / 2)
                          for k in eachindex(resp)])
end
