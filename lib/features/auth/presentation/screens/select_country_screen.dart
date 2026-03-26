import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:labbaik/core/theme/theme.dart';

class SelectCountryScreen extends StatefulWidget {
  const SelectCountryScreen({super.key});

  @override
  State<SelectCountryScreen> createState() => _SelectCountryScreenState();
}

class _SelectCountryScreenState extends State<SelectCountryScreen> {
  final _searchController = TextEditingController();
  List<_Country> _filteredCountries = [];

  @override
  void initState() {
    super.initState();
    _filteredCountries = _countries;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCountries = _countries;
      } else {
        _filteredCountries = _countries
            .where((country) =>
                country.name.toLowerCase().contains(query.toLowerCase()) ||
                country.dialCode.contains(query))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: AppSpacing.screenTop),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Container(
                      width: 24.r,
                      height: 24.r,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 18.r,
                        color: AppColors.textHeading,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
              child: _SearchBar(
                controller: _searchController,
                onChanged: _onSearchChanged,
              ),
            ),
            SizedBox(height: 24.h),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
                itemCount: _filteredCountries.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  color: AppColors.divider,
                ),
                itemBuilder: (context, index) {
                  final country = _filteredCountries[index];
                  return _CountryItem(
                    country: country,
                    onTap: () => context.pop(country),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTextStyles.bodyMedium,
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textHint,
          ),
          prefixIcon: Icon(
            Icons.search,
            size: 18.r,
            color: AppColors.textHint,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 14.h,
          ),
        ),
      ),
    );
  }
}

class _CountryItem extends StatelessWidget {
  final _Country country;
  final VoidCallback onTap;

