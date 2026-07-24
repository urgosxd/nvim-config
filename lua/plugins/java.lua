return {
  -- Override jdtls settings
  {
    "mfussenegger/nvim-jdtls",
    opts = {
      settings = {
        java = {
          eclipse = { downloadSources = true },
          configuration = {
            updateBuildConfiguration = "interactive",
            runtimes = {
              { name = "JavaSE-21", path = "/usr/local/sdkman/candidates/java/current", default = true },
            },
          },
          maven = { downloadSources = true, updateSnapshots = true },
          completion = {
            favoriteStaticMembers = {
              "org.hamcrest.MatcherAssert.assertThat",
              "org.hamcrest.Matchers.*",
              "org.junit.jupiter.api.Assertions.*",
              "java.util.Objects.requireNonNull",
              "java.util.Objects.requireNonNullElse",
            },
          },
          sources = {
            organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 },
          },
          format = { enabled = true },
          signatureHelp = { enabled = true },
        },
      },
    },
  },

  -- Use google-java-format via conform
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        java = { "google_java_format" },
      },
    },
  },

  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "google-java-format",
      },
    },
  },
}
