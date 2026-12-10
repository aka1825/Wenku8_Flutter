import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
    'dropbox': [('token', 'Access Token')],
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
        await p.setString('sync_${svc}_$key', _ctrl['${svc}_$key']?.text ?? '');
      }
    }
  }
  Future<void> _webdav(bool upload) async {
    await _save();
    final base = (_ctrl['webdav_url']?.text ?? '').trim();
    if (base.isEmpty) { setState(() => _status = '请先填写 WebDAV 地址'); return; }
    final uri = Uri.parse(base.endsWith('/') ? '${base}molin-sync.json' : '$base/molin-sync.json');
    final auth = 'Basic ${base64Encode(utf8.encode('${_ctrl['webdav_user']?.text ?? ''}:${_ctrl['webdav_pass']?.text ?? ''}'))}';
    setState(() => _status = upload ? '上传中…' : '下载中…');
    try {
      final client = HttpClient();
      final req = upload ? await client.putUrl(uri) : await client.getUrl(uri);
      req.headers.set(HttpHeaders.authorizationHeader, auth);
      if (upload) {
        req.headers.contentType = ContentType.json;
        req.add(utf8.encode(jsonEncode({'app': 'molin', 'syncedAt': DateTime.now().toIso8601String()})));
      }
      final res = await req.close();
      final text = await res.transform(utf8.decoder).join();
      client.close();
      setState(() => _status = res.statusCode < 300 ? (upload ? '上传成功' : '下载成功：$text') : '失败 HTTP ${res.statusCode}');
    } catch (e) { setState(() => _status = '失败：$e'); }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('同步到云端')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        for (final svc in _fields.keys) ...[
          SwitchListTile(title: Text(_names[svc]!), value: _on[svc]!, onChanged: (v) { setState(() => _on[svc] = v); _save(); }),
          if (_on[svc]!)
            for (final (key, label) in _fields[svc]!)
              Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: TextField(controller: _ctrl['${svc}_$key'], obscureText: key == 'pass' || key == 'token', decoration: InputDecoration(labelText: label), onChanged: (_) => _save())),
          const Divider(),
        ],
        Row(children: [
          ElevatedButton(onPressed: () => _webdav(true), child: const Text('WebDAV 上传同步')),
          const SizedBox(width: 12),
          ElevatedButton(onPressed: () => _webdav(false), child: const Text('WebDAV 下载同步')),
        ]),
        const SizedBox(height: 12),
        Text(_status),
        const SizedBox(height: 12),
        const Text('Dropbox / FTP 目前仅保存配置，传输功能待接入。'),
      ]),
    );
  }
}
