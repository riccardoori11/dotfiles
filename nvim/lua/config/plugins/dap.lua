-- C/C++ debugging through gdb's built-in debug adapter (needs gdb 14+).
--
--   :CppBuild     compile the current file with debug symbols
--   :CppSanitize  compile and run it with AddressSanitizer + UBSan
--   <F9>          toggle breakpoint
--   <F5>          start / continue
--   <F10> <F11> <F12>  step over / into / out

-- Last program debugged, offered as the default next time.
local last_program

local function pick_program()
  local default = last_program or vim.fn.expand("%:p:r")
  if vim.fn.executable(default) == 0 then default = vim.fn.getcwd() .. "/" end
  local path = vim.fn.input("Program to debug: ", default, "file")
  if path == "" or vim.fn.executable(path) == 0 then
    if path ~= "" then vim.notify("Not an executable: " .. path, vim.log.levels.ERROR) end
    return require("dap").ABORT
  end
  last_program = vim.fn.fnamemodify(path, ":p")
  return last_program
end

-- Compile the current file; errors go to the quickfix list.
local function compile(flags, suffix, on_success)
  if vim.bo.filetype ~= "cpp" and vim.bo.filetype ~= "c" then
    vim.notify("Not a C/C++ file", vim.log.levels.WARN)
    return
  end
  vim.cmd.update()
  local source = vim.fn.expand("%:p")
  local output = vim.fn.expand("%:p:r") .. suffix
  local cmd = vim.bo.filetype == "c" and { "gcc" } or { "g++", "-std=c++20" }
  vim.list_extend(cmd, { "-g3", "-O0", "-Wall", "-Wextra" })
  vim.list_extend(cmd, flags)
  vim.list_extend(cmd, { source, "-o", output })

  vim.system(cmd, { text = true }, vim.schedule_wrap(function(result)
    local lines = vim.split(result.stderr or "", "\n", { trimempty = true })
    vim.fn.setqflist({}, " ", { title = table.concat(cmd, " "), lines = lines })
    if result.code ~= 0 then
      vim.cmd.copen()
      vim.notify("Build failed", vim.log.levels.ERROR)
      return
    end
    vim.notify("Built " .. output .. (#lines > 0 and " (warnings in quickfix)" or ""))
    if on_success then on_success(output) end
  end))
end

return {
  "mfussenegger/nvim-dap",
  dependencies = {
    { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" } },
    { "theHamsta/nvim-dap-virtual-text", opts = {} },
  },
  cmd = { "DapContinue", "DapToggleBreakpoint" },
  keys = {
    { "<F5>", function() require("dap").continue() end, desc = "Debug: start / continue" },
    { "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Debug: toggle breakpoint" },
    { "<F10>", function() require("dap").step_over() end, desc = "Debug: step over" },
    { "<F11>", function() require("dap").step_into() end, desc = "Debug: step into" },
    { "<F12>", function() require("dap").step_out() end, desc = "Debug: step out" },
    {
      "<leader>dB",
      function()
        local condition = vim.fn.input("Break when: ")
        if condition ~= "" then require("dap").set_breakpoint(condition) end
      end,
      desc = "Debug: conditional breakpoint",
    },
    { "<leader>dl", function() require("dap").run_last() end, desc = "Debug: run last" },
    { "<leader>dq", function() require("dap").terminate() end, desc = "Debug: stop" },
    { "<leader>du", function() require("dapui").toggle() end, desc = "Debug: toggle UI" },
    { "<leader>de", function() require("dapui").eval() end, mode = { "n", "v" }, desc = "Debug: evaluate" },
    { "<leader>dc", "<cmd>CppBuild<CR>", desc = "Debug: compile current file" },
    { "<leader>ds", "<cmd>CppSanitize<CR>", desc = "Debug: run with sanitizers" },
  },
  init = function()
    vim.api.nvim_create_user_command("CppBuild", function() compile({}, "") end, {
      desc = "Compile the current C/C++ file with debug symbols",
    })
    vim.api.nvim_create_user_command("CppSanitize", function()
      compile({ "-fsanitize=address,undefined", "-fno-omit-frame-pointer" }, ".san", function(output)
        vim.cmd("botright 15new")
        vim.fn.jobstart({ output }, { term = true })
      end)
    end, { desc = "Compile and run the current C/C++ file with ASan and UBSan" })
  end,
  config = function()
    local dap, dapui = require("dap"), require("dapui")

    dap.adapters.gdb = {
      type = "executable",
      command = "gdb",
      args = { "--quiet", "--interpreter=dap", "--eval-command", "set print pretty on" },
    }

    dap.configurations.cpp = {
      {
        name = "Launch",
        type = "gdb",
        request = "launch",
        program = pick_program,
        cwd = "${workspaceFolder}",
      },
      {
        name = "Launch with arguments",
        type = "gdb",
        request = "launch",
        program = pick_program,
        args = function() return require("dap.utils").splitstr(vim.fn.input("Arguments: ")) end,
        cwd = "${workspaceFolder}",
      },
      {
        name = "Attach to process",
        type = "gdb",
        request = "attach",
        pid = function() return require("dap.utils").pick_process() end,
      },
    }
    dap.configurations.c = dap.configurations.cpp

    vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
    vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
    vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })

    dapui.setup()
    dap.listeners.after.event_initialized["dapui"] = function() dapui.open() end
    dap.listeners.before.event_terminated["dapui"] = function() dapui.close() end
    dap.listeners.before.event_exited["dapui"] = function() dapui.close() end
  end,
}
