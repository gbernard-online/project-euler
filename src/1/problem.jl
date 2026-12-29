#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

module Problem
export solution

using Main: LargeSigned

function solution(value::LargeSigned = 1_000)
  @debug "value::$(typeof(value))=$value"
  value > 0 || throw(ArgumentError("value should be strictly positive"))
  #
  result = zero(value)
  #
  if value > 1
    for index in Base.OneTo(value - 1)
      if rem(index, 3) == 0 || rem(index, 5) == 0
        result += index
      end
    end
  end
  #
  typeof(value), value, result
end

end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
