import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/const/app_assets.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_links.dart';
import '../core/const/app_typography.dart';
import '../core/theme/app_accent.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/error_handler.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/modern_card.dart';

/// About the app: what it is, how it works, who made it, and where to get
/// help, rate it or read the fine print.
class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  /// Widest the content grows; beyond this it is centred.
  static const double _maxWidth = 720;

  /// From this width the team cards sit side by side.
  static const double _wideWidth = 560;

  // Looked up once; the real installed version rather than a hardcoded one
  // that would go stale on every release.
  late final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();

  Future<void> _open(String address) async {
    final l10n = AppLocalizations.of(context)!;
    AppHaptics.lightImpact();
    try {
      final opened = await launchUrl(Uri.parse(address),
          mode: LaunchMode.externalApplication);
      if (!opened && mounted) {
        ErrorHandler.showErrorSnackBar(context, l10n.couldNotLaunchUrl);
      }
    } catch (_) {
      if (mounted) {
        ErrorHandler.showErrorSnackBar(context, l10n.couldNotLaunchUrl);
      }
    }
  }

  /// Opens the listing in the Play Store app when it is installed, and on
  /// the web otherwise.
  Future<void> _rate() async {
    final inStoreApp = await canLaunchUrl(Uri.parse(AppLinks.playStoreAppUri));
    if (!mounted) return;
    await _open(inStoreApp ? AppLinks.playStoreAppUri : AppLinks.playStoreWebUrl);
  }

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context)!;
    AppHaptics.lightImpact();
    try {
      await SharePlus.instance.share(
          ShareParams(text: l10n.aboutShareText(AppLinks.playStoreWebUrl)));
    } catch (_) {
      if (mounted) {
        ErrorHandler.showErrorSnackBar(context, l10n.couldNotLaunchUrl);
      }
    }
  }

  Future<void> _copyVersion(String version) async {
    final l10n = AppLocalizations.of(context)!;
    AppHaptics.selectionClick();
    await Clipboard.setData(ClipboardData(text: version));
    if (mounted) {
      ErrorHandler.showSuccessSnackBar(context, l10n.aboutVersionCopied);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const gap = SizedBox(height: AppDimensions.spacingStandard);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: l10n.aboutApp,
            centerTitle: true,
            leading: const GlassBackButton(),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxWidth),
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.paddingStandard),
                  child: LayoutBuilder(
                    builder: (context, constraints) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Hero(
                          packageInfo: _packageInfo,
                          onCopyVersion: _copyVersion,
                        ),
                        gap,
                        _QuickActions(actions: [
                          _Action(Icons.star_rounded, l10n.aboutRate, _rate),
                          _Action(Icons.ios_share_rounded, l10n.aboutShare,
                              _share),
                          _Action(Icons.code_rounded, l10n.aboutSource,
                              () => _open(AppLinks.githubRepo)),
                          _Action(Icons.forum_outlined, l10n.aboutSupport,
                              () => _open(AppLinks.telegramSupport)),
                        ]),
                        const _SectionTitle(_Section.howItWorks),
                        _HowItWorks(steps: [
                          _Step(Icons.notifications_active_rounded,
                              l10n.howItWorksTitle1, l10n.howItWorksDesc1),
                          _Step(Icons.psychology_rounded,
                              l10n.howItWorksTitle2, l10n.howItWorksDesc2),
                          _Step(Icons.sync_rounded, l10n.howItWorksTitle3,
                              l10n.howItWorksDesc3),
                          _Step(Icons.security_rounded, l10n.howItWorksTitle4,
                              l10n.howItWorksDesc4),
                        ]),
                        const _SectionTitle(_Section.team),
                        _Team(
                          sideBySide: constraints.maxWidth >= _wideWidth,
                          members: [
                            _Member('SthrKaran', l10n.leadDesigner, 'SK'),
                            _Member('nilshaaa', l10n.developer, 'N'),
                          ],
                        ),
                        const _SectionTitle(_Section.legal),
                        _LinkGroup(links: [
                          _Link(
                            Icons.shield_outlined,
                            l10n.privacyPolicy,
                            l10n.privacyPolicyDesc,
                            () => _open(AppLinks.privacyPolicy),
                            external: true,
                          ),
                          _Link(
                            Icons.article_outlined,
                            l10n.licenses,
                            l10n.licensesDesc,
                            () => showLicensePage(
                              context: context,
                              applicationName: l10n.appNameShort,
                            ),
                          ),
                        ]),
                        const SizedBox(height: AppDimensions.paddingXLarge),
                        _Footer(lines: [l10n.madeWithLove, l10n.developedBy]),
                        const SizedBox(height: AppDimensions.paddingLarge),
                      ],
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

