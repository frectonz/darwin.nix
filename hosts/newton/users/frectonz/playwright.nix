{ pkgs, ... }:
{
  home.sessionVariables = {
    PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
    PLAYWRIGHT_NODE_PATH = "${pkgs.playwright-test}/lib/node_modules";
  };
}
