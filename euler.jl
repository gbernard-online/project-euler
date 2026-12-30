#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#

using TOML

#----------------------------------------------------------------------------------------------------------------------#

include(joinpath(@__DIR__, "src", "types.jl"))

function (@main)(::Vector{String})
  project = TOML.parsefile(joinpath(@__DIR__, "Project.toml"))
  println("$(project["name"])@$(project["version"])")
  #
  numbers = Int[]
  if haskey(ENV, "PROBLEM_NUMBER")
    push!(numbers, parse(Int, ENV["PROBLEM_NUMBER"]))
  else
    for number in readdir(joinpath(@__DIR__, "src"), sort = false)
      isdir(joinpath(@__DIR__, "src", number)) || continue
      push!(numbers, parse(Int, number))
    end
  end
  @debug "numbers::$(typeof(numbers))=$numbers"
  #
  for number in sort(numbers)
    println("-")
    println("https://projecteuler.net/problem=$number")
    #
    println(@invokelatest include(joinpath(@__DIR__, "src", "$number", "problem.jl")).solution())
  end
end

#--------------------------------------------- ghislain.bernard@gmail.com ---------------------------------------------#
