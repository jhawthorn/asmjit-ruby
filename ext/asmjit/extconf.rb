# frozen_string_literal: true

require "mkmf"

Dir.chdir __dir__ do
  asmjit_srcs = Dir["asmjit/asmjit/**/*.cpp"].reject { |f| f.end_with?("_test.cpp") }

  $srcs = [
    Dir["*.cc"],
    asmjit_srcs
  ].flatten.map { |f| File.basename f }

  $VPATH.concat asmjit_srcs.map { |f| "$(srcdir)/#{File.dirname(f)}" }.uniq
end

$CXXFLAGS += " -std=c++20 "
append_cppflags("-I$(srcdir)/asmjit")
append_cppflags("-DASMJIT_EMBED")

create_makefile("asmjit/asmjit")
