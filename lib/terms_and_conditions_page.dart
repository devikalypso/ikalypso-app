import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TermsAndConditionsPage extends StatelessWidget {
  const TermsAndConditionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'Terms and Conditions',
          style: TextStyle(
            fontSize: 20,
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
                'International Terms and Conditions of Service',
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
                'Comprehensive Conditions Governing Automotive, Diagnostic, Advisory, Fleet, and Associated Technical Services Worldwide',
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
                'Issued by: iKalypso Pty Ltd (Australia) – ACN. 641 293 192 – Registered under the Corporations Act 2001 (Cth), Australia',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'iKalypso Ltd (United Kingdom) – Company No. 15294006 - Registered under the Companies Act 2006 (UK)',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 32),
              _TermsSection(
                title: '1 Interpretation and Definitions',
                content: '1.1 In these Terms, unless the context otherwise requires:\n'
                    '"Agreement" means these Terms and Conditions of Service together with any schedules, annexes, or policies expressly incorporated herein.\n'
                    '"User" means any individual or entity accessing, purchasing, subscribing to, or engaging with the Services.\n'
                    '"Services" include all diagnostic, technical, repair, advisory, coordination, fleet-management, parts-advisory, or associated software functions offered or facilitated by iKalypso.\n'
                    '"Third Party Provider" refers to any independent mechanic, supplier, vendor, or service partner introduced or coordinated by iKalypso.\n'
                    '"Website" means any digital platform operated by iKalypso, including but not limited to portals, applications, and data interfaces.\n'
                    '"Confidential Information" means all non-public technical, financial, or commercial information disclosed in connection with the Services.\n\n'
                    '1.2 Headings are for convenience only and do not affect interpretation.\n'
                    '1.3 References to statutes include any amendments, consolidations, or re-enactments thereof.',
              ),
              _TermsSection(
                title: '2 Acceptance and Binding Effect',
                content: '2.1 Accessing or using any part of the Services constitutes full and irrevocable acceptance of these Terms.\n'
                    '2.2 These Terms prevail over any prior proposals, correspondence, or representations unless expressly superseded by written agreement executed by authorised officers of iKalypso.\n'
                    '2.3 Users warrant that they have authority to enter this Agreement and, where acting on behalf of an organisation, to bind that organisation accordingly.',
              ),
              _TermsSection(
                title: '3 Scope of Services',
                content: '3.1 iKalypso provides an integrated suite of automotive and technology-based services, including but not limited to:\n'
                    '• Pre-diagnostic testing and analysis of light vehicles and commercial fleets via electronic, telematic, or physical means;\n'
                    '• On-site or remote mechanical repairs, servicing, component replacement, and fault correction performed directly or through authorised contractors;\n'
                    '• Fleet-management programs incorporating maintenance scheduling, compliance tracking, telematics data, and performance analytics;\n'
                    '• Advisory and coordination services connecting Users to qualified mechanics, showrooms, parts suppliers, or buyers;\n'
                    '• Parts-identification and sourcing assistance, including third-party links for purchasing components selected by the User;\n'
                    '• Vehicle acquisition, brokerage, or resale recommendations, including introductions to dealerships, showrooms, or auction platforms;\n'
                    '• Minor triage activities such as tyre replacement and alignment, brake pad installation, electronic component resetting, or comparable non-structural services;\n'
                    '• Provision of software interfaces, APIs, or mobile applications for diagnostic, reporting, and data-management purposes.\n\n'
                    '3.2 Unless expressly stated in writing, all activities beyond iKalypso\'s direct control are coordinated through Third-Party Providers who act as independent contractors and not as agents or employees of iKalypso.',
              ),
              _TermsSection(
                title: '4 Nature of Engagement',
                content: '4.1 iKalypso may act as:\n'
                    '(a) a principal service provider where licensed to perform mechanical or diagnostic work;\n'
                    '(b) a coordinator or intermediary arranging services through Third-Party Providers; or\n'
                    '(c) a technology platform facilitating communication and data exchange between Users and external vendors.\n\n'
                    '4.2 Where Third-Party Providers are engaged, Users acknowledge that:\n'
                    '• Contracts for supply or repair exist directly between the User and the Third Party Provider;\n'
                    '• iKalypso bears no responsibility for workmanship, timeliness, quality, or regulatory compliance of the Third Party Provider; and\n'
                    '• Any guarantees, warranties, or representations are those of the Third Party Provider alone.\n\n'
                    '4.3 iKalypso exercises reasonable diligence in selecting reputable partners but provides no assurance that any provider, showroom, or part vendor will meet a particular outcome or performance standard.',
              ),
              _TermsSection(
                title: '5 Pre-Diagnostic, Advisory, and Informational Nature',
                content: '5.1 All diagnostic outputs, readings, or interpretations supplied by the Service are preliminary and informational.\n'
                    '5.2 They are not substitutes for certified inspections, manufacturer-authorised servicing, or statutory roadworthiness examinations.\n'
                    '5.3 Users must seek confirmation from licensed professionals before relying upon diagnostic data for compliance, safety, or operational decisions.\n'
                    '5.4 Use of such information is entirely at the User\'s discretion and risk.',
              ),
              _TermsSection(
                title: '6 Parts and Product Recommendations',
                content: '6.1 Any part, product, or accessory recommended through iKalypso is based on available data and user-provided information.\n'
                    '6.2 iKalypso does not manufacture, stock, or guarantee any third-party product and does not warrant compatibility, availability, or quality.\n'
                    '6.3 Transactions concluded via external links constitute direct dealings between the User and the seller.\n'
                    '6.4 All risks relating to purchase, shipping, warranty, and installation of parts remain solely with the User.',
              ),
              _TermsSection(
                title: '7 Fleet and Commercial Operations',
                content: '7.1 For fleet clients, iKalypso provides coordination, data aggregation, and analytic services designed to improve preventive maintenance and operational efficiency.\n'
                    '7.2 All data and recommendations are provided in good faith, but iKalypso makes no representation that adherence will ensure safety, regulatory compliance, or cost reduction.\n'
                    '7.3 Fleet operators remain solely responsible for ensuring vehicles meet legal inspection and safety standards.',
              ),
              _TermsSection(
                title: '8 User Responsibilities',
                content: '8.1 The User shall:\n'
                    '(a) Provide accurate and current information about vehicles and operations;\n'
                    '(b) Ensure lawful ownership or authority to authorise servicing;\n'
                    '(c) Maintain insurance coverage sufficient to protect against risks associated with service performance;\n'
                    '(d) Comply with all instructions, laws, and safety requirements relevant to vehicle servicing.\n\n'
                    '8.2 The User must not:\n'
                    '• Misuse, reverse engineer, or interfere with iKalypso\'s platforms;\n'
                    '• Introduce malware or attempt unauthorised access;\n'
                    '• Represent iKalypso\'s advice as certified inspection results.',
              ),
              _TermsSection(
                title: '9 Fees, Payment, and Refund Policy',
                content: '9.1 Fees for Services are specified at the point of engagement or quotation.\n'
                    '9.2 All fees are exclusive of taxes unless stated otherwise.\n'
                    '9.3 Payment is due upon confirmation of booking or completion of service.\n'
                    '9.4 Refunds are not provided for completed diagnostic or advisory services except as required by applicable consumer law.\n'
                    '9.5 Where a User cancels prior to commencement, iKalypso may deduct administrative or mobilisation costs.\n'
                    '9.6 Third-Party Providers may apply their own pricing and payment conditions; iKalypso is not responsible for their billing or refund processes.',
              ),
              _TermsSection(
                title: '10 Performance and Delivery',
                content: '10.1 iKalypso shall use reasonable skill and care consistent with industry standards.\n'
                    '10.2 Times for delivery or completion are estimates only; delay does not entitle the User to damages or termination unless delay exceeds statutory thresholds.\n'
                    '10.3 Services may be performed in person, remotely, or through digital means depending on availability and jurisdictional compliance.',
              ),
              _TermsSection(
                title: '11 Intellectual Property and Proprietary Rights',
                content: '11.1 All software, algorithms, diagnostic methods, trade names, and materials are and remain the exclusive property of iKalypso.\n'
                    '11.2 Users receive a limited, non-transferable, revocable licence to access and use such materials solely for lawful purposes related to their own vehicles or fleets.\n'
                    '11.3 Reproduction, distribution, modification, or resale of any proprietary content is strictly prohibited without prior written consent.\n'
                    '11.4 Any feedback or suggestions submitted by Users become the property of iKalypso without obligation to compensate or acknowledge authorship.',
              ),
              _TermsSection(
                title: '12 Confidentiality',
                content: '12.1 Both parties agree to maintain confidentiality of non-public information obtained in the course of engagement.\n'
                    '12.2 Disclosure is permitted only where required by law, court order, or regulatory authority.\n'
                    '12.3 These obligations survive termination indefinitely.',
              ),
              _TermsSection(
                title: '13 Privacy and Data Protection',
                content: '13.1 iKalypso processes personal and technical data under:\n'
                    '(a) the Privacy Act 1988 (Cth) and Australian Privacy Principles;\n'
                    '(b) the UK Data Protection Act 2018; and\n'
                    '(c) the EU General Data Protection Regulation (GDPR) where applicable.\n\n'
                    '13.2 Collected data may include vehicle identifiers, diagnostic readings, GPS information, contact details, and service history.\n'
                    '13.3 Data may be transferred and stored internationally; appropriate safeguards are maintained under standard contractual clauses.\n'
                    '13.4 Users consent to processing for service delivery, quality assurance, analytics, and legal compliance.\n'
                    '13.5 Data subjects retain rights of access, correction, and deletion as provided by law.',
              ),
              _TermsSection(
                title: '14 Warranties and Disclaimers',
                content: '14.1 Except as expressly stated, all warranties, conditions, and representations are excluded to the maximum extent permitted by law.\n'
                    '14.2 iKalypso does not warrant that:\n'
                    '• Services will meet every expectation or objective;\n'
                    '• Diagnostic data will be error-free or complete; or\n'
                    '• Any part or provider will be suitable for a particular purpose.\n'
                    '14.3 Users rely on outputs and recommendations entirely at their own discretion.',
              ),
              _TermsSection(
                title: '15 Limitation of Liability',
                content: '15.1 To the fullest extent permitted by law, iKalypso shall not be liable for:\n'
                    '(a) Indirect, consequential, exemplary, or special damages;\n'
                    '(b) Loss of profit, revenue, goodwill, or anticipated savings;\n'
                    '(c) Failure of third-party parts or workmanship; or\n'
                    '(d) Data corruption, system downtime, or unauthorised access.\n\n'
                    '15.2 Total aggregate liability arising out of any claim shall not exceed the lesser of:\n'
                    '(a) the amount paid for the Service giving rise to the claim; or\n'
                    '(b) the minimum liability imposed by mandatory law.\n\n'
                    '15.3 Nothing herein limits liability for death or personal injury caused by negligence, fraud, or wilful misconduct.',
              ),
              _TermsSection(
                title: '16 Indemnity',
                content: 'The User shall indemnify and hold harmless iKalypso, its subsidiaries, directors, employees, and agents from all claims, damages, penalties, and expenses arising from:\n'
                    '(a) breach of these Terms;\n'
                    '(b) negligent or unlawful use of the Services;\n'
                    '(c) infringement of third-party rights; or\n'
                    '(d) interaction with any Third-Party Provider arranged through iKalypso.',
              ),
              _TermsSection(
                title: '17 Third-Party Links and Services',
                content: '17.1 The Website may contain hyperlinks or integrations with external resources.\n'
                    '17.2 iKalypso provides such links for convenience and does not endorse or assume responsibility for their content or performance.\n'
                    '17.3 Use of third-party sites is at the User\'s risk and subject to their respective terms of use.',
              ),
              _TermsSection(
                title: '18 Force Majeure',
                content: '18.1 Neither party shall be liable for failure or delay in performance caused by events beyond reasonable control, including natural disasters, epidemics, cyber incidents, governmental acts, or labour disputes.\n'
                    '18.2 Obligations shall resume as soon as the impediment ceases.',
              ),
              _TermsSection(
                title: '19 Termination and Suspension',
                content: '19.1 iKalypso may suspend or terminate access immediately upon:\n'
                    '(a) breach of these Terms;\n'
                    '(b) fraudulent or unlawful activity; or\n'
                    '(c) legal or regulatory requirement.\n\n'
                    '19.2 Termination does not affect accrued rights or obligations existing at the date of termination.\n'
                    '19.3 Clauses relating to confidentiality, IP, limitation of liability, and governing law survive termination.',
              ),
              _TermsSection(
                title: '20 Compliance and Regulatory Obligations',
                content: '20.1 Users are responsible for ensuring all vehicles serviced or managed comply with relevant road-safety, emissions, and licensing laws in their jurisdiction.\n'
                    '20.2 iKalypso cooperates with regulators and may disclose information to lawful authorities where required.',
              ),
              _TermsSection(
                title: '21 Consumer Law and Statutory Rights',
                content: '21.1 Nothing in this Agreement excludes rights guaranteed by the Australian Consumer Law or equivalent UK consumer statutes.\n'
                    '21.2 Where any term contravenes mandatory consumer protection, it shall be read down to the extent necessary for validity.',
              ),
              _TermsSection(
                title: '22 Governing Law and Jurisdiction',
                content: '22.1 This Agreement is governed by:\n'
                    '(a) the laws of the Commonwealth of Australia and the State of New South Wales; and\n'
                    '(b) the laws of England and Wales for operations conducted from the United Kingdom.\n\n'
                    '22.2 Users submit to the non-exclusive jurisdiction of the courts of Sydney (NSW) and London (England).\n'
                    '22.3 For international disputes, the parties may refer to arbitration under the UNCITRAL Arbitration Rules, seat in London, language English.',
              ),
              _TermsSection(
                title: '23 Severability',
                content: 'If any provision of this Agreement is held invalid, the remaining provisions remain enforceable to the maximum extent permitted.',
              ),
              _TermsSection(
                title: '24 Assignment',
                content: 'iKalypso may assign or subcontract obligations to affiliates or qualified contractors without prior consent provided responsibility remains with iKalypso.\n'
                    'Users may not assign rights or obligations without written approval.',
              ),
              _TermsSection(
                title: '25 Notices',
                content: 'All formal notices shall be in writing and delivered by email or registered mail to the addresses specified below or as otherwise notified in writing.',
              ),
              _TermsSection(
                title: '26 Entire Agreement',
                content: 'This Agreement constitutes the entire understanding between the parties and supersedes all prior communications, proposals, or agreements regarding the Services.',
              ),
              _TermsSection(
                title: '27 Amendments',
                content: 'iKalypso may update these Terms by publishing revisions on its website.\n'
                    'Changes take effect upon publication unless a later effective date is stated.',
              ),
              _TermsSection(
                title: '28 Language',
                content: 'These Terms are executed in English. Translations are for convenience only; the English version prevails in case of inconsistency.',
              ),
              _TermsSection(
                title: '29 Contact Information',
                content: 'iKalypso Pty Ltd (Australia) – ACN 641 293 192\n'
                    'Registered Office: – NBMS Building G, 49 Frenchs Forest Road\n'
                    'Frenchs Forest, Sydney NSW 2086\n\n'
                    'iKalypso Ltd (United Kingdom) – Company No. 15294006\n'
                    'Registered Office: United Kingdom Suite 1477,182-184 High Street North East Ham London E6 2JA United Kingdom ( UK )\n\n'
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

class _TermsSection extends StatelessWidget {
  final String title;
  final String content;

  const _TermsSection({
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
