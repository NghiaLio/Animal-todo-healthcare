import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/constant/assets_path.dart';
// ignore_for_file: deprecated_member_use

class HardCodeInformation extends StatelessWidget {
  final double screenHeight;
  final double screenWidth;

  const HardCodeInformation({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    final items = <Map<String, dynamic>>[
      {'icon': AssetsPath.lungsIcon, 'label': 'Lungs', 'value': 'Spinach'},
      {'icon': AssetsPath.liverIcon, 'label': 'Liver', 'value': 'Chicken'},
      {'icon': AssetsPath.stomachIcon, 'label': 'Stomach', 'value': 'Pumpkin'},
      {'icon': AssetsPath.heartIcon, 'label': 'Heart', 'value': 'Fish'},
      {'icon': AssetsPath.bonesIcon, 'label': 'Bones', 'value': 'Broccoli'},
      {
        'icon': AssetsPath.eyesightIcon,
        'label': 'Eyesight',
        'value': 'Carrots',
      },
      {'icon': AssetsPath.furIcon, 'label': 'Fur/Skin', 'value': 'Eggs'},
      {'icon': AssetsPath.brainIcon, 'label': 'Brain', 'value': 'Blueberries'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        width: double.infinity,
        height: screenHeight * 0.35,
        child: Row(
          children: [
            Image.asset(
              AssetsPath.group18346,
              fit: BoxFit.contain,
              width: getValueForScreenType(
                context: context,
                mobile: screenWidth * 0.45,
                tablet: screenWidth * 0.35,
              ),
              height: double.infinity,
            ),
            Container(
              width: 1,
              height: double.infinity,
              color: AppTheme.backgroundColor,
              margin: const EdgeInsets.symmetric(horizontal: 12.0),
            ),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: getValueForScreenType(
                    context: context,
                    mobile: 2,
                    tablet: 3,
                  ),
                  crossAxisSpacing: screenWidth * 0.02,
                  mainAxisSpacing: screenWidth * 0.01,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) {
                  return _buildInforItem(
                    items[index]['icon']!,
                    items[index]['label']!,
                    items[index]['value']!,
                    context,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _randomProgressOverHalf() {
    final seed = DateTime.now().microsecondsSinceEpoch % 50;
    return 0.51 + (seed / 100);
  }

  Widget _buildInforItem(
    String iconPath,
    String label,
    String value,
    BuildContext context,
  ) {
    final progressValue = _randomProgressOverHalf();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.012,
        vertical: screenHeight * 0.005,
      ),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(117, 117, 117, 0.69),
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconPath,
            width: screenWidth * 0.048,
            height: screenWidth * 0.048,
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textBlackColor.withOpacity(0.5),
              fontWeight: FontWeight.w500,
              fontSize: screenWidth * 0.025,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textBlackColor,
              fontWeight: FontWeight.w700,
              fontSize: screenWidth * 0.03,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: screenHeight * 0.004),
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Container(
              width: screenWidth * 0.13,
              height: screenHeight * 0.003,
              color: Colors.black12,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: progressValue,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
