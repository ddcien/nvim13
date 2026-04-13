-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
--

if vim.g.vscode then return end

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>')


-- local fuzzy_picker = require('telescope.builtin')
local fuzzy_picker = Snacks.picker


--|key | telescope                      | snacks                 | builtin(vim.lsp.buf)
--| -- |-------------------------------| -----------------------| -----
--| gr | lsp_references                 | lsp_references         | references
--|    | lsp_incoming_calls             | lsp_incoming_calls     | incoming_calls
--|    | lsp_outgoing_calls             | lsp_outgoing_calls     | outgoing_calls
--| gO | lsp_document_symbols           | lsp_symbols            | document_symbol
--|    | lsp_workspace_symbols          | lsp_workspace_symbols  | workspace_symbol
--| gi | lsp_implementations            | lsp_implementations    | implementation
--| gd | lsp_definitions                | lsp_definitions        | definition
--| gt | lsp_type_definitions           | lsp_type_definitions   | type_definition
--|    | lsp_dynamic_workspace_symbols  |
--|    | diagnostics                    |
--|    |                                | lsp_declarations        | declaration
--


do
    -- GLOBAL DEFAULTS         *gra* *gri* *grn* *grr* *grt* *i_CTRL-S* *v_an* *v_in*
    --
    -- These GLOBAL keymaps are created unconditionally when Nvim starts:
    -- - CTRL-S (Insert mode) is mapped to |vim.lsp.buf.signature_help()|
    -- - "an" and "in" (Visual and Operator-pending mode) are mapped to outer and inner incremental
    --   selections, respectively, using |vim.lsp.buf.selection_range()|

    vim.keymap.del('n', 'grn')          -- vim.lsp.buf.rename()
    vim.keymap.del({ 'n', 'x' }, 'gra') -- vim.lsp.buf.code_action()
    vim.keymap.del('n', 'grr')          -- vim.lsp.buf.references()
    vim.keymap.del('n', 'gri')          -- vim.lsp.buf.implementation()
    vim.keymap.del('n', 'grt')          -- vim.lsp.buf.type_definition()
    vim.keymap.del('n', 'gO')           -- vim.lsp.buf.document_symbol()

    -- vim.keymap.del('x', 'an')
    -- vim.keymap.del('x', 'in')              -- vim.lsp.buf.selection_range()
    -- vim.keymap.del({ 'i', 's' }, '<C-S>')  -- vim.lsp.buf.signature_help()

    vim.keymap.set('n', 'gd', function() fuzzy_picker.lsp_definitions({ include_current = true }) end,
        { desc = 'lsp_definition()' })
    vim.keymap.set('n', 'gr', function() fuzzy_picker.lsp_references({ include_current = true }) end,
        { desc = 'lsp_references()' })
    vim.keymap.set('n', 'gi', function() fuzzy_picker.lsp_implementations({ include_current = true }) end,
        { desc = 'lsp_implementation()' })
    vim.keymap.set('n', 'gt', function() fuzzy_picker.lsp_type_definitions({ include_current = true }) end,
        { desc = 'vim.lsp_type_definition()' })
    vim.keymap.set('n', 'gO', function() fuzzy_picker.lsp_symbols() end,
        { desc = 'vim.lsp.buf.document_symbol()' })


    vim.keymap.set('n', 'K', function() vim.lsp.buf.hover({ border = 'single' }) end, { desc = 'vim.lsp.buf.hover()' })
    vim.keymap.set('n', '<F2>', function() vim.lsp.buf.rename() end, { desc = 'vim.lsp.buf.rename()' })

    vim.keymap.set({ 'n', 'x' }, 'gf',
        function() vim.lsp.buf.code_action({ apply = true, context = { only = { 'quickfix', } } }) end,
        { desc = 'vim.lsp.buf.code_action()' })
    vim.keymap.set({ 'n', 'x' }, 'ga', function() vim.lsp.buf.code_action() end, { desc = 'vim.lsp.buf.code_action()' })
    vim.keymap.set({ 'n', 'x' }, '<F4>', function() vim.lsp.buf.code_action() end, { desc = 'vim.lsp.buf.code_action()' })
end

do
    vim.keymap.del('n', ']d')
    vim.keymap.del('n', '[d')
    vim.keymap.del('n', ']D')
    vim.keymap.del('n', '[D')
    vim.keymap.del('n', '<C-W>d')
    vim.keymap.del('n', '<C-W><C-D>')


    vim.keymap.set('n', '<C-J>', function()
            vim.diagnostic.jump({
                count = vim.v.count1,
                on_jump = function(diag, bufnr)
                    vim.diagnostic.open_float({
                        bufnr = bufnr,
                        scope = 'cursor',
                        source = true,
                        focus = false,
                    })
                end,
                -- float = true
            })
        end,
        { desc = 'Jump to the next diagnostic in the current buffer' })

    vim.keymap.set('n', '<C-K>', function()
            vim.diagnostic.jump({
                count = -vim.v.count1,
                on_jump = function(diag, bufnr)
                    vim.diagnostic.open_float({
                        bufnr = bufnr,
                        scope = 'cursor',
                        source = true,
                        focus = false,
                    })
                end,
            })
        end,
        { desc = 'Jump to the previous diagnostic in the current buffer' })

    vim.diagnostic.config({
        underline = true,
        update_in_insert = false,
        virtual_text = false,
        severity_sort = true,
        signs = true,
        float = {
            focusable = false,
            style = 'minimal',
            border = 'rounded',
            source = 'if_many',
            scope = 'cursor',
            close_events = {
                'BufLeave',
                'CursorMoved',
                'InsertEnter',
                'FocusLost',
                'TextChanged'
            }
        }
    })
end

do
    vim.keymap.set('n', '<C-P>',
        function()
            -- fuzzy_picker.find_files()
            fuzzy_picker.files()
        end,
        { desc = 'Find Files' }
    )
end

vim.api.nvim_create_user_command(
    'RgT',
    function(args)
        if string.len(args.args) == 0 then
            require('telescope.builtin').grep_string()
        else
            require('telescope.builtin').grep_string({ search = args.args, args = {} })
        end
    end,

    { nargs = '?' }
)


vim.api.nvim_create_user_command(
    'Rg',
    function(args)
        if string.len(args.args) == 0 then
            -- fuzzy_picker.grep_string()
            fuzzy_picker.grep_word()
        else
            -- fuzzy_picker.grep_string({ search = args.args, args = {} })
            fuzzy_picker.grep_word({ search = args.args, args = {} })
        end
    end,

    { nargs = '?' }
)
