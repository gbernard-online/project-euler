#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

include(joinpath(@__DIR__, "..", "src", "types.jl"))

numbers = Int[]
if haskey(ENV, "PROJECT_NUMBER")
  push!(numbers, parse(Int, ENV["PROJECT_NUMBER"]))
else
  for number in readdir(joinpath(@__DIR__, "..", "src"), sort = false)
    isdir(joinpath(@__DIR__, "..", "src", number)) || continue
    push!(numbers, parse(Int, number))
  end
end
@debug "numbers::$(typeof(numbers))=$numbers"

for number in sort(numbers)
  println("-")
  println("https://projecteuler.net/problem=$number")
  #
  include(joinpath(@__DIR__, "..", "src", "$number", "problem.jl"))
end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
