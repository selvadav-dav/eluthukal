/// Legal text shown on the Terms & Conditions acceptance screen.
///
/// Bump [termsVersion] whenever the Terms or Privacy Policy change materially:
/// users who accepted an older version will be asked to accept again.
library;

// 2026-12-05: acceptance now includes the 18+/parent-guardian confirmation,
// so existing users are asked to accept again.
// 2026-12-12: Privacy Policy 8.2 - accounts unused for 6 months are erased
// automatically, without notice.
const String termsVersion = '2026-12-12';

const String termsTitle = 'DEVI TAMIL APP\nTERMS & CONDITIONS OF SERVICES';

const String termsMeta =
    'Effective Date: 4th December 2026\n'
    'Last Update: 4th December 2026\n'
    'Operator: Macvel Software Solutions Pvt. Ltd, Sivakasi, Tamil Nadu, India';

const String termsTamilNoteTitle = 'சுருக்கம் (பெற்றோர் மற்றும் பயனர்களுக்காக)';

const String termsTamilNote =
    'DEVI TAMIL APP என்பது தமிழ் மொழியைக் கற்றுக்கொள்ள விரும்பும் அனைத்து வயதினருக்கும் '
    'உருவாக்கப்பட்ட கல்விச் செயலியாகும். இந்தச் செயலியைப் பயன்படுத்துவதற்கு '
    'குறிப்பிட்ட வயது வரம்பு எதுவும் இல்லை.\n\n'
    '18 வயது அல்லது அதற்கு மேற்பட்டவர்கள் தங்களது கணக்கைத் தாங்களே உருவாக்கி '
    'நிர்வகிக்கலாம். 18 வயதுக்குட்பட்ட குழந்தைகளுக்கான கணக்கை அவர்களின் பெற்றோர் '
    'அல்லது சட்டப்பூர்வ பாதுகாவலர் உருவாக்கி நிர்வகிக்க வேண்டும். குழந்தைகளின் '
    'பயன்பாட்டிற்கு பெற்றோர் அல்லது பாதுகாவலர் தேவையான மேற்பார்வையை வழங்க வேண்டும்.\n\n'
    'இந்தச் செயலியில் உள்ள எங்களால் உருவாக்கப்பட்ட பாடங்கள், படங்கள், ஒலிப்பதிவுகள், '
    'காணொளிகள், வடிவமைப்புகள் மற்றும் பிற கல்வி உள்ளடக்கங்கள் Macvel Software Solutions '
    'Private Limited அல்லது அதன் உரிமம் வழங்குநர்களுக்குச் சொந்தமானவை. இவை தனிப்பட்ட, '
    'வணிக நோக்கமற்ற கல்விப் பயன்பாட்டிற்காக மட்டுமே வழங்கப்படுகின்றன.\n\n'
    'உங்கள் தகவல்கள் எவ்வாறு சேகரிக்கப்படுகின்றன, பயன்படுத்தப்படுகின்றன மற்றும் '
    'பாதுகாக்கப்படுகின்றன என்பதை அறிய எங்களது தனியான Privacy Policy-ஐப் படிக்கவும்.';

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

const String privacyTitle = 'DEVI TAMIL APP\nPRIVACY POLICY';

const String privacyMeta =
    'Effective Date: 4th December 2026\n'
    'Last Update: 12th December 2026\n'
    'Operator: Macvel Software Solutions Private Limited, Sivakasi, Tamil Nadu, India';

const String privacyTamilNoteTitle = 'சுருக்கம் (பெற்றோர் மற்றும் பயனர்களுக்காக)';

