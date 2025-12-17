import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InternationalNoticePage extends StatelessWidget {
  const InternationalNoticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'International Notice of Waiver and Limitation of Liability',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.1),
        iconTheme: const IconThemeData(color: Color(0xFF2C3E50)),
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.all(24),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'International Notice of Waiver and Limitation of Liability',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2C3E50),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'iKalypso Pty Ltd (Australia) and iKalypso Ltd (United Kingdom)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A90E2),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'International Pre-Diagnostic Light-Vehicle Service',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 24),
              Text(
                'Effective Date: 10/10/2025',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Issued by: iKalypso Pty Ltd (Australia) – ACN. 641 293 192',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'iKalypso Ltd (United Kingdom) – Company No. 15294006',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Collectively referred to as "iKalypso", operating internationally as a private company limited by shares.',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 32),
              _NoticeSection(
                title: '1 Purpose and International Scope',
                content: 'This International Notice of Waiver and Limitation of Liability ("Notice") governs all access to and use of the digital platforms, applications, diagnostic interfaces, and related services ("the Service") operated by iKalypso.\n\n'
                    'The Service provides non-certified, preliminary diagnostic interpretations concerning the operational condition of light motor vehicles and is supplied solely for informational and advisory purposes.\n\n'
                    'The Service is not, and must not be construed as, a statutory inspection, conformity evaluation, type-approval, or government-recognised certification in any jurisdiction.\n\n'
                    'This Notice applies worldwide and binds all users and entities who access or use the Service, irrespective of nationality, residence, or place of access.',
              ),
              _NoticeSection(
                title: '2 Regulatory Standing and International Recognition',
                content: 'All information, analyses, and outputs generated by the Service are non-authoritative, non-binding, and not recognised by any governmental, statutory, or international body, including but not limited to:\n\n'
                    '• Regulations of the United Nations Economic Commission for Europe (UNECE);\n'
                    '• European Union harmonised directives on vehicle, safety, and emissions compliance;\n'
                    '• Standards of the International Organization for Standardization (ISO) and the Society of Automotive Engineers (SAE);\n'
                    '• Federal, State, or regional motor-vehicle and environmental authorities; and\n'
                    '• Any other national or international compliance or accreditation agency.\n\n'
                    'No reading, report, or data produced by the Service constitutes or substitutes an official inspection, certification, or legally recognised diagnostic finding under any law.',
              ),
              _NoticeSection(
                title: '3 Nature of Information and Limitations of Use',
                content: 'All data and interpretations supplied by the Service are provided "as is" and "as available."\n\n'
                    'iKalypso Pty Ltd and iKalypso Ltd make no representation or warranty, express or implied, regarding accuracy, reliability, completeness, merchantability, or suitability for any particular purpose.\n\n'
                    'The Service does not ensure conformity with any technical or regulatory requirement, nor guarantee acceptance by any governmental or independent authority.\n\n'
                    'Users must obtain confirmation from authorised or certified professionals before relying upon any results for operational, commercial, or regulatory purposes.',
              ),
              _NoticeSection(
                title: '4 User Responsibilities and Assumption of Risk',
                content: 'By accessing or using the Service, each user irrevocably:\n\n'
                    '• Acknowledges that the Service is purely informational and advisory;\n'
                    '• Agrees to obtain professional verification before acting on any result;\n'
                    '• Assumes all risks associated with reliance on the Service; and\n'
                    '• Releases and indemnifies iKalypso from any claim, cost, or liability arising from such use.\n\n'
                    'Users consent to the international transmission and processing of data in compliance with applicable privacy and data-protection legislation, including the Australian Privacy Act 1988 (Cth), the UK Data Protection Act 2018, the EU GDPR, and comparable frameworks in other territories.',
              ),
              _NoticeSection(
                title: '5 Limitation of Liability',
                content: 'To the fullest extent permitted by law, iKalypso Pty Ltd, iKalypso Ltd, and their respective directors, officers, employees, agents, and affiliates:\n\n'
                    '• Disclaim all liability (contractual, tortious, statutory, or otherwise) for any loss, damage, cost, or consequence arising from use of or reliance upon the Service;\n'
                    '• Exclude all implied warranties of quality, accuracy, or fitness for purpose;\n'
                    '• Deny any duty of care to users or third parties; and\n'
                    '• Accept no responsibility for the interpretation, acceptance, or recognition of any diagnostic data by regulatory bodies, insurers, or third parties.\n\n'
                    'Where exclusion is restricted by law, total aggregate liability shall not exceed the lesser of (a) the amount paid by the user for the Service, or (b) the minimum liability required under applicable law.',
              ),
              _NoticeSection(
                title: '6 Preservation of Statutory Rights',
                content: 'Nothing in this Notice excludes or limits rights that cannot lawfully be excluded under applicable consumer-protection, fair-trading, or product-liability laws.\n\n'
                    'Each clause shall be interpreted to achieve the greatest permissible limitation consistent with enforceability in all jurisdictions.',
              ),
              _NoticeSection(
                title: '7 Governing Law and International Jurisdiction',
                content: 'This Notice shall be governed and construed according to the laws of the Commonwealth of Australia and the laws of England and Wales, including relevant consumer-protection and data-protection legislation.\n\n'
                    'Where required, general principles of international private law shall be applied to preserve global enforceability.\n\n'
                    'For disputes not subject to mandatory local consumer jurisdiction, users agree to the non-exclusive jurisdiction of competent courts in Sydney, New South Wales (Australia) and London, England (United Kingdom), at iKalypso\'s discretion.',
              ),
              _NoticeSection(
                title: '8 International Validity and Severability',
                content: 'This Notice is intended to have international effect and to be enforceable across all major legal systems, including Common Law, Civil Law, and mixed jurisdictions.\n\n'
                    'If any clause or part thereof is deemed unenforceable, it shall be modified or severed to the minimum extent necessary, and the remaining provisions shall remain fully effective worldwide.',
              ),
              _NoticeSection(
                title: '9 Acceptance',
                content: 'Accessing, browsing, or using any portion of the Service constitutes full and irrevocable acceptance of this Notice and its international application.\n\n'
                    'Users who do not accept these terms must discontinue use immediately.\n\n'
                    'Continued access signifies ongoing agreement to the terms as published or amended by iKalypso Pty Ltd and iKalypso Ltd.',
              ),
              _NoticeSection(
                title: '10 Issuing Entities',
                content: 'iKalypso Pty Ltd (Australia) – Proprietary Limited Company incorporated under the Corporations Act 2001 (Cth), ACN 641 293 192\n'
                    'Registered Office: Australia – NBMS Building G, 49, 49 Frenchs Forest Road\n'
                    'Frenchs Forest, Sydney NSW 2086\n'
                    'Australia (AU)\n\n'
                    'iKalypso Ltd (United Kingdom) – Private Limited Company incorporated under the Companies Act 2006 (UK), Company No. 15294006\n'
                    'Registered Office: United Kingdom Suite 1477,182-184 High Street North East Ham London E6 2JA United Kingdom ( UK )\n\n'
                    'Collectively trading and operating internationally as iKalypso — an International Private Company Limited by Shares.',
              ),
              _NoticeSection(
                title: '11 Contact',
                content: 'Registered Offices:\n'
                    'Australia – NBMS Building G, 49, 49 Frenchs Forest Road\n'
                    'Frenchs Forest, Sydney NSW 2086\n'
                    'Australia (AU)\n\n'
                    'United Kingdom Suite 1477,182-184 High Street North East Ham London E6 2JA United Kingdom ( UK )\n\n'
                    'General Contact: www.iKalypso.com / autoexpert@iKalypso.com\n'
                    'Date of Last Revision: 10/10/2025',
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoticeSection extends StatelessWidget {
  final String title;
  final String content;

  const _NoticeSection({
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Color(0xFF4A5568),
            ),
          ),
        ],
      ),
    );
  }
}
