const left = panels().find(p => p.location === "left");
const top  = panels().find(p => p.location === "top");

// each panel starts where the other one's thickness ends
function corner(panel, gap) {
  const g = screenGeometry(panel.screen);
  const full = panel.location === "left" ? g.height : g.width;
  panel.lengthMode = "custom";
  panel.minimumLength = panel.maximumLength = full - gap;
  panel.alignment = "right";        // = top, for vertical panels
  panel.offset = 0;
}

corner(left, top.height);   // starts 36px down
corner(top,  left.height);  // starts 60px right