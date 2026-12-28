{
  common = {
    network.lan = {
      hostName = "h3-display-common";
      address = "192.168.2.149";
    };
    #kioskBrowserUrl = "https://hub.nhdhopehouseguthrie.org";
    kioskBrowserUrl = "file://${./assets/HHG_Christmas_Display.html}";
  };
  kitchen = {
    network.lan = {
      hostName = "h3-display-kitchen";
      address = "192.168.0.175";
    };
    kioskBrowserUrl = "https://script.google.com/a/macros/hopehouseguthrie.org/s/AKfycby2B_ZYFTRB3OxCh0LXaAf3NGIW1UrzpsZ6b4QIci7vEh0kOuhqEnop1wX9T26peWi74w/exec";
  };
}
