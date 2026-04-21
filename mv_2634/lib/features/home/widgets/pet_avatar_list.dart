import 'dart:io';

import 'package:flutter/material.dart';
import '../../../../core/theme/theme.dart';
import '../models/animalsModels.dart';

class PetAvatarList extends StatelessWidget {
  const PetAvatarList({super.key, 
    required this.screenWidth,
    required this.screenHeight,
    required this.selectedPetIndex,
    required this.onPetSelected,
    required this.animals,
  });

  final double screenWidth;
  final double screenHeight;
  final int selectedPetIndex;
  final ValueChanged<int> onPetSelected;
  final List<Animal> animals;

  @override
  Widget build(BuildContext context) {
    final listHeight = screenHeight * 0.07 + 10;

    return SizedBox(
      height: listHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: animals.length,
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
        itemBuilder: (context, index) {
          final isLast = index == animals.length - 1;
          final pet = animals[index];

          return Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => onPetSelected(index),
                child: _PetAvatarItem(
                  pet: pet,
                  isSelected: index == selectedPetIndex,
                  avatarSize: screenWidth * 0.09,
                  screenWidth: screenWidth,
                ),
              ),
              if (!isLast)
                Padding(
                  padding: EdgeInsets.only(bottom: screenHeight * 0.02),
                  child: Container(
                    width: screenWidth * 0.03,
                    height: 2,
                    margin: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.02,
                    ),
                    color: Colors.yellow,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _PetAvatarItem extends StatelessWidget {
  const _PetAvatarItem({
    required this.pet,
    required this.isSelected,
    required this.avatarSize,
    required this.screenWidth,
  });

  final Animal pet;
  final bool isSelected;
  final double avatarSize;
  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: isSelected
                ? Border.all(color: AppTheme.primaryColor, width: 5)
                : Border.all(color: AppTheme.backgroundColor, width: 2),
          ),
          child: ClipOval(
            child: Image.file(
              File(pet.imageUrl),
              width: avatarSize,
              height: avatarSize,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: avatarSize,
                  height: avatarSize,
                  color: AppTheme.backgroundColor,
                  child: const Icon(Icons.pets, color: AppTheme.primaryColor),
                );
              },
            ),
          ),
        ),
        SizedBox(height: screenWidth * 0.012),
        Text(
          pet.name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppTheme.primaryColor : AppTheme.textBlackColor,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
