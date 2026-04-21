part of '../../../views/home/add_new_pet_screen.dart';

class _CustomAppBar extends StatelessWidget {
  const _CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.04,
        screenHeight * 0.01,
        screenWidth * 0.04,
        screenHeight * 0.01,
      ),
      child: Container(
        height: screenHeight * 0.07 - 5,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(50),
        ),
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.035),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomBackButton(
              onPressed: () => Navigator.of(context).pop(),
              size: screenWidth * 0.085,
            ),
            Text(
              'Add New Pet',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppTheme.textWhiteColor,
                fontWeight: FontWeight.w800,
              ),
            ),
            Image.asset(AssetsPath.image47, width: screenWidth * 0.085),
          ],
        ),
      ),
    );
  }
}
