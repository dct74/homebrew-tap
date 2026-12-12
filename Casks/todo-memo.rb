cask "todo-memo" do
  version "0.1.0"
  sha256 "fa22caba2ca868230d3096ce921ba08d350262187bc37c5b06ae35c4675bf1ef"

  url "https://github.com/dct74/todo-memo/releases/download/v#{version}/TodoMemo-#{version}.zip"
  name "TodoMemo"
  desc "Menu bar and desktop todo card over a markdown file"
  homepage "https://github.com/dct74/todo-memo"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "TodoMemo.app"

  # Ad-hoc signed, so a quarantined copy is blocked by Gatekeeper on first
  # launch. Same effect as `--no-quarantine`, applied only to this bundle.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/TodoMemo.app"]
  end

  zap trash: "~/Library/Preferences/local.todomemo.app.plist"

  caveats <<~EOS
    TodoMemo keeps its list in ~/Documents/todo/todo.md — edit it with any editor.
    Uninstall: brew uninstall --cask todo-memo (add --zap to drop preferences too).
  EOS
end
