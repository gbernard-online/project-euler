#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

include(joinpath(@__DIR__, "..", "src", "types.jl"))

numbers = Int[]
if haskey(ENV, "NUMBER")
  push!(numbers, parse(Int, ENV["NUMBER"]))
else
  for number in readdir(joinpath(@__DIR__), sort = false)
    isdir(joinpath(@__DIR__, number)) || continue
    push!(numbers, parse(Int, number))
  end
end
@debug "numbers::$(typeof(numbers))=$numbers"

for number in sort(numbers)
  println("-")
  println("https://projecteuler.net/problem=$number")
  #
  include(joinpath(@__DIR__, "..", "src", "$number", "problem.jl"))
  include(joinpath(@__DIR__, "$number", "test_problem.jl"))
end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
