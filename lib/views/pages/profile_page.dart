import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../controllers/login_controllers.dart';

class ProfilePage extends GetView<LoginController> {
	const ProfilePage({super.key});

	Future<String> _getLoggedUsername() async {
		final prefs = await SharedPreferences.getInstance();
		return prefs.getString('username') ?? 'Guest';
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(
				title: const Text('Profile'),
			),
			body: FutureBuilder<String>(
				future: _getLoggedUsername(),
				builder: (context, snapshot) {
					if (!snapshot.hasData) {
						return const Center(child: CircularProgressIndicator());
					}

					final username = snapshot.data!.isEmpty ? 'Guest' : snapshot.data!;
					final avatarText = username[0].toUpperCase();

					return Padding(
						padding: const EdgeInsets.all(20),
						child: Column(
							crossAxisAlignment: CrossAxisAlignment.stretch,
							children: [
								const SizedBox(height: 12),
								CircleAvatar(
									radius: 42,
									backgroundColor: Colors.deepPurple,
									child: Text(
										avatarText,
										style: const TextStyle(
											color: Colors.white,
											fontSize: 34,
											fontWeight: FontWeight.bold,
										),
									),
								),
								const SizedBox(height: 16),
								Center(
									child: Text(
										username,
										style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
									),
								),
								const SizedBox(height: 28),
								Card(
									shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
									child: const Padding(
										padding: EdgeInsets.all(16),
										child: Column(
											crossAxisAlignment: CrossAxisAlignment.start,
											children: [
												Text(
													'Kesan & Pesan Praktikum TPM',
													style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
												),
												SizedBox(height: 8),
												Text('Praktikum TPM sangat seru dan asyik yeayyyy')
											],
										),
									),
								),
								const Spacer(),
								SizedBox(
									height: 48,
									child: ElevatedButton.icon(
										onPressed: controller.logout,
										icon: const Icon(Icons.logout),
										label: const Text('Logout'),
									),
								),
							],
						),
					);
				},
			),
		);
	}
}