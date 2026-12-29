#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module Problem
export solution

using Main: LargeSigned

function solution(value::LargeSigned = 4_000_000)
  @debug "value::$(typeof(value))=$value"
  value > 0 || throw(ArgumentError("value should be strictly positive"))
  #
  result = zero(value)
  #
  values = getindex(typeof(value), 0, 1, 1)
  while value > values[3]
    if iseven(values[3])
      result += values[3]
    end
    values[1] = values[2]
    values[2] = values[3]
    values[3] = values[1] + values[2]
  end
  #
  typeof(result), value, result
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