const String privacyTamilNote =
    'DEVI TAMIL APP தமிழ் கற்க விரும்பும் அனைவருக்கும் உருவாக்கப்பட்ட கல்விச் செயலி. '
    'நீங்கள் எங்களிடம் பகிரும் தகவல்களையும், குறிப்பாகக் குழந்தைகளின் தகவல்களையும் '
    'பாதுகாப்பது எங்கள் பொறுப்பு என்று நாங்கள் கருதுகிறோம்.\n\n'
    '• கற்றலுக்குத் தேவையான தகவல்களை மட்டுமே சேகரிக்கிறோம்.\n'
    '• உங்கள் தகவல்களை நாங்கள் விற்பதில்லை.\n'
    '• குழந்தைகளுக்கு விளம்பரம் காட்டுவதில்லை; அவர்களின் நடத்தையைக் கண்காணிப்பதுமில்லை.\n'
    '• 18 வயதுக்குட்பட்டவர்களின் கணக்கிற்குப் பெற்றோர் அல்லது சட்டப்பூர்வப் '
    'பாதுகாவலரின் ஒப்புதல் தேவை.\n'
    '• உங்கள் தகவல்களைப் பார்க்க, திருத்த, நீக்கக் கோர, ஒப்புதலைத் திரும்பப் பெற, '
    'புகார் அளிக்க உங்களுக்கு உரிமை உண்டு. 14-ஆம் பிரிவில் உள்ள முகவரியில் '
    'எங்களைத் தொடர்பு கொள்ளலாம்.\n\n'
    'இந்தச் சுருக்கம் புரிந்துகொள்ள உதவுவதற்காக மட்டுமே. தமிழுக்கும் ஆங்கிலத்துக்கும் '
    'வேறுபாடு இருந்தால், ஆங்கிலக் கொள்கையே செல்லும்.';

