cask "todo-memo" do
  version "0.1.1"
  sha256 "e11bce221159ada87ab0d34b1003d5c1ef36a83fc3ada201044e779084d9abfb"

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
