-- Experimental package: shuttle is not stable yet and its upstream tags are not
-- reliable (they have been deleted/re-created), so this package intentionally
-- pins no version or tag and always builds the upstream default branch.
package("shuttle", function()
  set_homepage("https://github.com/kpskp77/shuttle")
  set_description(
    "A typed publish-subscribe framework for EDA verification environments, built for C++17 and later standards."
  )
  set_license("MIT")

  add_configs(
    "backend",
    { description = "Backend selection", default = "svdpi", values = { "svdpi", "systemc" } }
  )

  add_urls("https://github.com/kpskp77/shuttle.git")

  on_load(function(package)
    local backend = package:config("backend")
    package:add("deps", "simlog", { configs = { shared = true, backend = backend } })
    package:add("deps", "weave", { configs = { shared = true, backend = backend } })
    if backend == "systemc" then
      package:add("deps", "systemc", { configs = { shared = true } })
    else
      package:add("deps", "svdpi")
    end
  end)

  on_install(function(package)
    local configs = { backend = package:config("backend") }
    import("package.tools.xmake").install(package, configs)
  end)
end)