/// The identity block: logo, name, tagline, the installed version and the
/// three things the app promises.
class _Hero extends StatelessWidget {
  final Future<PackageInfo> packageInfo;
  final ValueChanged<String> onCopyVersion;

  const _Hero({required this.packageInfo, required this.onCopyVersion});

  /// The launcher icon's background colour.
  static const Color _logoPlate = Color(0xFF0D1311);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accent = AppAccent.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return Container(
      padding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingXStandard,
          AppDimensions.paddingLarge,
          AppDimensions.paddingXStandard,
          AppDimensions.paddingXStandard),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusLarge),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [
                  AppColors.balanceCardDarkModePositive,
                  AppColors.balanceCardDarkEnd,
                ]
              : const [
                  AppColors.balanceCardLightStart,
                  AppColors.balanceCardLightEnd,
                ],
        ),
        border: Border.all(
          color: isDark
              ? AppColors.balanceCardBorderDarkModePositive
              : AppColors.balanceCardLightBorder,
        ),
      ),
      child: Column(
        children: [
          Hero(
            tag: 'app_logo',
            child: Container(
              width: 84,
              height: 84,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                // The mark is drawn for the app icon's dark plate (it has a
                // matching dark outline), so it sits on that plate in both
                // light and dark mode — the same as the launcher icon.
                color: _logoPlate,
                borderRadius:
                    BorderRadius.circular(AppDimensions.borderRadiusMinLarge),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: SvgPicture.asset(SvgAppIcons.darkLogoIconSplash,
                  fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: AppDimensions.spacingStandard),
          Text(
            l10n.appNameShort,
            style: GoogleFonts.dmSans(
              fontSize: AppTypography.fontSizeXLarge,
              fontWeight: AppTypography.fontWeightBlack,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.appTagline,
            textAlign: TextAlign.center,
            style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall, color: muted),
          ),
          const SizedBox(height: AppDimensions.spacingMedium),
          FutureBuilder<PackageInfo>(
            future: packageInfo,
            builder: (context, snapshot) {
              final info = snapshot.data;
              final version =
                  info == null ? '' : '${info.version}+${info.buildNumber}';
              // Space is held while loading so the card doesn't jump.
              return AnimatedOpacity(
                opacity: info == null ? 0 : 1,
                duration: const Duration(milliseconds: 200),
                child: Material(
                  color: accent.withValues(alpha: 0.12),
                  shape: const StadiumBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: info == null ? null : () => onCopyVersion(version),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              '${l10n.aboutVersion} $version',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.dmSans(
                                fontSize: AppTypography.fontSizeXSmall,
                                fontWeight: AppTypography.fontWeightBold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(Icons.copy_rounded, size: 12, color: muted),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppDimensions.spacingStandard),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              _Promise(Icons.phonelink_lock_rounded, l10n.introTrustOffline),
              _Promise(Icons.cloud_off_rounded, l10n.introTrustPrivate),
              _Promise(Icons.code_rounded, l10n.openSource),
            ],
          ),
        ],
      ),
    );
  }
}

class _Promise extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Promise(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusFull),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppAccent.of(context)),
          const SizedBox(width: 6),
          // Flexible so a long translation is cut short on a narrow
          // screen instead of overflowing the chip.
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.dmSans(
                fontSize: 11,
                fontWeight: AppTypography.fontWeightSemiBold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Action {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _Action(this.icon, this.label, this.onTap);
}

/// The four things people come here to do, as equal buttons in one row.
class _QuickActions extends StatelessWidget {
  final List<_Action> actions;

  const _QuickActions({required this.actions});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(AppDimensions.borderRadiusRegular);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < actions.length; i++) ...[
          if (i > 0) const SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Material(
              color: isDark
                  ? AppColors.balanceCardDarkModePositive
                  : AppColors.balanceCardLightModePositive,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: BorderSide(
                  color: theme.colorScheme.primary.withValues(alpha: 0.15),
                  width: 1.4,
                ),
              ),
              child: InkWell(
                borderRadius: radius,
                onTap: actions[i].onTap,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(actions[i].icon,
                          size: 22, color: AppAccent.of(context)),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          actions[i].label,
                          maxLines: 1,
                          style: GoogleFonts.dmSans(
                            fontSize: AppTypography.fontSizeXSmall,
                            fontWeight: AppTypography.fontWeightBold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

enum _Section { howItWorks, team, legal }

class _SectionTitle extends StatelessWidget {
  final _Section section;

  const _SectionTitle(this.section);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = switch (section) {
      _Section.howItWorks => l10n.howAspendWorks,
      _Section.team => l10n.developerDesigner,
      _Section.legal => l10n.supportLegal,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, AppDimensions.paddingLarge + 4, 4,
          AppDimensions.spacingMedium),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.dmSans(
          fontSize: 11,
          fontWeight: AppTypography.fontWeightExtraBold,
          letterSpacing: 1.4,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}

class _Step {
  final IconData icon;
  final String title;
  final String description;

  const _Step(this.icon, this.title, this.description);
}

/// The detection pipeline as a timeline: each step is a node on a line
/// running down the card, so the order reads at a glance.
class _HowItWorks extends StatelessWidget {
  final List<_Step> steps;

  const _HowItWorks({required this.steps});

  static const double _node = 36;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = AppAccent.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return ModernCard(
      padding: const EdgeInsets.all(AppDimensions.paddingXStandard),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Column(
                    children: [
                      Container(
                        width: _node,
                        height: _node,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(steps[i].icon, size: 18, color: accent),
                      ),
                      // The connector to the next step; none after the last.
                      if (i < steps.length - 1)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            color: accent.withValues(alpha: 0.2),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: AppDimensions.spacingStandard),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 6,
                          bottom: i < steps.length - 1
                              ? AppDimensions.spacingStandard
                              : 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            steps[i].title,
                            style: GoogleFonts.dmSans(
                              fontSize: AppTypography.fontSizeSmall,
                              fontWeight: AppTypography.fontWeightBold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            steps[i].description,
                            style: GoogleFonts.dmSans(
                              fontSize: AppTypography.fontSizeXSmall,
                              height: 1.45,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Member {
  final String name;
  final String role;
  final String initials;

  const _Member(this.name, this.role, this.initials);
}

class _Team extends StatelessWidget {
  final List<_Member> members;
  final bool sideBySide;

  const _Team({required this.members, required this.sideBySide});

  @override
  Widget build(BuildContext context) {
    final cards = [for (final m in members) _MemberCard(member: m)];
    if (!sideBySide) {
      return Column(
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            if (i > 0) const SizedBox(height: AppDimensions.spacingSmall),
            cards[i],
          ],
        ],
      );
    }
    return Row(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(width: AppDimensions.spacingMedium),
          Expanded(child: cards[i]),
        ],
      ],
    );
  }
}

class _MemberCard extends StatelessWidget {
  final _Member member;

  const _MemberCard({required this.member});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = AppAccent.of(context);

    return ModernCard(
      borderRadius: AppDimensions.borderRadiusMedium,
      padding: const EdgeInsets.all(AppDimensions.paddingStandard - 2),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(color: accent.withValues(alpha: 0.4)),
            ),
            child: Text(
              member.initials,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall,
                fontWeight: AppTypography.fontWeightExtraBold,
              ),
            ),
          ),
          const SizedBox(width: AppDimensions.spacingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeMedium,
                    fontWeight: AppTypography.fontWeightBold,
                  ),
                ),
                Text(
                  member.role,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeXSmall,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Link {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  /// True when the link leaves the app, which changes its trailing icon.
  final bool external;

  const _Link(this.icon, this.title, this.subtitle, this.onTap,
      {this.external = false});
}

/// Related links grouped in one card, separated by hairlines.
class _LinkGroup extends StatelessWidget {
  final List<_Link> links;

  const _LinkGroup({required this.links});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurface.withValues(alpha: 0.6);

    return ModernCard(
      padding: EdgeInsets.zero,
      borderRadius: AppDimensions.borderRadiusMedium,
      // A Material inside the card gives the rows a surface for their ink.
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (var i = 0; i < links.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  indent: 56,
                  color: theme.dividerColor.withValues(alpha: 0.1),
                ),
              ListTile(
                onTap: () {
                  AppHaptics.lightImpact();
                  links[i].onTap();
                },
                leading: Icon(links[i].icon, color: AppAccent.of(context)),
                title: Text(
                  links[i].title,
                  style: GoogleFonts.dmSans(
                    fontSize: AppTypography.fontSizeSmall,
                    fontWeight: AppTypography.fontWeightBold,
                  ),
                ),
                subtitle: Text(
                  links[i].subtitle,
                  style: GoogleFonts.dmSans(
                      fontSize: AppTypography.fontSizeXSmall, color: muted),
                ),
                trailing: Icon(
                  links[i].external
                      ? Icons.open_in_new_rounded
                      : Icons.chevron_right_rounded,
                  size: 18,
                  color: muted,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  final List<String> lines;

  const _Footer({required this.lines});

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Column(
      children: [
        for (var i = 0; i < lines.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              lines[i],
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: i == 0 ? 13 : 11,
                color: onSurface.withValues(alpha: i == 0 ? 0.5 : 0.35),
              ),
            ),
          ),
      ],
    );
  }
}
