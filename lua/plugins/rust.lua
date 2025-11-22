return {
  -- Ensure the Rust toolchain bits are installed via Mason
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "rust-analyzer", "codelldb", "taplo" })
    end,
  },
  {
    "jay-babu/mason-nvim-dap.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "codelldb" })
    end,
  },

  -- Better Rustfmt defaults (uses edition 2021)
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.rust = { "rustfmt" }
      opts.formatters = opts.formatters or {}
      opts.formatters.rustfmt = { prepend_args = { "--edition=2021" } }
    end,
  },

  -- Crates UI & completion improvements for Cargo.toml
  {
    "saecki/crates.nvim",
    ft = { "toml" },
    opts = {
      completion = { cmp = { enabled = true } },
      null_ls = { enabled = true, name = "crates.nvim" },
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
  },

  -- Neotest adapter for cargo test / nextest
  {
    "nvim-neotest/neotest",
    dependencies = { "rouge8/neotest-rust" },
    opts = function(_, opts)
      opts.adapters = opts.adapters or {}
      table.insert(opts.adapters, require("neotest-rust")({ args = { "--nocapture" } }))
    end,
  },

  -- Primary Rust tooling (rust-analyzer, inlay hints, codelldb adapter)
  {
    "mrcjkb/rustaceanvim",
    version = "^4",
    ft = { "rust" },
    dependencies = { "mason-org/mason.nvim" },
    init = function()
      local adapter = nil
      local ok, mason_registry = pcall(require, "mason-registry")
      if ok then
        local ok_pkg, codelldb = pcall(mason_registry.get_package, "codelldb")
        if ok_pkg and codelldb and codelldb.get_install_path then
          local install_path = codelldb:get_install_path()
          local codelldb_path = install_path .. "/extension/adapter/codelldb"
          local liblldb_path = install_path .. "/extension/lldb/lib/liblldb.dylib"
          local uv = vim.uv or vim.loop
          local sysname = uv.os_uname().sysname
          if sysname == "Linux" then
            liblldb_path = install_path .. "/extension/lldb/lib/liblldb.so"
          elseif sysname:match("Windows") then
            liblldb_path = install_path .. "/extension/lldb/bin/liblldb.dll"
          end
          local ok_config, rust_config = pcall(require, "rustaceanvim.config")
          if ok_config then
            adapter = rust_config.get_codelldb_adapter(codelldb_path, liblldb_path)
          end
        end
      end

      local function rust_on_attach(client, bufnr)
        local ok_keymaps, lsp_keymaps = pcall(require, "lazyvim.plugins.lsp.keymaps")
        if ok_keymaps and lsp_keymaps.on_attach then
          lsp_keymaps.on_attach(client, bufnr)
        end
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        local function run_cargo(cmd)
          local title = table.concat(cmd, " ")
          return function()
            local lines = {}
            vim.notify("Running " .. title, vim.log.levels.INFO, { title = "Cargo" })
            vim.fn.jobstart(cmd, {
              stdout_buffered = true,
              stderr_buffered = true,
              on_stdout = function(_, data)
                if not data then
                  return
                end
                for _, line in ipairs(data) do
                  if line ~= "" then
                    table.insert(lines, line)
                  end
                end
              end,
              on_stderr = function(_, data)
                if not data then
                  return
                end
                for _, line in ipairs(data) do
                  if line ~= "" then
                    table.insert(lines, line)
                  end
                end
              end,
              on_exit = function(_, code)
                if #lines > 0 then
                  vim.fn.setqflist({}, " ", { title = title, lines = lines })
                  vim.cmd("copen")
                end
                local level = code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR
                vim.notify(
                  title .. (code == 0 and " succeeded" or " failed (" .. code .. ")"),
                  level,
                  { title = "Cargo" }
                )
              end,
            })
          end
        end
        map("<leader>rr", "<cmd>RustLsp runnables<CR>", "Rust runnables")
        map("<leader>rd", "<cmd>RustLsp debuggables<CR>", "Rust debuggables")
        map("<leader>rt", "<cmd>RustLsp testables<CR>", "Rust tests")
        map("<leader>rm", "<cmd>RustLsp expandMacro<CR>", "Expand macro")
        map("<leader>rD", "<cmd>RustLsp renderDiagnostic<CR>", "Explain diagnostic")
        map("<leader>ro", "<cmd>RustLsp openDocs<CR>", "Open Rust docs")
        map("<leader>rc", "<cmd>RustLsp openCargo<CR>", "Open Cargo.toml")
        map("<leader>rb", run_cargo({ "cargo", "build" }), "Cargo build")
        map("<leader>rR", run_cargo({ "cargo", "run" }), "Cargo run")
        map("<leader>rB", run_cargo({ "cargo", "build", "--release" }), "Cargo build --release")
      end

      local rust_settings = {
        cargo = { allFeatures = true, buildScripts = { enable = true } },
        checkOnSave = { command = "clippy" },
        completion = { autoself = { enable = true } },
        procMacro = { enable = true },
        inlayHints = {
          lifetimeElisionHints = { enable = "skip_trivial" },
          closingBraceHints = { enable = true },
        },
      }

      local rustacean = {
        tools = {
          hover_actions = { auto_focus = true, replace_builtin_hover = true },
          inlay_hints = { auto = true, only_current_line = false },
        },
        server = {
          on_attach = rust_on_attach,
          default_settings = { ["rust-analyzer"] = rust_settings },
        },
      }

      if adapter then
        rustacean.dap = { adapter = adapter }
      end

      vim.g.rustaceanvim = rustacean
    end,
  },
}
