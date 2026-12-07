# COV_EXCL_START
# fallbacks for `plot_model`, called as get_scales(model_type) and get_labels(model_type)
get_scales(::Type{T}) where {T <: AbstractGeophyModel} = identity, identity
get_labels(::Type{T}) where {T <: AbstractGeophyModel} = "", "z (m)"

# fallbacks for `plot_response`, called for every field `k` as get_scales(response_type, Val(k))
get_scales(::Type{T}, ::Val) where {T <: AbstractGeophyResponse} = identity, identity
get_labels(::Type{T}, ::Val{k}) where {T <: AbstractGeophyResponse, k} = "", string(k)
# COV_EXCL_STOP
