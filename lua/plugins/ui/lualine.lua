return {
  'nvim-lualine/lualine.nvim',
  -- no need for nvim-web-devicons here, mini.icons mocks it globally
  -- dependencies = { "nvim-tree/nvim-web-devicons" },
  event = 'VeryLazy',
  config = function()
    local function indent_info()
      local sw = vim.bo.shiftwidth
      local ts = vim.bo.tabstop
      if vim.bo.expandtab then
        return string.format('Spaces: %d', sw > 0 and sw or ts)
      else
        return string.format('Tabs: %d', ts)
      end
    end
    require('lualine').setup {
      options = {
        icons_enabled = true,
        theme = 'auto',
        component_separators = { left = '', right = '' },
        section_separators   = { left = '', right = '' },
        disabled_filetypes = {
          statusline = { 'alpha', 'dashboard', 'starter' },
        },
      },
      sections = {
        lualine_a = {
          {
            'mode',
            fmt = function(str)
              -- Try via devicons shim (mini.icons can mock this)
              local ok, devicons = pcall(require, 'nvim-web-devicons')
              if ok and devicons then
                local icon, _ = devicons.get_icon('init.vim', 'vim', { default = true })
                if icon and icon ~= '' then
                  return icon .. ' ' .. str
                end
              end

              -- Hard fallback: Vim logo from Nerd Font
              return ' ' .. str
            end,
          },
        },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = {
          {
            'filename',
            path = 1, -- 0 = just name, 1 = relative, 2 = absolute, 3 = smart
            symbols = {
              modified = '●',
              readonly = '',
              unnamed  = '[No Name]',
              newfile  = '[New]',
            },
          },
        },
        lualine_x = { 'encoding', 'fileformat', 'filetype' },
        lualine_y = {
          { indent_info },
          {
            function()
              local bufnr = vim.api.nvim_get_current_buf()
              local lsps = vim.lsp.get_clients { bufnr = bufnr } or {}

              -- mini.icons shim exposes the same API as nvim-web-devicons
              local ok, devicons = pcall(require, 'nvim-web-devicons')
              local icon = ''
              if ok then
                local ft = vim.bo[bufnr].filetype
                if ft ~= '' then
                  icon = devicons.get_icon_by_filetype(ft, { default = true })
                    or ''
                end
              end

              if #lsps > 0 then
                local names = {}
                for _, client in ipairs(lsps) do
                  table.insert(names, client.name)
                end
                return string.format('%s %s', table.concat(names, ', '), icon)
              end

              return icon
            end,
            on_click = function()
              vim.cmd 'LspInfo'
            end,
          },
        },

        lualine_z = { 'progress', 'location' },
      },

      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { 'filename' },
        lualine_x = { 'location' },
        lualine_y = {},
        lualine_z = {},
      },

      tabline = {
        lualine_a = { { 'buffers' } },
        lualine_z = { { 'tabs' } },
      },
    }
  end,
}