  const _CountryItem({
    required this.country,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Row(
          children: [
            Text(
              country.flag,
              style: TextStyle(fontSize: 18.sp),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Text(
                country.name,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textHeading,
                ),
              ),
            ),
            Text(
              country.dialCode,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textBody,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Country {
  final String name;
  final String dialCode;
  final String flag;
  final String code;

  const _Country({
    required this.name,
    required this.dialCode,
    required this.flag,
    required this.code,
  });
}

const List<_Country> _countries = [
  _Country(name: 'Andorra', dialCode: '+376', flag: '🇦🇩', code: 'AD'),
  _Country(name: 'United Arab Emirates', dialCode: '+971', flag: '🇦🇪', code: 'AE'),
  _Country(name: 'Afghanistan', dialCode: '+93', flag: '🇦🇫', code: 'AF'),
  _Country(name: 'Antigua and Barbuda', dialCode: '+1268', flag: '🇦🇬', code: 'AG'),
  _Country(name: 'Anguilla', dialCode: '+1264', flag: '🇦🇮', code: 'AI'),
  _Country(name: 'Albania', dialCode: '+355', flag: '🇦🇱', code: 'AL'),
  _Country(name: 'Armenia', dialCode: '+374', flag: '🇦🇲', code: 'AM'),
  _Country(name: 'Angola', dialCode: '+244', flag: '🇦🇴', code: 'AO'),
  _Country(name: 'Antarctica', dialCode: '+672', flag: '🇦🇶', code: 'AQ'),
  _Country(name: 'Argentina', dialCode: '+54', flag: '🇦🇷', code: 'AR'),
  _Country(name: 'American Samoa', dialCode: '+1684', flag: '🇦🇸', code: 'AS'),
  _Country(name: 'Austria', dialCode: '+43', flag: '🇦🇹', code: 'AT'),
  _Country(name: 'Australia', dialCode: '+61', flag: '🇦🇺', code: 'AU'),
  _Country(name: 'Aruba', dialCode: '+297', flag: '🇦🇼', code: 'AW'),
  _Country(name: 'Azerbaijan', dialCode: '+994', flag: '🇦🇿', code: 'AZ'),
  _Country(name: 'Bosnia and Herzegovina', dialCode: '+387', flag: '🇧🇦', code: 'BA'),
  _Country(name: 'Barbados', dialCode: '+1246', flag: '🇧🇧', code: 'BB'),
  _Country(name: 'Bangladesh', dialCode: '+880', flag: '🇧🇩', code: 'BD'),
  _Country(name: 'Belgium', dialCode: '+32', flag: '🇧🇪', code: 'BE'),
  _Country(name: 'Burkina Faso', dialCode: '+226', flag: '🇧🇫', code: 'BF'),
  _Country(name: 'Bulgaria', dialCode: '+359', flag: '🇧🇬', code: 'BG'),
  _Country(name: 'Bahrain', dialCode: '+973', flag: '🇧🇭', code: 'BH'),
  _Country(name: 'Burundi', dialCode: '+257', flag: '🇧🇮', code: 'BI'),
  _Country(name: 'Benin', dialCode: '+229', flag: '🇧🇯', code: 'BJ'),
  _Country(name: 'Bermuda', dialCode: '+1441', flag: '🇧🇲', code: 'BM'),
  _Country(name: 'Brunei', dialCode: '+673', flag: '🇧🇳', code: 'BN'),
  _Country(name: 'Bolivia', dialCode: '+591', flag: '🇧🇴', code: 'BO'),
  _Country(name: 'Brazil', dialCode: '+55', flag: '🇧🇷', code: 'BR'),
  _Country(name: 'Bahamas', dialCode: '+1242', flag: '🇧🇸', code: 'BS'),
  _Country(name: 'Bhutan', dialCode: '+975', flag: '🇧🇹', code: 'BT'),
  _Country(name: 'Botswana', dialCode: '+267', flag: '🇧🇼', code: 'BW'),
  _Country(name: 'Belarus', dialCode: '+375', flag: '🇧🇾', code: 'BY'),
  _Country(name: 'Belize', dialCode: '+501', flag: '🇧🇿', code: 'BZ'),
  _Country(name: 'Canada', dialCode: '+1', flag: '🇨🇦', code: 'CA'),
  _Country(name: 'Congo (DRC)', dialCode: '+243', flag: '🇨🇩', code: 'CD'),
  _Country(name: 'Central African Republic', dialCode: '+236', flag: '🇨🇫', code: 'CF'),
  _Country(name: 'Congo (Republic)', dialCode: '+242', flag: '🇨🇬', code: 'CG'),
  _Country(name: 'Switzerland', dialCode: '+41', flag: '🇨🇭', code: 'CH'),
  _Country(name: 'Ivory Coast', dialCode: '+225', flag: '🇨🇮', code: 'CI'),
  _Country(name: 'Chile', dialCode: '+56', flag: '🇨🇱', code: 'CL'),
  _Country(name: 'Cameroon', dialCode: '+237', flag: '🇨🇲', code: 'CM'),
  _Country(name: 'China', dialCode: '+86', flag: '🇨🇳', code: 'CN'),
  _Country(name: 'Colombia', dialCode: '+57', flag: '🇨🇴', code: 'CO'),
  _Country(name: 'Costa Rica', dialCode: '+506', flag: '🇨🇷', code: 'CR'),
  _Country(name: 'Cuba', dialCode: '+53', flag: '🇨🇺', code: 'CU'),
  _Country(name: 'Cape Verde', dialCode: '+238', flag: '🇨🇻', code: 'CV'),
  _Country(name: 'Cyprus', dialCode: '+357', flag: '🇨🇾', code: 'CY'),
  _Country(name: 'Czech Republic', dialCode: '+420', flag: '🇨🇿', code: 'CZ'),
  _Country(name: 'Germany', dialCode: '+49', flag: '🇩🇪', code: 'DE'),
  _Country(name: 'Djibouti', dialCode: '+253', flag: '🇩🇯', code: 'DJ'),
  _Country(name: 'Denmark', dialCode: '+45', flag: '🇩🇰', code: 'DK'),
  _Country(name: 'Dominica', dialCode: '+1767', flag: '🇩🇲', code: 'DM'),
  _Country(name: 'Dominican Republic', dialCode: '+1809', flag: '🇩🇴', code: 'DO'),
  _Country(name: 'Algeria', dialCode: '+213', flag: '🇩🇿', code: 'DZ'),
  _Country(name: 'Ecuador', dialCode: '+593', flag: '🇪🇨', code: 'EC'),
  _Country(name: 'Estonia', dialCode: '+372', flag: '🇪🇪', code: 'EE'),
  _Country(name: 'Egypt', dialCode: '+20', flag: '🇪🇬', code: 'EG'),
  _Country(name: 'Eritrea', dialCode: '+291', flag: '🇪🇷', code: 'ER'),
  _Country(name: 'Spain', dialCode: '+34', flag: '🇪🇸', code: 'ES'),
  _Country(name: 'Ethiopia', dialCode: '+251', flag: '🇪🇹', code: 'ET'),
  _Country(name: 'Finland', dialCode: '+358', flag: '🇫🇮', code: 'FI'),
  _Country(name: 'Fiji', dialCode: '+679', flag: '🇫🇯', code: 'FJ'),
  _Country(name: 'Micronesia', dialCode: '+691', flag: '🇫🇲', code: 'FM'),
  _Country(name: 'France', dialCode: '+33', flag: '🇫🇷', code: 'FR'),
  _Country(name: 'Gabon', dialCode: '+241', flag: '🇬🇦', code: 'GA'),
  _Country(name: 'United Kingdom', dialCode: '+44', flag: '🇬🇧', code: 'GB'),
  _Country(name: 'Grenada', dialCode: '+1473', flag: '🇬🇩', code: 'GD'),
  _Country(name: 'Georgia', dialCode: '+995', flag: '🇬🇪', code: 'GE'),
  _Country(name: 'Ghana', dialCode: '+233', flag: '🇬🇭', code: 'GH'),
  _Country(name: 'Greenland', dialCode: '+299', flag: '🇬🇱', code: 'GL'),
  _Country(name: 'Gambia', dialCode: '+220', flag: '🇬🇲', code: 'GM'),
  _Country(name: 'Guinea', dialCode: '+224', flag: '🇬🇳', code: 'GN'),
  _Country(name: 'Equatorial Guinea', dialCode: '+240', flag: '🇬🇶', code: 'GQ'),
  _Country(name: 'Greece', dialCode: '+30', flag: '🇬🇷', code: 'GR'),
  _Country(name: 'Guatemala', dialCode: '+502', flag: '🇬🇹', code: 'GT'),
  _Country(name: 'Guinea-Bissau', dialCode: '+245', flag: '🇬🇼', code: 'GW'),
  _Country(name: 'Guyana', dialCode: '+592', flag: '🇬🇾', code: 'GY'),
  _Country(name: 'Hong Kong', dialCode: '+852', flag: '🇭🇰', code: 'HK'),
  _Country(name: 'Honduras', dialCode: '+504', flag: '🇭🇳', code: 'HN'),
  _Country(name: 'Croatia', dialCode: '+385', flag: '🇭🇷', code: 'HR'),
  _Country(name: 'Haiti', dialCode: '+509', flag: '🇭🇹', code: 'HT'),
  _Country(name: 'Hungary', dialCode: '+36', flag: '🇭🇺', code: 'HU'),
  _Country(name: 'Indonesia', dialCode: '+62', flag: '🇮🇩', code: 'ID'),
  _Country(name: 'Ireland', dialCode: '+353', flag: '🇮🇪', code: 'IE'),
  _Country(name: 'Israel', dialCode: '+972', flag: '🇮🇱', code: 'IL'),
  _Country(name: 'India', dialCode: '+91', flag: '🇮🇳', code: 'IN'),
  _Country(name: 'Iraq', dialCode: '+964', flag: '🇮🇶', code: 'IQ'),
  _Country(name: 'Iran', dialCode: '+98', flag: '🇮🇷', code: 'IR'),
  _Country(name: 'Iceland', dialCode: '+354', flag: '🇮🇸', code: 'IS'),
  _Country(name: 'Italy', dialCode: '+39', flag: '🇮🇹', code: 'IT'),
  _Country(name: 'Jamaica', dialCode: '+1876', flag: '🇯🇲', code: 'JM'),
  _Country(name: 'Jordan', dialCode: '+962', flag: '🇯🇴', code: 'JO'),
  _Country(name: 'Japan', dialCode: '+81', flag: '🇯🇵', code: 'JP'),
  _Country(name: 'Kenya', dialCode: '+254', flag: '🇰🇪', code: 'KE'),
  _Country(name: 'Kyrgyzstan', dialCode: '+996', flag: '🇰🇬', code: 'KG'),
  _Country(name: 'Cambodia', dialCode: '+855', flag: '🇰🇭', code: 'KH'),
  _Country(name: 'Kiribati', dialCode: '+686', flag: '🇰🇮', code: 'KI'),
  _Country(name: 'Comoros', dialCode: '+269', flag: '🇰🇲', code: 'KM'),
  _Country(name: 'North Korea', dialCode: '+850', flag: '🇰🇵', code: 'KP'),
  _Country(name: 'South Korea', dialCode: '+82', flag: '🇰🇷', code: 'KR'),
  _Country(name: 'Kuwait', dialCode: '+965', flag: '🇰🇼', code: 'KW'),
  _Country(name: 'Kazakhstan', dialCode: '+7', flag: '🇰🇿', code: 'KZ'),
  _Country(name: 'Laos', dialCode: '+856', flag: '🇱🇦', code: 'LA'),
  _Country(name: 'Lebanon', dialCode: '+961', flag: '🇱🇧', code: 'LB'),
  _Country(name: 'Sri Lanka', dialCode: '+94', flag: '🇱🇰', code: 'LK'),
  _Country(name: 'Liberia', dialCode: '+231', flag: '🇱🇷', code: 'LR'),
  _Country(name: 'Lesotho', dialCode: '+266', flag: '🇱🇸', code: 'LS'),
  _Country(name: 'Lithuania', dialCode: '+370', flag: '🇱🇹', code: 'LT'),
  _Country(name: 'Luxembourg', dialCode: '+352', flag: '🇱🇺', code: 'LU'),
  _Country(name: 'Latvia', dialCode: '+371', flag: '🇱🇻', code: 'LV'),
  _Country(name: 'Libya', dialCode: '+218', flag: '🇱🇾', code: 'LY'),
  _Country(name: 'Morocco', dialCode: '+212', flag: '🇲🇦', code: 'MA'),
  _Country(name: 'Monaco', dialCode: '+377', flag: '🇲🇨', code: 'MC'),
  _Country(name: 'Moldova', dialCode: '+373', flag: '🇲🇩', code: 'MD'),
  _Country(name: 'Montenegro', dialCode: '+382', flag: '🇲🇪', code: 'ME'),
  _Country(name: 'Madagascar', dialCode: '+261', flag: '🇲🇬', code: 'MG'),
  _Country(name: 'North Macedonia', dialCode: '+389', flag: '🇲🇰', code: 'MK'),
  _Country(name: 'Mali', dialCode: '+223', flag: '🇲🇱', code: 'ML'),
  _Country(name: 'Myanmar', dialCode: '+95', flag: '🇲🇲', code: 'MM'),
  _Country(name: 'Mongolia', dialCode: '+976', flag: '🇲🇳', code: 'MN'),
  _Country(name: 'Mauritania', dialCode: '+222', flag: '🇲🇷', code: 'MR'),
  _Country(name: 'Malta', dialCode: '+356', flag: '🇲🇹', code: 'MT'),
  _Country(name: 'Mauritius', dialCode: '+230', flag: '🇲🇺', code: 'MU'),
  _Country(name: 'Maldives', dialCode: '+960', flag: '🇲🇻', code: 'MV'),
  _Country(name: 'Malawi', dialCode: '+265', flag: '🇲🇼', code: 'MW'),
  _Country(name: 'Mexico', dialCode: '+52', flag: '🇲🇽', code: 'MX'),
  _Country(name: 'Malaysia', dialCode: '+60', flag: '🇲🇾', code: 'MY'),
  _Country(name: 'Mozambique', dialCode: '+258', flag: '🇲🇿', code: 'MZ'),
  _Country(name: 'Namibia', dialCode: '+264', flag: '🇳🇦', code: 'NA'),
  _Country(name: 'Niger', dialCode: '+227', flag: '🇳🇪', code: 'NE'),
  _Country(name: 'Nigeria', dialCode: '+234', flag: '🇳🇬', code: 'NG'),
  _Country(name: 'Nicaragua', dialCode: '+505', flag: '🇳🇮', code: 'NI'),
  _Country(name: 'Netherlands', dialCode: '+31', flag: '🇳🇱', code: 'NL'),
  _Country(name: 'Norway', dialCode: '+47', flag: '🇳🇴', code: 'NO'),
  _Country(name: 'Nepal', dialCode: '+977', flag: '🇳🇵', code: 'NP'),
  _Country(name: 'New Zealand', dialCode: '+64', flag: '🇳🇿', code: 'NZ'),
  _Country(name: 'Oman', dialCode: '+968', flag: '🇴🇲', code: 'OM'),
  _Country(name: 'Panama', dialCode: '+507', flag: '🇵🇦', code: 'PA'),
  _Country(name: 'Peru', dialCode: '+51', flag: '🇵🇪', code: 'PE'),
  _Country(name: 'Papua New Guinea', dialCode: '+675', flag: '🇵🇬', code: 'PG'),
  _Country(name: 'Philippines', dialCode: '+63', flag: '🇵🇭', code: 'PH'),
  _Country(name: 'Pakistan', dialCode: '+92', flag: '🇵🇰', code: 'PK'),
  _Country(name: 'Poland', dialCode: '+48', flag: '🇵🇱', code: 'PL'),
  _Country(name: 'Portugal', dialCode: '+351', flag: '🇵🇹', code: 'PT'),
  _Country(name: 'Paraguay', dialCode: '+595', flag: '🇵🇾', code: 'PY'),
  _Country(name: 'Qatar', dialCode: '+974', flag: '🇶🇦', code: 'QA'),
  _Country(name: 'Romania', dialCode: '+40', flag: '🇷🇴', code: 'RO'),
  _Country(name: 'Serbia', dialCode: '+381', flag: '🇷🇸', code: 'RS'),
  _Country(name: 'Russia', dialCode: '+7', flag: '🇷🇺', code: 'RU'),
  _Country(name: 'Rwanda', dialCode: '+250', flag: '🇷🇼', code: 'RW'),
  _Country(name: 'Saudi Arabia', dialCode: '+966', flag: '🇸🇦', code: 'SA'),
  _Country(name: 'Solomon Islands', dialCode: '+677', flag: '🇸🇧', code: 'SB'),
  _Country(name: 'Seychelles', dialCode: '+248', flag: '🇸🇨', code: 'SC'),
  _Country(name: 'Sudan', dialCode: '+249', flag: '🇸🇩', code: 'SD'),
  _Country(name: 'Sweden', dialCode: '+46', flag: '🇸🇪', code: 'SE'),
  _Country(name: 'Singapore', dialCode: '+65', flag: '🇸🇬', code: 'SG'),
  _Country(name: 'Slovenia', dialCode: '+386', flag: '🇸🇮', code: 'SI'),
  _Country(name: 'Slovakia', dialCode: '+421', flag: '🇸🇰', code: 'SK'),
  _Country(name: 'Sierra Leone', dialCode: '+232', flag: '🇸🇱', code: 'SL'),
  _Country(name: 'San Marino', dialCode: '+378', flag: '🇸🇲', code: 'SM'),
  _Country(name: 'Senegal', dialCode: '+221', flag: '🇸🇳', code: 'SN'),
  _Country(name: 'Somalia', dialCode: '+252', flag: '🇸🇴', code: 'SO'),
  _Country(name: 'Suriname', dialCode: '+597', flag: '🇸🇷', code: 'SR'),
  _Country(name: 'South Sudan', dialCode: '+211', flag: '🇸🇸', code: 'SS'),
  _Country(name: 'El Salvador', dialCode: '+503', flag: '🇸🇻', code: 'SV'),
  _Country(name: 'Syria', dialCode: '+963', flag: '🇸🇾', code: 'SY'),
  _Country(name: 'Eswatini', dialCode: '+268', flag: '🇸🇿', code: 'SZ'),
  _Country(name: 'Chad', dialCode: '+235', flag: '🇹🇩', code: 'TD'),
  _Country(name: 'Togo', dialCode: '+228', flag: '🇹🇬', code: 'TG'),
  _Country(name: 'Thailand', dialCode: '+66', flag: '🇹🇭', code: 'TH'),
  _Country(name: 'Tajikistan', dialCode: '+992', flag: '🇹🇯', code: 'TJ'),
  _Country(name: 'Timor-Leste', dialCode: '+670', flag: '🇹🇱', code: 'TL'),
  _Country(name: 'Turkmenistan', dialCode: '+993', flag: '🇹🇲', code: 'TM'),
  _Country(name: 'Tunisia', dialCode: '+216', flag: '🇹🇳', code: 'TN'),
  _Country(name: 'Tonga', dialCode: '+676', flag: '🇹🇴', code: 'TO'),
  _Country(name: 'Turkey', dialCode: '+90', flag: '🇹🇷', code: 'TR'),
  _Country(name: 'Trinidad and Tobago', dialCode: '+1868', flag: '🇹🇹', code: 'TT'),
  _Country(name: 'Taiwan', dialCode: '+886', flag: '🇹🇼', code: 'TW'),
  _Country(name: 'Tanzania', dialCode: '+255', flag: '🇹🇿', code: 'TZ'),
  _Country(name: 'Ukraine', dialCode: '+380', flag: '🇺🇦', code: 'UA'),
  _Country(name: 'Uganda', dialCode: '+256', flag: '🇺🇬', code: 'UG'),
  _Country(name: 'United States', dialCode: '+1', flag: '🇺🇸', code: 'US'),
  _Country(name: 'Uruguay', dialCode: '+598', flag: '🇺🇾', code: 'UY'),
  _Country(name: 'Uzbekistan', dialCode: '+998', flag: '🇺🇿', code: 'UZ'),
  _Country(name: 'Venezuela', dialCode: '+58', flag: '🇻🇪', code: 'VE'),
  _Country(name: 'Vietnam', dialCode: '+84', flag: '🇻🇳', code: 'VN'),
  _Country(name: 'Vanuatu', dialCode: '+678', flag: '🇻🇺', code: 'VU'),
  _Country(name: 'Samoa', dialCode: '+685', flag: '🇼🇸', code: 'WS'),
  _Country(name: 'Yemen', dialCode: '+967', flag: '🇾🇪', code: 'YE'),
  _Country(name: 'South Africa', dialCode: '+27', flag: '🇿🇦', code: 'ZA'),
  _Country(name: 'Zambia', dialCode: '+260', flag: '🇿🇲', code: 'ZM'),
  _Country(name: 'Zimbabwe', dialCode: '+263', flag: '🇿🇼', code: 'ZW'),
];
