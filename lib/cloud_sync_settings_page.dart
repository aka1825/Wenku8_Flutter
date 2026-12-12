import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
class CloudSyncSettingsPage extends StatefulWidget {
  const CloudSyncSettingsPage({super.key});
  @override
  State<CloudSyncSettingsPage> createState() => _State();
}
class _State extends State<CloudSyncSettingsPage> {
  final _ctrl = <String, TextEditingController>{};
  final _on = <String, bool>{'dropbox': false, 'webdav': false, 'ftp': false};
  String _status = '';
  static const _fields = {
    'dropbox': [('appkey', 'Dropbox App Key'), ('token', 'Access Token')],
    'webdav': [('url', '服务器地址'), ('user', '用户名'), ('pass', '密码')],
    'ftp': [('host', '主机'), ('port', '端口'), ('user', '用户名'), ('pass', '密码')],
  };
  static const _names = {'dropbox': '通过 Dropbox 同步', 'webdav': '通过 WebDAV 同步', 'ftp': '通过 FTP 同步'};
  @override
  void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    for (final svc in _fields.keys) {
      _on[svc] = p.getBool('sync_${svc}_on') ?? false;
      for (final (key, _) in _fields[svc]!) {
        _ctrl['${svc}_$key'] = TextEditingController(text: p.getString('sync_${svc}_$key') ?? '');
      }
    }
    if (mounted) setState(() {});
  }
  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    for (final svc in _fields.keys) {
      await p.setBool('sync_${svc}_on', _on[svc]!);
      for (final (key, _) in _fields[svc]!) {
        await p.setString('sync_${svc}_$key', _ctrl['${svc}_$key']?.text.trim() ?? '');
      }
    }
    if (mounted) setState(() => _status = '已保存');
  }
  Future<void> _loginDropbox() async {
    await _save();
    final appkey = (_ctrl['dropbox_appkey']?.text ?? '').trim();
    if (appkey.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('请先填写 Dropbox App Key：在打开的页面创建应用获取 App Key 后填回此处')));
      }
      await launchUrl(Uri.parse('https://www.dropbox.com/developers/apps'), mode: LaunchMode.externalApplication);
      return;
    }
    await launchUrl(Uri.parse('https://www.dropbox.com/oauth2/authorize?client_id=$appkey&response_type=token&redirect_uri=https://localhost'), mode: LaunchMode.externalApplication);
  }
  Future<void> _test() async {
    await _save();
    setState(() => _status = '测试中…');
    final msgs = <String>[];
    if (_on['webdav']!) {
      try {
        final url = _ctrl['webdav_url']!.text.trim();
        final client = HttpClient();
        final req = await client.openUrl('PROPFIND', Uri.parse(url));
        req.headers.set('authorization', 'Basic ${base64Encode(utf8.encode('${_ctrl['webdav_user']!.text}:${_ctrl['webdav_pass']!.text}'))}');
        req.headers.set('depth', '0');
        final res = await req.close();
        msgs.add('WebDAV: HTTP ${res.statusCode}');
        client.close();
      } catch (e) { msgs.add('WebDAV 失败: $e'); }
    }
    if (_on['dropbox']!) {
      try {
        final client = HttpClient();
        final req = await client.postUrl(Uri.parse('https://api.dropboxapi.com/2/users/get_current_account'));
        req.headers.set('authorization', 'Bearer ${_ctrl['dropbox_token']!.text.trim()}');
        final res = await req.close();
        msgs.add('Dropbox: HTTP ${res.statusCode}');
        client.close();
      } catch (e) { msgs.add('Dropbox 失败: $e'); }
    }
    if (_on['ftp']!) {
      try {
        final s = await Socket.connect(_ctrl['ftp_host']!.text.trim(), int.tryParse(_ctrl['ftp_port']!.text) ?? 21, timeout: const Duration(seconds: 8));
        msgs.add('FTP: 已连接 ${s.remoteAddress.address}');
        s.destroy();
      } catch (e) { msgs.add('FTP 失败: $e'); }
    }
    if (mounted) setState(() => _status = msgs.isEmpty ? '未启用任何同步' : msgs.join('\n'));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('云端同步')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('同步书架与阅读进度到云端（配置保存在本机）', style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 12),
        for (final svc in _fields.keys) ...[
          SwitchListTile(title: Text(_names[svc]!), value: _on[svc]!, onChanged: (v) => setState(() => _on[svc] = v)),
          if (_on[svc]!) for (final (key, label) in _fields[svc]!)
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: TextField(controller: _ctrl['${svc}_$key'], obscureText: key == 'pass' || key == 'token', decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()))),
          if (svc == 'dropbox')
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: Align(alignment: Alignment.centerLeft, child: OutlinedButton.icon(onPressed: _loginDropbox, icon: const Icon(Icons.login), label: const Text('登录 Dropbox')))),
          const Divider(),
        ],
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: FilledButton(onPressed: _save, child: const Text('保存'))),
          const SizedBox(width: 12),
          Expanded(child: OutlinedButton(onPressed: _test, child: const Text('测试连接'))),
        ]),
        const SizedBox(height: 16),
        Text(_status),
      ]),
    );
  }
}
