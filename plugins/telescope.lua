return {
  "nvim-telescope/telescope.nvim",
  branch = "master",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup({
      defaults = {
        -- Evita que `hidden = true` meta el contenido de .git en los resultados.
        file_ignore_patterns = { "^%.git/" },
        -- Muestra primero el nombre del archivo (útil con muchos index.ts).
        -- Verifica con :help telescope.defaults.path_display
        path_display = { "filename_first" },
        vimgrep_arguments = {
          'rg',
          '--color=never',
          '--no-heading',
          '--with-filename',
          '--line-number',
          '--column',
          '--smart-case',
          '-u' -- thats the new thing
        },
      },
      pickers = {
        find_files = {
          hidden = true,
          no_ignore = false,
          find_command = {
            'fd',
            '--type',
            'file',
            '-uu'
          },
        },
        colorscheme = {
          enable_preview = true,
          previewer = false,
          layout_config = {
            height = 0.4,
            width = 0.5,
          },
          attach_mappings = function(_, map)
            local actions = require('telescope.actions')
            local action_state = require('telescope.actions.state')

            map('i', '<CR>', function(prompt_bufnr)
              local localStorage = require('localStorage')
              local selection = action_state.get_selected_entry()
              local theme = selection.value
              actions.close(prompt_bufnr)
              localStorage.api.setItem("colorscheme", theme)
              vim.cmd.colorscheme(theme)
              vim.notify("Colorscheme: " .. theme)
            end)
            return true
          end
        }
      }
    })
  end
} 
