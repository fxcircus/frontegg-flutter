import 'dart:async';
import 'package:flutter/material.dart';
import 'package:frontegg_flutter/frontegg_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    FronteggProvider(
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frontegg Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  bool _isLoading = true;
  FronteggUser? _user;
  StreamSubscription<FronteggState>? _stateSubscription;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_stateSubscription == null) {
      _setupStateListener();
    }
  }

  @override
  void dispose() {
    _stateSubscription?.cancel();
    super.dispose();
  }

  void _setupStateListener() {
    print('🟡 Setting up state listener...');
    try {
      final frontegg = FronteggProvider.of(context);
      print('🟡 Got FronteggProvider instance');

      // Get initial state
      final initialState = frontegg.currentState;
      print('🟢 Initial state: isAuth=${initialState.isAuthenticated}, user=${initialState.user?.email ?? "null"}, loading=${initialState.isLoading}');
      setState(() {
        _isAuthenticated = initialState.isAuthenticated;
        _user = initialState.user;
        _isLoading = false; // Set to false after getting initial state
      });

      // Listen to future changes
      _stateSubscription = frontegg.stateChanged.listen((state) {
        print('🟣 State changed: isAuth=${state.isAuthenticated}, user=${state.user?.email ?? "null"}');
        if (mounted) {
          setState(() {
            _isAuthenticated = state.isAuthenticated;
            _user = state.user;
            _isLoading = false; // Always set to false when we get a state update
          });
        }
      });
      print('🟡 State listener setup complete');
    } catch (e, stackTrace) {
      print('🔴 Error setting up state listener: $e');
      print('🔴 Stack trace: $stackTrace');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _login() async {
    print('🔵 Login button clicked');
    try {
      final frontegg = FronteggProvider.of(context);
      print('🔵 Got Frontegg instance, calling login...');
      await frontegg.login();
      print('🔵 Login method completed');
      // State listener will handle the update automatically
    } catch (e) {
      print('🔴 Login error: $e');
      if (mounted) {
        _showError('Login failed: $e');
      }
    }
  }

  Future<void> _signup() async {
    print('🟢 Signup button clicked');
    try {
      final frontegg = FronteggProvider.of(context);
      print('🟢 Got Frontegg instance, calling directLogin with signup URL...');

      // Use directLogin with the signup URL path
      await frontegg.directLogin(
        url: 'https://app-g5ko0h87dcay.us.frontegg.com/oauth/account/sign-up',
      );

      print('🟢 Signup flow completed');
      // State listener will handle the update automatically
    } catch (e) {
      print('🔴 Signup error: $e');
      if (mounted) {
        _showError('Signup failed: $e');
      }
    }
  }

  Future<void> _logout() async {
    try {
      final frontegg = FronteggProvider.of(context);
      await frontegg.logout();
      // State listener will handle the update automatically
    } catch (e) {
      if (mounted) {
        _showError('Logout failed: $e');
      }
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Frontegg Demo'),
      ),
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator()
            : _isAuthenticated
                ? _buildAuthenticatedView()
                : _buildUnauthenticatedView(),
      ),
    );
  }

  Widget _buildUnauthenticatedView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.lock_outline,
          size: 100,
          color: Colors.grey,
        ),
        const SizedBox(height: 24),
        const Text(
          'Welcome to Frontegg Demo',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const Text(
          'Create an account or sign in to continue',
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
        const SizedBox(height: 32),
        ElevatedButton.icon(
          onPressed: _signup,
          icon: const Icon(Icons.person_add),
          label: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            child: Text('Sign Up with Frontegg'),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        TextButton.icon(
          onPressed: _login,
          icon: const Icon(Icons.login),
          label: const Text('Already have an account? Sign In'),
          style: TextButton.styleFrom(
            foregroundColor: Colors.blue,
          ),
        ),
      ],
    );
  }

  Widget _buildAuthenticatedView() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 100,
            color: Colors.green,
          ),
          const SizedBox(height: 24),
          const Text(
            'Successfully Authenticated!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 32),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'User Information:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  if (_user != null) ...[
                    _buildUserInfoRow('Email', _user!.email),
                    _buildUserInfoRow('Name', _user!.name),
                    _buildUserInfoRow('User ID', _user!.id),
                    _buildUserInfoRow('Tenant ID', _user!.tenantId),
                    _buildUserInfoRow('Verified', _user!.verified.toString()),
                  ] else
                    const Text('User data not available'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            label: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text('Logout'),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfoRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value?.toString() ?? 'N/A',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
