local apps = require('apps')
local hy3 = hl.plugin.hy3
local hyprcapture = hl.plugin.hyprcapture

local function move_focus(opts)
  if hy3 ~= nil then
    return hy3.move_focus(opts.direction)
  else
    return hl.dsp.focus(opts)
  end
end

local function move_window(opts)
  if hy3 ~= nil then
    return hy3.move_window(opts.direction)
  else
    return hl.dsp.window.move(opts)
  end
end

hl.bind('SUPER + SHIFT + n', hl.dsp.exec_cmd('swaync-client -t -sw'))

hl.bind('SUPER + RETURN', hl.dsp.exec_cmd(apps.terminal))
hl.bind('SUPER + b', hl.dsp.exec_cmd(apps.browser))

-- Utils
hl.bind('SUPER + p', hl.dsp.exec_cmd('hyprquickshot -n'))

--- Screenshots.
if hyprcapture then
  hl.bind('SUPER + p', hyprcapture.open_editor)
  hl.bind('PRINT', function()
    hyprcapture.quick('fullscreen')
  end)
  hl.bind('SUPER + SHIFT + p', function()
    hyprcapture.quick('fullscreen')
  end)
end

--- Quick Prompt.
hl.bind('SUPER + d', hl.dsp.exec_cmd('vicinae toggle'))

-- Windows
hl.bind('SUPER + h', move_focus({ direction = 'l' }))
hl.bind('SUPER + j', move_focus({ direction = 'd' }))
hl.bind('SUPER + k', move_focus({ direction = 'u' }))
hl.bind('SUPER + l', move_focus({ direction = 'r' }))

if hy3 ~= nil then
  hl.bind('SUPER + g', hy3.make_group('tab'))
end

local topbar_height = 30

local step_size = 100
local margins = {
  u = topbar_height + 20,
  d = 20,
  l = 20,
  r = 20,
}

local windows = {}

local function save_size(state, win)
  if state == nil then
    state = {}
  end

  state.width = win.size.x
  state.height = win.size.y

  return state
end

local function restore_size(state)
  if state == nil or state.width == nil or state.height == nil then
    return
  end

  hl.dispatch(hl.dsp.window.resize({ relative = false, x = state.width, y = state.height }))
end

local function _move_floating(opts)
  if opts.slide == nil or opts.slide == false then
    local move_opts = { relative = true }

    if opts.direction == 'l' or opts.direction == 'r' then
      move_opts.y = 0
      move_opts.x = step_size
    end

    if opts.direction == 'u' or opts.direction == 'd' then
      move_opts.x = 0
      move_opts.y = step_size
    end

    if opts.direction == 'l' then
      move_opts.x = -move_opts.x
    elseif opts.direction == 'u' then
      move_opts.y = -move_opts.y
    end

    hl.dispatch(hl.dsp.window.move(move_opts))

    return
  end

  local win = hl.get_active_window()
  local mon = hl.get_active_monitor()

  if win == nil then
    return
  end
  if mon == nil then
    return
  end

  local win_state = windows[win.stable_id]

  if win_state == nil then
    win_state = {}
  end

  if win_state.position ~= opts.direction then
    if win_state.extended then
      restore_size(win_state)

      win_state.extended = false

      windows[win.stable_id] = win_state

      return
    end

    local move_opts = { relative = false }

    if opts.direction == 'l' or opts.direction == 'r' then
      move_opts.y = win.at.y
    elseif opts.direction == 'u' or opts.direction == 'd' then
      move_opts.x = win.at.x
    end

    if opts.direction == 'l' then
      move_opts.x = margins['l']
    elseif opts.direction == 'r' then
      move_opts.x = mon.width - win.size.x - margins['r']
    elseif opts.direction == 'u' then
      move_opts.y = margins['u']
    elseif opts.direction == 'd' then
      move_opts.y = mon.height - win.size.y - margins['d']
    end

    win_state.position = opts.direction

    windows[win.stable_id] = win_state

    hl.dispatch(hl.dsp.window.move(move_opts))

    return
  end

  if win_state.position == opts.direction and not win_state.extended then
    local move_opts = { relative = false }
    local resize_opts = { relative = false }

    win_state = save_size(win_state, win)
    win_state.extended = true

    if opts.direction == 'l' or opts.direction == 'r' then
      resize_opts.x = win.size.x
      resize_opts.y = mon.height - margins['u'] - margins['d']
    elseif opts.direction == 'u' or opts.direction == 'd' then
      resize_opts.x = mon.width - margins['l'] - margins['r']
      resize_opts.y = win.size.y
    end

    if opts.direction == 'l' or opts.direction == 'u' then
      move_opts.x = margins['l']
      move_opts.y = margins['u']
    elseif opts.direction == 'r' then
      move_opts.x = mon.width - win.size.x - margins['l']
      move_opts.y = margins['u']
    elseif opts.direction == 'd' then
      move_opts.x = margins['l']
      move_opts.y = mon.height - win.size.y - margins['u']
    end

    windows[win.stable_id] = win_state

    hl.dispatch(hl.dsp.window.resize(resize_opts))
    hl.dispatch(hl.dsp.window.move(move_opts))

    return
  end

  if win_state.position == opts.direction and win_state.extended then
    -- local move_opts = { relative = false }
    -- local resize_opts = { relative = false }

    win_state.extended = false

    windows[win.stable_id] = win_state

    restore_size(win_state)
  end
