cask "todo-memo" do
  version "0.2.0"
  sha256 "51d7cfec2c518ffced62e672199c3b3c13293d55967f18d046bbb2012518aac9"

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
