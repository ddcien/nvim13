return {
    {
        "theHamsta/nvim-dap-virtual-text",
        opts = {}
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio"
        },
        config = function()
            local dap, dapui = require("dap"), require("dapui")
            dap.listeners.after.event_initialized.dapui_config = function()
                vim.o.mouse = 'n'
                dapui.open({})
            end
            dap.listeners.before.event_terminated.dapui_config = function()
                vim.o.mouse = ''
                dapui.close()
            end
            dap.listeners.before.event_exited.dapui_config = function()
                vim.o.mouse = ''
                dapui.close()
            end
            dapui.setup()
        end
    },
    {

        "mfussenegger/nvim-dap",
        event = "VeryLazy",

        config = function()
            local dap = require('dap')
            dap.adapters.gdb = {
                type = "executable",
                command = "gdb",
                args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
            }
            dap.adapters.cppdbg = {
                type = 'executable',
                id = 'cppdbg',
                command =
                '/home/cien/.vscode/extensions/ms-vscode.cpptools-1.28.3-linux-x64/debugAdapters/bin/OpenDebugAD7'
            }
            dap.adapters.gdb_multiarch = {
                type = "executable",
                id = "gdb-multiarch",
                command = "gdb-multiarch",
                args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
            }
            dap.adapters.lldb = {
                type = 'executable',
                command = 'lldb-dap', -- adjust as needed, must be absolute path??
                name = 'lldb'
            }

            dap.configurations.cpp = {
                {
                    name = "Launch file",
                    type = "cppdbg",
                    request = "launch",
                    program = function()
                        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
                    end,
                    cwd = '${workspaceFolder}',
                    stopAtEntry = true,
                },
                {
                    name = 'Attach to gdbserver :1234',
                    type = 'gdb_multiarch',
                    request = 'attach',
                    target = '192.168.68.105:1234',
                    program = function()
                        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
                    end,
                    cwd = '${workspaceFolder}'
                },
            }
            dap.configurations.c = dap.configurations.cpp
            dap.configurations.rust = dap.configurations.cpp

            -- vim.keymap.set('n', '<F5>', function() dap.launch() end)


            vim.keymap.set('n', '<F5>', function() dap.continue() end)
            vim.keymap.set('n', '<F6>', function() dap.continue() end)
            vim.keymap.set('n', '<F7>', function() dap.pause() end)
            vim.keymap.set('n', '<F8>', function() dap.step_over() end)
            vim.keymap.set('n', '<F9>', function() dap.step_into() end)

            -- vim.keymap.set('n', '<F10>', function() dap.step_() end)
            vim.keymap.set('n', '<F11>', function() dap.terminate() end)

            vim.keymap.set('n', '<F10>', function() dap.step_over() end)

            vim.keymap.set('n', '<F11>', function() dap.step_into() end)
            vim.keymap.set('n', '<F12>', function() dap.step_out() end)

            vim.keymap.set('n', '<Leader>b', function() dap.toggle_breakpoint() end)
            vim.keymap.set('n', '<Leader>B', function() dap.set_breakpoint() end)
            vim.keymap.set('n', '<Leader>lp',
                function() dap.set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end)
            vim.keymap.set('n', '<Leader>dl', function() dap.run_last() end)
        end
    }
}