end

local function move(direction, slide)
  return function()
    local win = hl.get_active_window()
    local m = hl.get_active_monitor()

    if m ~= nil and win ~= nil and win.floating then
      _move_floating({ direction = direction, slide = slide })

      return
    end

    hl.dispatch(move_window({ direction = direction }))
  end
end

hl.bind('SUPER + SHIFT + ALT + h', move('l'), { repeating = true })
hl.bind('SUPER + SHIFT + ALT + j', move('d'), { repeating = true })
hl.bind('SUPER + SHIFT + ALT + k', move('u'), { repeating = true })
hl.bind('SUPER + SHIFT + ALT + l', move('r'), { repeating = true })

hl.bind('SUPER + C', hl.dsp.window.center())
hl.bind('SUPER + SHIFT + h', move('l', true))
hl.bind('SUPER + SHIFT + j', move('d', true))
hl.bind('SUPER + SHIFT + k', move('u', true))
hl.bind('SUPER + SHIFT + l', move('r', true))

hl.bind('SUPER + mouse:272', hl.dsp.window.drag(), { mouse = true })
hl.bind('SUPER + mouse:273', hl.dsp.window.resize(), { mouse = true })

local resizeStep = 50

hl.bind('SUPER + ALT + h', hl.dsp.window.resize({ relative = true, x = -resizeStep, y = 0 }), { repeating = true })
hl.bind('SUPER + ALT + j', hl.dsp.window.resize({ relative = true, x = 0, y = -resizeStep }), { repeating = true })
hl.bind('SUPER + ALT + k', hl.dsp.window.resize({ relative = true, x = 0, y = resizeStep }), { repeating = true })
hl.bind('SUPER + ALT + l', hl.dsp.window.resize({ relative = true, x = resizeStep, y = 0 }), { repeating = true })

hl.bind('SUPER + SHIFT + q', hl.dsp.window.close())
hl.bind('SUPER + SHIFT + x', hl.dsp.window.kill())

hl.bind('SUPER + v', hl.dsp.window.float())
hl.bind('SUPER + f', hl.dsp.window.fullscreen({ mode = 'fullscreen' }))
hl.bind('SUPER + z', hl.dsp.window.fullscreen({ mode = 'maximized' }))

-- Workspaces

for i = 1, 9, 1 do
  hl.bind('SUPER + ' .. i, hl.dsp.focus({ workspace = i }))
  hl.bind('SUPER + SHIFT + ' .. i, hl.dsp.window.move({ workspace = i, follow = true }))
  hl.workspace_rule({
    workspace = tostring(i),
    persistent = true,
  })
end
