import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:innolab_app/utils/constant/text_string.dart';


class AccountSetupStep extends StatefulWidget {
  const AccountSetupStep({super.key});

  @override
  State<AccountSetupStep> createState() => _AccountSetupStepState();
}



class _AccountSetupStepState extends State<AccountSetupStep> {
  final emailController = TextEditingController();
  final nicknameController = TextEditingController();

  File? profileImage;
  Uint8List? profileImageWeb;

  final ImagePicker picker = ImagePicker();

  Color profileColor =
      Colors.primaries[DateTime.now().millisecond % Colors.primaries.length];

  String profileLetter = 'A';
  final int nicknameMax = 20;

  void updateProfileLetter() {
    final email = emailController.text.trim();
    setState(() {
      profileLetter = email.isNotEmpty ? email[0].toUpperCase() : 'A';
    });
  }

  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    if (kIsWeb) {
      final bytes = await image.readAsBytes();
      setState(() {
        profileImageWeb = bytes;
      });
    } else {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    emailController.addListener(updateProfileLetter);
  }

  @override
  void dispose() {
    emailController.dispose();
    nicknameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ImageProvider? avatar;

    if (profileImage != null) {
      avatar = FileImage(profileImage!);
    } else if (profileImageWeb != null) {
      avatar = MemoryImage(profileImageWeb!);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: avatar == null ? profileColor : Colors.transparent,
                backgroundImage: avatar,
                child: avatar == null
                    ? Text(
                        profileLetter,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Colors.white),
                      )
                    : null,
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: pickImage,
                    child: const CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.white,
                      child: Icon(Iconsax.edit_2, size: 16, color: Colors.black),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          TextField(
            controller: nicknameController,
            maxLength: nicknameMax,
            decoration: InputDecoration(
              labelText: ATexts.neckname,
              labelStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Iconsax.user, size: 20),
              counterText: "",
              suffix: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  "${nicknameMax - nicknameController.text.length}/$nicknameMax",
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(color: Colors.grey),
                ),
              ),
            ),
            onChanged: (_) => setState(() {}),
          ),

          const SizedBox(height: 10),
          Text(
            ATexts.editNeckname,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Colors.grey,
              fontSize: 12,
            ),
          )
        ],
      ),
    );
  }
}