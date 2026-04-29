const vscode = require('vscode');
const fs = require('fs');
const path = require('path');
const os = require('os');

function pad(n) {
  return String(n).padStart(2, '0');
}

function findMostRecentMd(draftDir) {
  if (!fs.existsSync(draftDir)) return null;
  const dateDirs = fs.readdirSync(draftDir, { withFileTypes: true })
    .filter(d => d.isDirectory() && /^\d{4}-\d{2}-\d{2}$/.test(d.name));
  let best = null;
  for (const dir of dateDirs) {
    const dirPath = path.join(draftDir, dir.name);
    for (const f of fs.readdirSync(dirPath)) {
      if (!f.endsWith('.md')) continue;
      const fp = path.join(dirPath, f);
      const st = fs.statSync(fp);
      if (!best || st.mtimeMs > best.mtime) {
        best = { path: fp, mtime: st.mtimeMs };
      }
    }
  }
  return best;
}

async function closeTabFor(filePath) {
  for (const group of vscode.window.tabGroups.all) {
    for (const tab of group.tabs) {
      const uri = tab.input && tab.input.uri;
      if (uri && uri.fsPath === filePath) {
        await vscode.window.tabGroups.close(tab);
      }
    }
  }
}

function activate(context) {
  context.subscriptions.push(
    vscode.commands.registerCommand('draftbox.newNote', async () => {
      const draftDir = path.join(os.homedir(), 'Draftbox');

      const recent = findMostRecentMd(draftDir);
      if (recent) {
        const content = fs.readFileSync(recent.path, 'utf8').trim();
        if (content === '') {
          await closeTabFor(recent.path);
          try { fs.unlinkSync(recent.path); } catch (_) {}
        }
      }

      const now = new Date();
      const date = `${now.getFullYear()}-${pad(now.getMonth() + 1)}-${pad(now.getDate())}`;
      const time = `${pad(now.getHours())}-${pad(now.getMinutes())}-${pad(now.getSeconds())}`;
      const dayDir = path.join(draftDir, date);
      fs.mkdirSync(dayDir, { recursive: true });
      const filePath = path.join(dayDir, `${date}_${time}.md`);
      fs.writeFileSync(filePath, '');

      const doc = await vscode.workspace.openTextDocument(filePath);
      await vscode.window.showTextDocument(doc, { preview: false });
    })
  );
}

function deactivate() {}

module.exports = { activate, deactivate };