const List<LegalSection> privacySections = [
  LegalSection('1. Binding Agreement, Scope & Acceptance', '''
1.1 About this Policy
This Privacy Policy ("Policy") tells you what personal data Macvel Software Solutions Private Limited ("Company", "we", "us" or "our") collects when you use the DEVI TAMIL APP, why we collect it, who gets to see it, how long we keep it, and what you can do about it. It covers the mobile application (Android versions), the website, the web platform and the related educational services (collectively, the "App").

1.2 Terms and this Policy
This Policy is part of the DEVI TAMIL APP Terms & Conditions of Services ("Terms") and must be read along with them. A word defined in the Terms has the same meaning here. If the two documents say different things about how personal data is handled, this Policy applies on that point.
Before proceeding with login or registration, users will be presented with a consent screen containing separate links to this Privacy Policy and the Terms & Conditions. Users can read these documents by accessing the respective links displayed on that consent screen before providing their consent. These documents are made available to users at this stage of the login or registration process.

1.3 Your Acceptance and Consent
By registering for or using the App, you confirm that you have read this Policy. Where the law needs your consent, we ask for it separately and in plain words, and you give it by a clear action such as ticking a box. We do not make your consent to unnecessary data collection a condition for using the App. If you do not agree with this Policy, please stop using the App and ask us to delete your account under Clause 8.
Where an account is created for a minor, the parent or legal guardian reads and accepts this Policy on the minor's behalf, as stated in the Terms.

1.4 Laws That Apply
We follow the Digital Personal Data Protection Act, 2023 and the rules made under it (the "DPDP Law"), the Information Technology Act, 2000, the Information Technology (Reasonable Security Practices and Procedures and Sensitive Personal Data or Information) Rules, 2011 for as long as they remain in force, and the directions issued by CERT-In on cyber incidents. If you use the App from another country, the mandatory privacy and child-protection laws of that country also apply to us to the extent they bind us, as Clause 1.3 of the Terms already says.

1.5 Definition
A. In this Policy, "Personal Data" means any data about an individual who can be identified from or in connection with that data.
B. "Data Principal" means the person the data relates to and, for a child, includes the parent or lawful guardian. "Data Fiduciary" means the person who decides why and how personal data is processed.
C. "Child" means anyone below 18 years of age.
D. "Processing" means anything done with personal data, from collecting and storing it to sharing and erasing it.

1.6 Language
This Policy is available in English and Tamil. The Tamil summary at the top is only a quick guide. If the Tamil and English texts differ, the English text prevails. You may ask us for this notice in English or in Tamil at any time.'''),
  LegalSection('2. Who We Are', '''
2.1 Data Fiduciary
For the purposes of the DPDP Law, Macvel Software Solutions Private Limited, 23, Kamarajar Road, Satchiyapuram, Sivakasi, Tamil Nadu 626124, India, is the Data Fiduciary for the personal data handled through the App. We decide why and how that data is used, and we are answerable for it.'''),
  LegalSection('3. Personal Data We Collect', '''
We collect what the App needs in order to work and to help you learn, and not more than that.

3.1 Account Information
Your name or display name, email address or mobile number, login credentials (a password is stored only in encrypted form), preferred language, and whether the account is an adult account or a parent-managed child account.

3.2 Child Learner Information
For a child's account, the parent or guardian gives us the child's first name or nickname and age group or year of birth. We do not collect the child's full date of birth (DOB) or exact age unless it becomes necessary for a specific purpose and is communicated to the parent or guardian. We do not ask for a child's home address, school name, photograph or location.

3.3 Learning Activity
Which lessons you opened, which letters, words and exercises you completed, your scores, your current level, and the time spent on each lesson. We use this to save your place and to make the next lesson fit you.

3.4 Device and Technical Data
Device model, operating system and version, App version, language settings, IP address, crash reports, error logs and identifiers generated for the App itself.

3.5 Messages to Us
Questions, feedback and complaints you send us, and what we reply.

3.6 Payment Records
At present, the App does not offer any in-app payment facility or paid subscription option. Accordingly, we do not collect or process payment details through the App. If paid features or payment facilities are introduced in the future, this Policy will be updated to explain how payment information is collected and processed, including the role of any payment provider or platform.

3.7 What We Do Not Collect
The App does not collect your precise location, contacts, call logs, messages, biometric data or health data. However, if you sign in using Google Sign-In, we may receive and store the URL of your Google profile photograph, where it is made available through your Google account permissions. This URL may be used to display your profile avatar within the App. We do not independently collect photographs from your device or access your photo gallery.
The microphone is switched on only when you choose a speaking or pronunciation feature, and only while you are using it. Any audio is used for that feature alone, and we need your separate consent to use it for anything else.

3.8 Data from Other Sources
A parent or guardian who opens an account for a child gives us the child's details. If you sign in with a third-party account, we receive only the basic profile details that you allow that provider to share. Where you use Google Sign-In, this may include your name, email address and Google profile photograph URL, depending on the permissions granted. The profile photograph URL may be stored and displayed as your account avatar. We do not access your Google account password.'''),
  LegalSection('4. Why We Use Your Personal Data', '''
4.1 Purposes
We use personal data only for the following purposes:
1. to create your account and confirm who you are;
2. to deliver lessons, track progress and fit the learning to the learner;
3. to answer your questions and deal with your requests and grievances;
4. to process payments and to detect and stop fraud, misuse and security incidents;
5. to test, maintain and improve the App and its content;
6. to send service messages, such as a change in the Terms or in this Policy;
7. to send learning reminders or offers, only if you have agreed and never to a child's account for marketing; and
8. to meet our legal duties and to answer lawful orders from courts and authorities.

4.2 Legal Basis
We process personal data on one of these grounds:
(a) your consent or, for a child, the verifiable consent of the parent or legal guardian;
(b) a legitimate use permitted by the DPDP Law, for example where you voluntarily give us data for a stated purpose and have not told us you object, or where the law requires the processing; or
(c) any other ground the applicable law allows.

4.3 Staying Within the Purpose
We will not use your personal data for a new purpose that is materially different from the ones above unless we first tell you and, where the law needs it, take your fresh consent.

4.4 No Automated Decisions
We do not take decisions that have legal or similarly serious effects on you solely by automated means.

4.5 No Training of AI Models on Children's Data
We do not use the personal data of children to train artificial intelligence or machine-learning models.'''),
  LegalSection("5. Children's Privacy & Parental Responsibility", '''
5.1 Parent-Managed Accounts
As Clause 2.3 of the Terms says, an account for anyone below 18 must be created and managed by a parent or legal guardian who is at least 18 years old. We do not knowingly let a child open an account alone.

5.2 Verifiable Parental Consent
Before we process a child's personal data, we obtain the verifiable consent of the parent or legal guardian. We use a simple verification step in the App to confirm that the person giving consent is an adult who is responsible for the child. We use the information collected for this step only to verify the parent or guardian.

5.3 Our Commitments Regarding Children
We will not:
1. process a child's personal data in a way that is likely to harm the child's well-being;
2. track or monitor a child's behaviour, except to the extent the law allows for educational activities or the child's safety;
3. show advertisements aimed at a child or based on a child's data; or
4. send marketing notifications to a child's account.
Any purchase from a child's account needs the approval of the parent or guardian.

5.4 What Parents Can Ask For
A parent or guardian may at any time see the data we hold about the child, ask us to correct or complete it, withdraw consent, and ask us to delete the child's account and data. Please use the contact details in 14.

5.5 Data Without Valid Consent
If we find that we hold a child's personal data without valid parental consent, we will delete it promptly, unless the law requires us to keep it.

5.6 Supervision
Parents and guardians remain responsible for supervising a child's use of the App and of the device it is installed on, as the Terms state.'''),
  LegalSection('6. Sharing & Disclosure', '''
6.1 We do not sell, rent or trade your personal data to anyone.

6.2 We share personal data only in these cases, and only as much as is needed:
1. Service providers: hosting, analytics, communication, support and payment partners who work for us under contract;
2. Legal requirements: courts, police or government authorities, where a law, court order or lawful request requires it;
3. Protection: where necessary to enforce the Terms, to prevent fraud or security threats, or to protect the safety of users, children or the public;
4. Business change: a successor in a merger, acquisition, restructuring or sale of assets. The successor must continue to honour this Policy, and we will tell you if your data will be handled differently; and
5. Your consent: any other case where you, or the parent or guardian of a child, have agreed to the sharing.

6.3 Anonymised Data
We may use or share information that has been aggregated or irreversibly anonymised so that no person can be identified from it, for example to report how many learners finished a lesson.'''),
  LegalSection('7. Storage Location & Transfers Outside India', '''
7.1 Where Data Is Stored
Your personal data is stored on secure servers that may be located in India or in other countries where our hosting providers operate.

7.2 Transfers Outside India
If personal data is transferred outside India, we do so in line with the DPDP Law and any restriction the Central Government notifies, and we require the receiving party to protect the data as strongly as this Policy does.

7.3 Users in Other Countries
If you use the App from outside India, you understand that your personal data will be processed in India and in the other places described here, subject to the mandatory laws of your country or territory.'''),
  LegalSection('8. Retention, Erasure & Account Deletion', '''
8.1 How Long We Keep Data
We keep personal data only for as long as we need it for the purposes in this Policy, or for as long as the law requires. Once that period is over, we erase the data or anonymise it so that it can no longer be linked to you.

8.2 Inactive Accounts
If an account is not used for six (6) months, the account and its personal data, including learning progress, quiz results and stars, will be erased automatically, without prior notice, except what the law requires us to keep.

8.3 How to Delete Your Account
This is the procedure that Clauses 3.4 and 8.2 of the Terms refer to. You can ask for deletion of your account and personal data in any of these ways:
1. through the "Delete Account" option in the App's Settings;
2. through the account deletion page at https://eluthukkal-api.macvelsoftware.com/delete-account.
For a child's account, the request must come from the parent or guardian who created it. We may ask you to confirm your identity first. We will complete the deletion within thirty (30) days of a verified request and confirm it to you in writing. Where an account is deleted through the App, we will display an appropriate confirmation message to the user.

8.4 What We May Keep After Deletion
We may keep limited information where the law requires or allows it, such as transaction records needed for tax and accounting, records needed to deal with a dispute or legal proceeding that is already pending, and security and access logs for the period required by law. We use such information for that purpose only.

8.5 Backups
Copies held in our secure backups are overwritten in the normal backup cycle, within thirty (30) days after deletion from the live system.'''),
  LegalSection('9. Security & Data Breach', '''
9.1 We protect personal data with reasonable security measures. These include encryption of data in transit and at rest, access limited to staff who need it for their work, secure login, regular security testing, backups, and an incident response plan. Our staff and service providers are bound by confidentiality duties.

9.2 No system can be made completely safe. You are responsible for keeping your login details confidential, as Clause 3.2 of the Terms says, and for telling us at once if you suspect that someone has got into your account.

9.3 If there is a personal data breach, we will inform the Data Protection Board of India and each affected person as the DPDP Law requires. Our notice will say what happened, what the likely effect is, what we have done about it and what you can do to protect yourself. For a child, the notice goes to the parent or guardian.
If you become aware of any suspected unauthorised access, disclosure, loss or misuse of your personal data, please inform us using the grievance contact details provided in Clause 14. We will acknowledge your complaint and take reasonable steps to investigate and address the reported issue, aiming to resolve it within fifteen (15) days of receiving the complaint. We will also report cyber security incidents to CERT-In within the time its directions require, and we keep the logs the directions ask for.'''),
  LegalSection('10. Your Rights', '''
10.1 Rights Under Indian Law
Subject to the DPDP Law, you have the right to:
1. Access: get a summary of the personal data we process, what we do with it, and the names of the other Data Fiduciaries and processors with whom we have shared it;
2. Correction and completion: have wrong or incomplete data corrected, completed or updated;
3. Erasure: ask us to erase data that is no longer needed for the purpose it was collected, unless the law requires us to keep it;
4. Withdrawal of consent: withdraw your consent at any time, as easily as you gave it. Data processed before the withdrawal stays lawful, but features that depend on that data may stop working;
5. Grievance redressal: have your complaint heard under Clause 14; and
6. Nomination: name another person who can exercise your rights if you die or become unable to do so.

10.2 Users Outside India
If you live in a country whose law gives you more rights, for example the right to data portability, the right to object to processing, or, for a US parent, the right to review a child's data and refuse its further collection, we will respect those rights to the extent they apply to us. Users in the European Union or the United Kingdom may also complain to their local data protection authority.

10.3 How to Use Your Rights
Write to us at the contact details in Clause 14. We may ask for details to confirm who you are. We will respond within the time the law prescribes and in any case within thirty (30) days.

10.4 Your Duties
You must give us only accurate information, must not pretend to be someone else, and must not make false or frivolous complaints.'''),
  LegalSection('11. Cookies, SDKs & Analytics', '''
11.1 What We Use
The App and the website may use cookies, software development kits (SDKs) and similar tools to keep you logged in, remember your settings, understand how the App is used and fix errors.

11.2 Analytics and Advertising
Our analytics tools are used only to measure and improve the App. We do not use third-party advertising SDKs. In a child's account, analytics are set up so that they do not build advertising profiles or track the child's behaviour across other apps or websites.

11.3 Your Choices
You can control cookies through your browser settings, and device permissions and advertising identifiers through your device settings. Switching off some of these may affect how the App works.'''),
  LegalSection('12. Third-Party Platforms & Links', '''
12.1 You may download the App through platforms such as Google Play Store, and the App may link to other websites or services. These third parties have their own privacy policies and we are not responsible for what they do. Please read their policies before you share personal data with them. What we declare in the Google Play "Data safety" form and the Apple "App Privacy" details is consistent with this Policy.'''),
  LegalSection('13. Changes to this Policy', '''
13.1 Updates
We may update this Policy when the App, our practices or the law changes. The revised version will show a new effective date or last-updated date.

13.2 Notice and Fresh Consent
If a change materially affects how your personal data is used, we will tell you through the App, by email or by another suitable channel before the change takes effect. Where the law needs fresh consent, including fresh parental consent for a child's data, we will take it before applying the change.'''),
  LegalSection('14. Grievance Redressal & Contact Information', '''
14.1 Grievance Officer
For any question, request or complaint about this Policy or your personal data, please contact:

Grievance Officer: Dr. R Lawrance
Macvel Software Solutions Private Limited
Address: 23, Kamarajar Road, Satchiyapuram, Sivakasi, Tamil Nadu 626124, India.
Phone: +91 90806 85175
Email: macvelsoftwaresolution@gmail.com

14.2 Response Time
We will acknowledge your complaint within forty eight (48) hours and try to resolve it within seven (7) days of receiving it, and in any case within the time the law allows.

14.3 Escalation
If you are not satisfied with our reply, you may approach the Data Protection Board of India as the DPDP Law provides, after first using our grievance process. Nothing in this Policy takes away your right to approach a regulator or court in your own country or territory.'''),
  LegalSection('15. Governing Law, Jurisdiction & General Terms', '''
15.1 Governing Law
This Policy is governed by the laws of India, subject to the mandatory laws and the consumer and child-protection rights that apply in the user's country or territory.

15.2 Jurisdiction
Subject to applicable mandatory laws, the courts at Sivakasi, Tamil Nadu, India have jurisdiction over disputes arising out of or relating to this Policy. Nothing in this clause deprives a user of a mandatory right to go before a court or authority that has jurisdiction under the law of the user's own country or territory.

15.3 Severability
If any part of this Policy is held invalid or unenforceable, the rest remains in force.

15.4 Assignment
We may assign this Policy to a successor of our business, as Clause 6.2 describes. You may not assign your rights under it, except that a person may nominate another as the law allows.

15.5 No Waiver
If we do not enforce a provision at any time, that does not mean we have given up our right to enforce it later.

15.6 Entire Understanding
This Policy and the Terms together are the whole understanding between you and us on the handling of your personal data.'''),
];
