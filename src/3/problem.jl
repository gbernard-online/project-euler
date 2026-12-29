#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module Problem
export solution

using Main: LargeSigned
using Primes

function solution(value::LargeSigned = 600_851_475_143)
  @debug "value::$(typeof(value))=$value"
  value > 0 || throw(ArgumentError("value should be strictly positive"))
  #
  if value > 1
    result = last(Primes.factor(Array, value))
  else
    result = one(value)
  end
  #
  typeof(result), value, result
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
