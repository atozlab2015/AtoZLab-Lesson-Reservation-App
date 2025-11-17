// 必要なツールを読み込む
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart'; // ログイン機能（Auth）を読み込む
import 'firebase_options.dart';

// --- (main関数は、さっきと同じ) ---
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
// ------------------------------


// MyApp: アプリ本体
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'レッスン予約アプリ',
      theme: ThemeData(
        primarySwatch: Colors.blue, // アプリのテーマカラー
      ),
      // home: 最初に表示する画面を AuthWrapper() に指定
      home: AuthWrapper(),
    );
  }
}

// AuthWrapper: ログイン状態を監視する場所
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // ログイン状態が変わるたびに、この中身が自動で切り替わる
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), // ログイン状態を監視
      builder: (context, snapshot) {
        // 1. 接続待機中の場合
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(), // くるくる回るマーク
            ),
          );
        }
        
        // 2. ログインしている場合
        if (snapshot.hasData) {
          // ログイン成功！ ホーム画面（HomePage）を表示
          return HomePage(user: snapshot.data!);
        }

        // 3. ログインしていない場合
        // ログイン画面（LoginPage）を表示
        return const LoginPage();
      },
    );
  }
}


// --- ログイン画面 (LoginPage) ---
// --- LoginPage (ここから置き換え) ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Eメールとパスワードの入力内容を保存する場所
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  
  // エラーメッセージを保存する場所
  String _errorMessage = '';

  // --- ★★★ 新規アカウント作成処理 ★★★ ---
  Future<void> _signUp() async {

    print("--- _signUp関数が実行されました！ ---");

    setState(() {
      _errorMessage = ''; // エラーメッセージをリセット
    });

    try {
      // Firebase Authを使って、Eメールとパスワードでユーザーを作成
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );
      // 成功したら、AuthWrapperが自動でHomePageに遷移させます
      
    } on FirebaseAuthException catch (e) {
      // もしエラーが起きたら
      setState(() {
        _errorMessage = e.message ?? '不明なエラーが発生しました。';
      });
    } catch (e) {
      setState(() {
        _errorMessage = '不明なエラーが発生しました。';
      });
    }
  }

  // --- ★★★ ログイン処理 ★★★ ---
  Future<void> _login() async {
    setState(() {
      _errorMessage = ''; // エラーメッセージをリセット
    });

    try {
      // Firebase Authを使って、Eメールとパスワードでログイン
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );
      // 成功したら、AuthWrapperが自動でHomePageに遷移させます
      
    } on FirebaseAuthException catch (e) {
      // もしエラーが起きたら
      setState(() {
        _errorMessage = e.message ?? '不明なエラーが発生しました。';
      });
    } catch (e) {
      setState(() {
        _errorMessage = '不明なエラーが発生しました。';
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ログイン')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Eメール入力欄
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Eメール'),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 8),
            // パスワード入力欄
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'パスワード'),
              obscureText: true, // パスワードを隠す
            ),
            const SizedBox(height: 20),

            // --- ★★★ エラーメッセージ表示欄 ★★★ ---
            if (_errorMessage.isNotEmpty) // エラーがある時だけ表示
              Text(
                _errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            const SizedBox(height: 20),
            
            // ログインボタン
            ElevatedButton(
              onPressed: _login, // ★★★ さっき作った _login 処理を呼び出す
              child: const Text('ログイン'),
            ),
            
            // アカウント作成ボタン
            TextButton(
              onPressed: _signUp, // ★★★ さっき作った _signUp 処理を呼び出す
              child: const Text('新規アカウント作成'),
            )
          ],
        ),
      ),
    );
  }
}
// --- HomePage (ここより下は変更なし) ---

// --- ホーム画面 (HomePage) ---
// (ログイン後に表示される画面)
class HomePage extends StatelessWidget {
  final User user; // ログインしたユーザーの情報
  const HomePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('マイページ'),
        actions: [
          // ログアウトボタン
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut(); // Firebaseからログアウト
            },
          )
        ],
      ),
      body: Center(
        child: Text('ようこそ、${user.email} さん！'), // ログインした人のEmailを表示
      ),
    );
  }
}