/// Legal text shown on the Terms & Conditions acceptance screen.
///
/// Bump [termsVersion] whenever the Terms or Privacy Policy change materially:
/// users who accepted an older version will be asked to accept again.
library;

const String termsVersion = '2026-12-04';

const String termsTitle = 'DEVI TAMIL APP\nTERMS & CONDITIONS OF SERVICES';

const String termsMeta =
    'Effective Date: 4th December 2026\n'
    'Last Update: 4th December 2026\n'
    'Operator: Macvel Software Solutions Pvt. Ltd, Sivakasi, Tamil Nadu, India';

const String termsTamilNoteTitle = 'குறிப்பு (பெற்றோர் மற்றும் பயனர்களுக்காக)';

const String termsTamilNote =
    'DEVI TAMIL APP என்பது தமிழ் மொழியைக் கற்றுக்கொள்ள அனைத்து வயதினருக்காகவும் '
    'உருவாக்கப்பட்ட கல்விச் செயலியாகும். இந்தச் செயலியைப் பயன்படுத்துவதற்குக் '
    'குறிப்பிட்ட வயது வரம்பு எதுவும் இல்லை.\n\n'
    '18 வயது அல்லது அதற்கு மேற்பட்டவர்கள் தங்களின் கணக்கைத் தாங்களே உருவாக்கி '
    'நிர்வகிக்கலாம். 18 வயதிற்குட்பட்ட குழந்தைகளுக்கான கணக்கை அவர்களின் பெற்றோர் '
    'அல்லது சட்டப்பூர்வ பாதுகாவலர் உருவாக்கி நிர்வகிக்க வேண்டும். குழந்தைகளின் '
    'பயன்பாட்டிற்குத் தேவையான மேற்பார்வையைப் பெற்றோர் அல்லது பாதுகாவலர் வழங்க வேண்டும்.\n\n'
    'இந்தச் செயலியில் உள்ள எங்களால் உருவாக்கப்பட்ட பாடங்கள், படங்கள், ஒலிப்பதிவுகள், '
    'காணொளிகள், வடிவமைப்புகள் மற்றும் பிற உள்ளடக்கங்கள் Macvel Software Solutions '
    'Private Limited அல்லது அதன் உரிமம் வழங்குநர்களுக்குச் சொந்தமானவை. இவை தனிப்பட்ட, '
    'வணிக நோக்கமற்ற கல்விப் பயன்பாட்டிற்காக மட்டுமே வழங்கப்படுகின்றன.\n\n'
    'உங்கள் தகவல்கள் எவ்வாறு சேகரிக்கப்படுகின்றன, பயன்படுத்தப்படுகின்றன மற்றும் '
    'பாதுகாக்கப்படுகின்றன என்பதை அறிய எங்களின் தனியான Privacy Policy-ஐப் படிக்கவும்.';

class LegalSection {
  final String heading;
  final String body;
  const LegalSection(this.heading, this.body);
}

const List<LegalSection> termsSections = [
  LegalSection('1. Binding Agreement & Acceptance', '''
1.1 Agreement
These Terms and Conditions ("Terms") constitute a legally binding agreement between you ("User", "you", or "your") and Macvel Software Solutions Private Limited ("Company", "we", "us", or "our"), governing your access to and use of the DEVI TAMIL APP mobile application, including its Android and iOS versions, website, web platform, and associated educational services (collectively referred to as the "App").

1.2 Acceptance of Terms
By downloading, installing, registering for, accessing, or using the App, you acknowledge that you have read and understood these Terms and agree to comply with them and the Company's Privacy Policy. If you do not agree with these Terms, you must immediately cease all use of the App and uninstall it from your devices. Where an account is created for a minor, the parent or legal guardian creating and managing that account must review and accept these Terms on behalf of the minor.

1.3 International Availability
The App may be made available for download and use by individuals residing in different countries and territories through supported application distribution platforms, including Google Play Store. The App is operated by Macvel Software Solutions Private Limited from India. Your use of the App may also be subject to mandatory laws and regulations applicable in the country or territory where you reside or access the App. Nothing in these Terms is intended to exclude or restrict any legal right or protection that cannot lawfully be excluded or restricted under applicable law.'''),
  LegalSection('2. Eligibility, Age Classification & Parental Responsibility', '''
2.1 Universal Educational Scope
The App is designed as an educational platform for individuals of all age groups who wish to learn Tamil letters, vocabulary, grammar, reading, writing, and other related aspects of the Tamil language. There is no specific age restriction for learning through the App.

2.2 Adult Users (18 Years and Above)
Individuals aged 18 years or above may independently create, register, manage, and operate their own accounts and shall be responsible for their activities and compliance with these Terms.

2.3 Minor Users (Under 18 Years)
For users below 18 years of age, the account must be created and managed by their parent or legal guardian, who must be at least 18 years of age. The parent or legal guardian must accept these Terms on behalf of the minor and provide the supervision reasonably necessary for the minor's use of the App.

2.4 Parental Consent and Applicable Laws
Where the collection or processing of a minor's personal information requires parental or guardian consent under the applicable laws of the user's country or territory, such consent must be obtained in the manner required by those laws. The Company will apply the child-protection and parental-consent requirements applicable to its services and processing activities.'''),
  LegalSection('3. Account Registration, Security & User Responsibilities', '''
3.1 Accurate Information
You agree to provide accurate, current, and complete information during account registration and to update such information whenever necessary to keep it accurate.

3.2 Account Security
You are responsible for maintaining the confidentiality of your login credentials, including usernames, passwords, and authentication details, and for taking reasonable steps to prevent unauthorised access to your account.

3.3 Unauthorised Account Use
You must promptly notify the Company at macvelsoftwaresolution@gmail.com if you become aware of any unauthorised access to or use of your account or any suspected security breach. The Company shall not be responsible for losses arising from unauthorised access to the extent such losses result from your failure to take reasonable steps to protect your account, subject to applicable law.

3.4 Account Deletion
You may discontinue using the App and request deletion of your account in accordance with the procedures explained in the Privacy Policy. Certain information may be retained where required or permitted by applicable law.'''),
  LegalSection('4. Licence to Use the App & Restrictions', '''
4.1 Limited Licence
Subject to your compliance with these Terms, the Company grants you a personal, limited, non-exclusive, non-transferable, non-sub-licensable, and revocable licence to access and use the App solely for personal, non-commercial educational purposes.

4.2 Prohibited Activities
You agree that you shall not, directly or indirectly:
• Copy, reproduce, modify, sell, rent, lease, redistribute, commercially exploit, or publicly display the App's proprietary lessons, illustrations, mascots, audio recordings, videos, characters, software, or other protected content without prior written permission from the Company.
• Reverse-engineer, decompile, disassemble, or attempt to extract the source code of the App, except to the extent such restriction is prohibited by applicable law.
• Scrape, extract, or collect App content or data through automated tools, bots, or unauthorised methods.
• Use the App's content, materials, or services to train, develop, or improve artificial intelligence or machine-learning models without the Company's prior written permission.
• Interfere with, damage, disrupt, or attempt to gain unauthorised access to the App, its servers, databases, APIs, or security systems.
• Upload, transmit, or distribute viruses, malware, harmful code, or any material intended to disrupt the operation of the App.
• Circumvent or tamper with any security, access-control, or digital rights management features of the App.
• Use the App for unlawful, fraudulent, harmful, abusive, or otherwise prohibited purposes.'''),
  LegalSection('5. Intellectual Property Rights', '''
5.1 Ownership
All original content and materials made available through the App, including lessons, text, graphics, illustrations, mascots, audio recordings, videos, interactive games, software code, user interface designs, and trademarks, are owned by Macvel Software Solutions Private Limited or its respective licensors and are protected under applicable intellectual property laws, including the Copyright Act, 1957 and the Trade Marks Act, 1999, as applicable.

5.2 Tamil Language and Original Content
The Tamil language, its letters, commonly used words, and works available in the public domain are part of the shared cultural and literary heritage. However, the Company's original compilation, selection, arrangement, educational presentation, lesson structure, graphic designs, software, and original audio-visual materials are protected intellectual property.

5.3 No Transfer of Ownership
Nothing in these Terms transfers ownership of the Company's intellectual property to any user. Any rights not expressly granted under these Terms are reserved by the Company or its licensors.'''),
  LegalSection('6. Educational Purpose & Disclaimer of Warranties', '''
6.1 Educational Purpose
The App is intended to support and supplement Tamil language learning. It is an educational learning tool and does not represent itself as a formal school, college, university, or accredited educational institution unless expressly stated otherwise.

6.2 Service Availability and Accuracy
The Company makes reasonable efforts to maintain the accuracy, quality, and availability of the App and its educational content. However, the Company does not guarantee that all content will always be complete, accurate, uninterrupted, or suitable for every user's individual learning needs.

6.3 Disclaimer
To the maximum extent permitted by applicable law, the App is provided on an "AS IS" and "AS AVAILABLE" basis. The Company does not warrant that the App will always be uninterrupted, error-free, completely secure, or free from harmful components. This clause does not exclude any warranty, right, or protection that cannot lawfully be excluded under applicable law.

6.4 Changes to the App
The Company may update, modify, add, suspend, or discontinue features or content of the App from time to time, subject to applicable law and any obligations arising from paid services.'''),
  LegalSection('7. Limitation of Liability & Indemnification', '''
7.1 Limitation of Liability
To the maximum extent permitted by applicable law, the Company shall not be liable for indirect, incidental, special, or consequential losses arising from the use of, or inability to use, the App, including loss of data, profits, goodwill, or anticipated educational benefits.

7.2 Liability Limit
To the maximum extent permitted by applicable law, the Company's total aggregate liability arising out of or relating to these Terms or the App shall not exceed the amount paid by the relevant user to the Company for access to the App during the twelve (12) months immediately preceding the event giving rise to the claim. If the user has not made any payment during that period, the liability limit shall be subject to applicable law. Nothing in this clause shall exclude or limit liability that cannot legally be excluded or limited, including mandatory consumer rights and remedies.

7.3 User Responsibility and Indemnification
You agree to be responsible for losses, claims, or expenses arising directly from your material breach of these Terms, unlawful conduct, fraud, or infringement of another person's rights. To the extent permitted by applicable law, you agree to indemnify the Company against third-party claims and reasonable costs arising directly from such conduct. A parent or legal guardian shall be responsible for the account they create and manage on behalf of a minor to the extent provided by applicable law. Nothing in this clause imposes liability on a parent or guardian beyond what the law permits.'''),
  LegalSection('8. Suspension, Termination & Account Closure', '''
8.1 Suspension or Termination by the Company
The Company may suspend, restrict, or terminate access to an account or any part of the App where it reasonably believes that the user has materially breached these Terms, engaged in unlawful activity, compromised the security of the App, or created a risk to other users or the Company's systems. Where reasonably practicable and legally permissible, the Company will provide notice of the suspension or termination and an opportunity to address the issue. Immediate action may be taken where necessary to protect users, children, the App, or comply with legal requirements.

8.2 Termination by the User
You may stop using the App at any time and request account closure or deletion through the procedure explained in the Privacy Policy.

8.3 Effect of Termination
Termination of an account does not affect rights, obligations, or liabilities that arose before termination. Any information retained after account closure will be handled in accordance with the Privacy Policy and applicable law.'''),
  LegalSection('9. Modifications to These Terms', '''
9.1 Updates
The Company may modify or update these Terms from time to time to reflect changes in the App, its services, applicable laws, or business operations. The revised version will display an updated effective date or last-updated date.

9.2 Notice of Material Changes
Where changes materially affect users' rights or obligations, the Company will take reasonable steps to notify users through the App, email, or other appropriate communication channels before the changes take effect, where required by applicable law. Where fresh consent is legally required, the Company will obtain such consent in the manner prescribed by applicable law.'''),
  LegalSection('10. Governing Law, Jurisdiction & Dispute Resolution', '''
10.1 Governing Law
These Terms shall be governed by and interpreted in accordance with the laws of India, subject to mandatory laws and consumer protections applicable in the user's country or territory.

10.2 Jurisdiction
Subject to applicable mandatory laws and consumer protection rights, courts having competent jurisdiction in Sivakasi, Tamil Nadu, India, shall have jurisdiction over disputes arising out of or relating to these Terms or the use of the App. Nothing in this clause shall deprive a user of any mandatory right to bring proceedings before a court or authority that has jurisdiction under the applicable laws of the user's country or territory.

10.3 Dispute Resolution
Users are encouraged to contact the Company first to attempt to resolve any concern or dispute amicably. This does not prevent a user from exercising any statutory rights or remedies available under applicable law.'''),
  LegalSection('11. Contact Information', '''
For questions, concerns, notices, or legal inquiries relating to these Terms, please contact:

Macvel Software Solutions Private Limited
Address: 23, Kamarajar Road, Satchiyapuram, Sivakasi, Tamil Nadu 626124, India.
Phone: +91 90806 85175
Email: macvelsoftwaresolution@gmail.com

For information about the collection, use, storage, sharing, and protection of personal information, please refer to the separate DEVI TAMIL APP Privacy Policy.'''),
];

/// TODO: replace with the full DEVI TAMIL APP Privacy Policy text.
const List<LegalSection> privacySections = [
  LegalSection('Privacy Policy', '''
The full DEVI TAMIL APP Privacy Policy explains how your personal information is collected, used, stored, shared, and protected.

For any privacy questions or to request account deletion, please contact:

Macvel Software Solutions Private Limited
Address: 23, Kamarajar Road, Satchiyapuram, Sivakasi, Tamil Nadu 626124, India.
Phone: +91 90806 85175
Email: macvelsoftwaresolution@gmail.com'''),
];
