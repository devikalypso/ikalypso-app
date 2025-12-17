import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  
  AppLocalizations(this.locale);
  
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }
  
  // Dashboard texts
  String get dashboard => _getText('dashboard');
  String get profile => _getText('profile');
  String get recentActivity => _getText('recent_activity');
  String get uploadImage => _getText('upload_image');
  String get uploadVideo => _getText('upload_video');
  String get selectChecklist => _getText('select_checklist');
  
  // Profile texts
  String get accountSettings => _getText('account_settings');
  String get language => _getText('language');
  String get notifications => _getText('notifications');
  String get helpSupport => _getText('help_support');
  String get about => _getText('about');
  String get logout => _getText('logout');
  
  // Language selection texts
  String get selectLanguage => _getText('select_language');
  String get languageChanged => _getText('language_changed');
  String get languageChangeMessage => _getText('language_change_message');
  String get cancel => _getText('cancel');
  String get ok => _getText('ok');
  
  // Upload texts
  String get analysisSent => _getText('analysis_sent');
  String get analysisSentMessage => _getText('analysis_sent_message');
  
  // Analysis texts
  String get inspectionResult => _getText('inspection_result');
  String get analysisDetails => _getText('analysis_details');
  String get recommendations => _getText('recommendations');
  String get selectedChecklistItems => _getText('selected_checklist_items');
  
  // Login page texts
  String get welcomeBack => _getText('welcome_back');
  String get signInToContinue => _getText('sign_in_to_continue');
  String get email => _getText('email');
  String get password => _getText('password');
  String get signIn => _getText('sign_in');
  String get dontHaveAccount => _getText('dont_have_account');
  String get signUp => _getText('sign_up');
  String get forgotPassword => _getText('forgot_password');
  String get enterEmail => _getText('enter_email');
  String get enterPassword => _getText('enter_password');
  String get invalidEmail => _getText('invalid_email');
  String get passwordTooShort => _getText('password_too_short');
  String get enterEmailToResetPassword => _getText('enter_email_to_reset_password');
  String get passwordResetEmailSent => _getText('password_reset_email_sent');
  String get sendResetLink => _getText('send_reset_link');
  String get backToLogin => _getText('back_to_login');
  
  // Registration page texts
  String get createAccount => _getText('create_account');
  String get joinUsToday => _getText('join_us_today');
  String get fullName => _getText('full_name');
  String get confirmPassword => _getText('confirm_password');
  String get country => _getText('country');
  String get state => _getText('state');
  String get agreeToTerms => _getText('agree_to_terms');
  String get termsAndConditions => _getText('terms_and_conditions');
  String get alreadyHaveAccount => _getText('already_have_account');
  String get passwordsDoNotMatch => _getText('passwords_do_not_match');
  String get enterFullName => _getText('enter_full_name');
  String get enterCountry => _getText('enter_country');
  String get enterState => _getText('enter_state');
  String get mustAgreeToTerms => _getText('must_agree_to_terms');
  
  // Image/Video upload texts
  String get selectImage => _getText('select_image');
  String get takePhoto => _getText('take_photo');
  String get chooseFromGallery => _getText('choose_from_gallery');
  String get selectVideo => _getText('select_video');
  String get recordVideo => _getText('record_video');
  String get chooseVideoFromGallery => _getText('choose_video_from_gallery');
  String get uploadMedia => _getText('upload_media');
  String get analyzing => _getText('analyzing');
  String get pleaseWait => _getText('please_wait');
  
  // Analysis page texts
  String get selectSection => _getText('select_section');
  String get startAnalysis => _getText('start_analysis');
  String get analysisComplete => _getText('analysis_complete');
  String get viewResults => _getText('view_results');
  
  // Common texts
  String get loading => _getText('loading');
  String get error => _getText('error');
  String get success => _getText('success');
  String get warning => _getText('warning');
  String get info => _getText('info');
  String get retry => _getText('retry');
  String get back => _getText('back');
  String get next => _getText('next');
  String get done => _getText('done');
  String get save => _getText('save');
  String get delete => _getText('delete');
  String get edit => _getText('edit');
  String get add => _getText('add');
  String get remove => _getText('remove');
  String get search => _getText('search');
  String get filter => _getText('filter');
  String get sort => _getText('sort');
  String get refresh => _getText('refresh');
  String get close => _getText('close');
  String get open => _getText('open');
  String get yes => _getText('yes');
  String get no => _getText('no');
  
  // Home tab texts
  String get freeESafetyDiagnosticCheck => _getText('free_e_safety_diagnostic_check');
  String get freeSpecificCarProblemCheck => _getText('free_specific_car_problem_check');
  String get takePhotoOrSelectFromGallery => _getText('take_photo_or_select_from_gallery');
  String get recordNewVideoOrUploadExisting => _getText('record_new_video_or_upload_existing');
  String get freeCarProblemCheckVideo => _getText('free_car_problem_check_video');
  String get cashingInYourCar => _getText('cashing_in_your_car');
  String get cashingInTile1 => _getText('cashing_in_tile_1');
  String get cashingInTile2 => _getText('cashing_in_tile_2');
  String get viewAll => _getText('view_all');
  String get todaysActivity => _getText('todays_activity');
  String get completeYourVehicleInspections => _getText('complete_your_vehicle_inspections');
  String get completed => _getText('completed');
  String get pending => _getText('pending');
  
  // Upload page texts
  String get selectMediaSource => _getText('select_media_source');
  String get uploadProgress => _getText('upload_progress');
  String get uploadComplete => _getText('upload_complete');
  String get retryUpload => _getText('retry_upload');
  String get chooseFromGalleryOrCaptureNewPhoto => _getText('choose_from_gallery_or_capture_new_photo');
  String get chooseFromGalleryOrRecordNewVideo => _getText('choose_from_gallery_or_record_new_video');
  String get gallery => _getText('gallery');
  String get selectExistingPhoto => _getText('select_existing_photo');
  String get camera => _getText('camera');
  String get takeNewPhoto => _getText('take_new_photo');
  String get record => _getText('record');
  String get selectExistingVideo => _getText('select_existing_video');
  String get recordNewVideo => _getText('record_new_video');
  String get guides => _getText('guides');
  String get uploading => _getText('uploading');
  String get selectImageFirst => _getText('select_image_first');
  String get selectVideoFirst => _getText('select_video_first');
  String get videoSelected => _getText('video_selected');
  String get readyToUpload => _getText('ready_to_upload');
  
  String _getText(String key) {
    final texts = _getTexts();
    return texts[key] ?? key;
  }
  
  Map<String, String> _getTexts() {
    switch (locale.languageCode) {
      case 'es':
        return _spanishTexts;
      case 'fr':
        return _frenchTexts;
      case 'de':
        return _germanTexts;
      case 'it':
        return _italianTexts;
      case 'pt':
        return _portugueseTexts;
      case 'zh':
        return _chineseTexts;
      case 'ja':
        return _japaneseTexts;
      default:
        return _englishTexts;
    }
  }
  
  // English texts
  static const Map<String, String> _englishTexts = {
    'dashboard': 'Dashboard',
    'profile': 'Profile',
    'recent_activity': 'Recent Activity',
    'upload_image': 'Upload Image',
    'upload_video': 'Upload Video',
    'select_checklist': 'Select Checklist',
    'account_settings': 'Account Settings',
    'language': 'Language',
    'notifications': 'Notifications',
    'help_support': 'Help & Support',
    'about': 'About',
    'logout': 'Logout',
    'select_language': 'Select Language',
    'language_changed': 'Language Changed',
    'language_change_message': 'App language has been changed. The changes will take effect immediately.',
    'cancel': 'Cancel',
    'ok': 'OK',
    'analysis_sent': 'Analysis Sent!',
    'analysis_sent_message': 'Your media has been submitted for AI analysis. You will receive the results shortly.',
    'inspection_result': 'Inspection Result',
    'analysis_details': 'Analysis Details',
    'recommendations': 'Recommendations',
    'selected_checklist_items': 'Selected Checklist Items',
    
    // Login page
    'welcome_back': 'Welcome Back',
    'sign_in_to_continue': 'Sign in to continue',
    'email': 'Email',
    'password': 'Password',
    'sign_in': 'Sign In',
    'dont_have_account': "Don't have an account?",
    'sign_up': 'Sign Up',
    'forgot_password': 'Forgot Password?',
    'enter_email': 'Enter your email',
    'enter_password': 'Enter your password',
    'invalid_email': 'Please enter a valid email',
    'password_too_short': 'Password must be at least 6 characters',
    'enter_email_to_reset_password': 'Enter your email address and we\'ll send you a link to reset your password.',
    'password_reset_email_sent': 'If an account exists with that email, we\'ve sent a password reset link.',
    'send_reset_link': 'Send Reset Link',
    'back_to_login': 'Back to Login',
    
    // Registration page
    'create_account': 'Create Account',
    'join_us_today': 'Join us today',
    'full_name': 'Full Name',
    'confirm_password': 'Confirm Password',
    'country': 'Country',
    'state': 'State',
    'agree_to_terms': 'I agree to the Terms and Conditions',
    'terms_and_conditions': 'Terms and Conditions',
    'already_have_account': 'Already have an account?',
    'passwords_do_not_match': 'Passwords do not match',
    'enter_full_name': 'Enter your full name',
    'enter_country': 'Enter your country',
    'enter_state': 'Enter your state',
    'must_agree_to_terms': 'You must agree to the terms and conditions',
    
    // Image/Video upload
    'select_image': 'Select Image',
    'take_photo': 'Take Photo',
    'choose_from_gallery': 'Choose from Gallery',
    'select_video': 'Select Video',
    'record_video': 'Record Video',
    'choose_video_from_gallery': 'Choose Video from Gallery',
    'upload_media': 'Upload Media',
    'analyzing': 'Analyzing...',
    'please_wait': 'Please wait',
    
    // Analysis page
    'select_section': 'Select Section',
    'start_analysis': 'Start Analysis',
    'analysis_complete': 'Analysis Complete',
    'view_results': 'View Results',
    
    // Common
    'loading': 'Loading...',
    'error': 'Error',
    'success': 'Success',
    'warning': 'Warning',
    'info': 'Info',
    'retry': 'Retry',
    'back': 'Back',
    'next': 'Next',
    'done': 'Done',
    'save': 'Save',
    'delete': 'Delete',
    'edit': 'Edit',
    'add': 'Add',
    'remove': 'Remove',
    'search': 'Search',
    'filter': 'Filter',
    'sort': 'Sort',
    'refresh': 'Refresh',
    'close': 'Close',
    'open': 'Open',
    'yes': 'Yes',
    'no': 'No',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': 'Free e-Safety Diagnostic Check',
    'free_specific_car_problem_check': 'Free Car Problem check - Image',
    'take_photo_or_select_from_gallery': 'Take photo or select from gallery',
    'record_new_video_or_upload_existing': 'Record new video or upload existing',
    'free_car_problem_check_video': 'Free Car Problem Check - Video',
    'cashing_in_your_car': 'Cashing-in your car',
    'cashing_in_tile_1': 'Cashing in your car - Image',
    'cashing_in_tile_2': 'Cashing-in your car - Video',
    'view_all': 'View All',
    'todays_activity': 'Today\'s Activity',
    'complete_your_vehicle_inspections': 'Complete your vehicle inspections',
    'completed': 'Completed',
    'pending': 'Pending',
    
    // Upload page texts
    'select_media_source': 'Select Media Source',
    'upload_progress': 'Upload Progress',
    'upload_complete': 'Upload Complete',
    'retry_upload': 'Retry Upload',
    'choose_from_gallery_or_capture_new_photo': 'Choose from gallery or capture a new photo',
    'choose_from_gallery_or_record_new_video': 'Choose from gallery or record a new video',
    'gallery': 'Gallery',
    'select_existing_photo': 'Select existing photo',
    'camera': 'Camera',
    'take_new_photo': 'Take new photo',
    'record': 'Record',
    'select_existing_video': 'Select existing video',
    'record_new_video': 'Record new video',
    'guides': 'Guides',
    'uploading': 'Uploading...',
    'select_image_first': 'Select Image First',
    'select_video_first': 'Select Video First',
    'video_selected': 'Video Selected',
    'ready_to_upload': 'Ready to upload',
  };
  
  // Spanish texts
  static const Map<String, String> _spanishTexts = {
    'dashboard': 'Panel de Control',
    'profile': 'Perfil',
    'recent_activity': 'Actividad Reciente',
    'upload_image': 'Subir Imagen',
    'upload_video': 'Subir Video',
    'select_checklist': 'Seleccionar Lista',
    'account_settings': 'Configuración de Cuenta',
    'language': 'Idioma',
    'notifications': 'Notificaciones',
    'help_support': 'Ayuda y Soporte',
    'about': 'Acerca de',
    'logout': 'Cerrar Sesión',
    'select_language': 'Seleccionar Idioma',
    'language_changed': 'Idioma Cambiado',
    'language_change_message': 'El idioma de la aplicación ha sido cambiado. Los cambios tendrán efecto inmediatamente.',
    'cancel': 'Cancelar',
    'ok': 'OK',
    'analysis_sent': '¡Análisis Enviado!',
    'analysis_sent_message': 'Tu archivo multimedia ha sido enviado para análisis de IA. Recibirás los resultados pronto.',
    'inspection_result': 'Resultado de Inspección',
    'analysis_details': 'Detalles del Análisis',
    'recommendations': 'Recomendaciones',
    'selected_checklist_items': 'Elementos de Lista Seleccionados',
    'welcome_back': 'Bienvenido de nuevo',
    'forgot_password': '¿Olvidaste tu contraseña?',
    'enter_email': 'Ingresa tu email',
    'enter_password': 'Ingresa tu contraseña',
    'invalid_email': 'Por favor ingresa un email válido',
    'password_too_short': 'La contraseña debe tener al menos 6 caracteres',
    'enter_email_to_reset_password': 'Ingresa tu dirección de email y te enviaremos un enlace para restablecer tu contraseña.',
    'password_reset_email_sent': 'Si existe una cuenta con ese email, hemos enviado un enlace para restablecer la contraseña.',
    'send_reset_link': 'Enviar enlace de restablecimiento',
    'back_to_login': 'Volver al inicio de sesión',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': 'Verificación Gratuita de Diagnóstico e-Safety',
    'free_specific_car_problem_check': 'Verificación Gratuita de Problema del Auto - Imagen',
    'take_photo_or_select_from_gallery': 'Tomar foto o seleccionar de la galería',
    'record_new_video_or_upload_existing': 'Grabar nuevo video o subir existente',
    'free_car_problem_check_video': 'Verificación Gratuita de Problema del Auto - Video',
    'cashing_in_your_car': 'Canje de tu auto',
    'cashing_in_tile_1': 'Canje de tu auto - Imagen',
    'cashing_in_tile_2': 'Canje de tu auto - Video',
    'view_all': 'Ver Todo',
    'todays_activity': 'Actividad de Hoy',
    'complete_your_vehicle_inspections': 'Completa tus inspecciones de vehículos',
    'completed': 'Completado',
    'pending': 'Pendiente',
    
    // Upload page texts
    'select_media_source': 'Seleccionar Fuente de Medios',
    'upload_progress': 'Progreso de Subida',
    'upload_complete': 'Subida Completa',
    'retry_upload': 'Reintentar Subida',
    'choose_from_gallery_or_capture_new_photo': 'Elegir de la galería o capturar una nueva foto',
    'choose_from_gallery_or_record_new_video': 'Elegir de la galería o grabar un nuevo video',
    'gallery': 'Galería',
    'select_existing_photo': 'Seleccionar foto existente',
    'camera': 'Cámara',
    'take_new_photo': 'Tomar nueva foto',
    'record': 'Grabar',
    'select_existing_video': 'Seleccionar video existente',
    'record_new_video': 'Grabar nuevo video',
    'uploading': 'Subiendo...',
    'select_image_first': 'Seleccionar Imagen Primero',
    'select_video_first': 'Seleccionar Video Primero',
    'video_selected': 'Video Seleccionado',
    'ready_to_upload': 'Listo para subir',
  };
  
  // French texts
  static const Map<String, String> _frenchTexts = {
    'dashboard': 'Tableau de Bord',
    'profile': 'Profil',
    'recent_activity': 'Activité Récente',
    'upload_image': 'Télécharger Image',
    'upload_video': 'Télécharger Vidéo',
    'select_checklist': 'Sélectionner Liste',
    'account_settings': 'Paramètres du Compte',
    'language': 'Langue',
    'notifications': 'Notifications',
    'help_support': 'Aide et Support',
    'about': 'À Propos',
    'logout': 'Déconnexion',
    'select_language': 'Sélectionner la Langue',
    'language_changed': 'Langue Changée',
    'language_change_message': 'La langue de l\'application a été changée. Les changements prendront effet immédiatement.',
    'cancel': 'Annuler',
    'ok': 'OK',
    'analysis_sent': 'Analyse Envoyée !',
    'analysis_sent_message': 'Votre média a été soumis pour analyse IA. Vous recevrez les résultats bientôt.',
    'inspection_result': 'Résultat d\'Inspection',
    'analysis_details': 'Détails de l\'Analyse',
    'recommendations': 'Recommandations',
    'selected_checklist_items': 'Éléments de Liste Sélectionnés',
    'welcome_back': 'Bon Retour',
    'forgot_password': 'Mot de passe oublié?',
    'enter_email': 'Entrez votre email',
    'enter_password': 'Entrez votre mot de passe',
    'invalid_email': 'Veuillez entrer un email valide',
    'password_too_short': 'Le mot de passe doit contenir au moins 6 caractères',
    'enter_email_to_reset_password': 'Entrez votre adresse email et nous vous enverrons un lien pour réinitialiser votre mot de passe.',
    'password_reset_email_sent': 'Si un compte existe avec cet email, nous avons envoyé un lien de réinitialisation de mot de passe.',
    'send_reset_link': 'Envoyer le lien de réinitialisation',
    'back_to_login': 'Retour à la connexion',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': 'Vérification Gratuite de Diagnostic e-Safety',
    'free_specific_car_problem_check': 'Vérification Gratuite de Problème de Voiture - Image',
    'take_photo_or_select_from_gallery': 'Prendre une photo ou sélectionner dans la galerie',
    'record_new_video_or_upload_existing': 'Enregistrer une nouvelle vidéo ou télécharger une existante',
    'free_car_problem_check_video': 'Vérification Gratuite de Problème de Voiture - Vidéo',
    'cashing_in_your_car': 'Échange de votre voiture',
    'cashing_in_tile_1': 'Échange de votre voiture - Image',
    'cashing_in_tile_2': 'Échange de votre voiture - Vidéo',
    'view_all': 'Voir Tout',
    'todays_activity': 'Activité d\'Aujourd\'hui',
    'complete_your_vehicle_inspections': 'Terminez vos inspections de véhicules',
    'completed': 'Terminé',
    'pending': 'En Attente',
    
    // Upload page texts
    'select_media_source': 'Sélectionner la Source Média',
    'upload_progress': 'Progression du Téléchargement',
    'upload_complete': 'Téléchargement Terminé',
    'retry_upload': 'Réessayer le Téléchargement',
    'choose_from_gallery_or_capture_new_photo': 'Choisir dans la galerie ou capturer une nouvelle photo',
    'choose_from_gallery_or_record_new_video': 'Choisir dans la galerie ou enregistrer une nouvelle vidéo',
    'gallery': 'Galerie',
    'select_existing_photo': 'Sélectionner une photo existante',
    'camera': 'Caméra',
    'take_new_photo': 'Prendre une nouvelle photo',
    'record': 'Enregistrer',
    'select_existing_video': 'Sélectionner une vidéo existante',
    'record_new_video': 'Enregistrer une nouvelle vidéo',
    'uploading': 'Téléchargement...',
    'select_image_first': 'Sélectionner l\'Image D\'abord',
    'select_video_first': 'Sélectionner la Vidéo D\'abord',
    'video_selected': 'Vidéo Sélectionnée',
    'ready_to_upload': 'Prêt à télécharger',
  };
  
  // German texts
  static const Map<String, String> _germanTexts = {
    'dashboard': 'Dashboard',
    'profile': 'Profil',
    'recent_activity': 'Letzte Aktivität',
    'upload_image': 'Bild Hochladen',
    'upload_video': 'Video Hochladen',
    'select_checklist': 'Checkliste Auswählen',
    'account_settings': 'Kontoeinstellungen',
    'language': 'Sprache',
    'notifications': 'Benachrichtigungen',
    'help_support': 'Hilfe & Support',
    'about': 'Über',
    'logout': 'Abmelden',
    'select_language': 'Sprache Auswählen',
    'language_changed': 'Sprache Geändert',
    'language_change_message': 'Die App-Sprache wurde geändert. Die Änderungen treten sofort in Kraft.',
    'cancel': 'Abbrechen',
    'ok': 'OK',
    'analysis_sent': 'Analyse Gesendet!',
    'analysis_sent_message': 'Ihr Medium wurde zur KI-Analyse eingereicht. Sie erhalten die Ergebnisse bald.',
    'inspection_result': 'Inspektionsergebnis',
    'analysis_details': 'Analyse-Details',
    'recommendations': 'Empfehlungen',
    'selected_checklist_items': 'Ausgewählte Checklisten-Elemente',
    'welcome_back': 'Willkommen zurück',
    'forgot_password': 'Passwort vergessen?',
    'enter_email': 'Geben Sie Ihre E-Mail ein',
    'enter_password': 'Geben Sie Ihr Passwort ein',
    'invalid_email': 'Bitte geben Sie eine gültige E-Mail ein',
    'password_too_short': 'Das Passwort muss mindestens 6 Zeichen lang sein',
    'enter_email_to_reset_password': 'Geben Sie Ihre E-Mail-Adresse ein und wir senden Ihnen einen Link zum Zurücksetzen Ihres Passworts.',
    'password_reset_email_sent': 'Wenn ein Konto mit dieser E-Mail existiert, haben wir einen Link zum Zurücksetzen des Passworts gesendet.',
    'send_reset_link': 'Link zum Zurücksetzen senden',
    'back_to_login': 'Zurück zur Anmeldung',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': 'Kostenlose e-Safety-Diagnoseprüfung',
    'free_specific_car_problem_check': 'Kostenlose Autoproblem-Prüfung - Bild',
    'take_photo_or_select_from_gallery': 'Foto aufnehmen oder aus Galerie auswählen',
    'record_new_video_or_upload_existing': 'Neues Video aufnehmen oder vorhandenes hochladen',
    'free_car_problem_check_video': 'Kostenlose Autoproblem-Prüfung - Video',
    'cashing_in_your_car': 'Einlösen Ihres Autos',
    'cashing_in_tile_1': 'Einlösen Ihres Autos - Bild',
    'cashing_in_tile_2': 'Einlösen Ihres Autos - Video',
    'view_all': 'Alle anzeigen',
    'todays_activity': 'Heutige Aktivität',
    'complete_your_vehicle_inspections': 'Vervollständigen Sie Ihre Fahrzeuginspektionen',
    'completed': 'Abgeschlossen',
    'pending': 'Ausstehend',
    
    // Upload page texts
    'select_media_source': 'Medienquelle Auswählen',
    'upload_progress': 'Upload-Fortschritt',
    'upload_complete': 'Upload Abgeschlossen',
    'retry_upload': 'Upload Wiederholen',
    'choose_from_gallery_or_capture_new_photo': 'Aus Galerie auswählen oder neues Foto aufnehmen',
    'choose_from_gallery_or_record_new_video': 'Aus Galerie auswählen oder neues Video aufnehmen',
    'gallery': 'Galerie',
    'select_existing_photo': 'Vorhandenes Foto auswählen',
    'camera': 'Kamera',
    'take_new_photo': 'Neues Foto aufnehmen',
    'record': 'Aufzeichnen',
    'select_existing_video': 'Vorhandenes Video auswählen',
    'record_new_video': 'Neues Video aufnehmen',
    'uploading': 'Hochladen...',
    'select_image_first': 'Zuerst Bild Auswählen',
    'select_video_first': 'Zuerst Video Auswählen',
    'video_selected': 'Video Ausgewählt',
    'ready_to_upload': 'Bereit zum Hochladen',
  };
  
  // Italian texts
  static const Map<String, String> _italianTexts = {
    'dashboard': 'Dashboard',
    'profile': 'Profilo',
    'recent_activity': 'Attività Recente',
    'upload_image': 'Carica Immagine',
    'upload_video': 'Carica Video',
    'select_checklist': 'Seleziona Lista',
    'account_settings': 'Impostazioni Account',
    'language': 'Lingua',
    'notifications': 'Notifiche',
    'help_support': 'Aiuto e Supporto',
    'about': 'Informazioni',
    'logout': 'Disconnetti',
    'select_language': 'Seleziona Lingua',
    'language_changed': 'Lingua Cambiata',
    'language_change_message': 'La lingua dell\'app è stata cambiata. Le modifiche avranno effetto immediatamente.',
    'cancel': 'Annulla',
    'ok': 'OK',
    'analysis_sent': 'Analisi Inviata!',
    'analysis_sent_message': 'Il tuo media è stato inviato per l\'analisi IA. Riceverai i risultati presto.',
    'inspection_result': 'Risultato Ispezione',
    'analysis_details': 'Dettagli Analisi',
    'recommendations': 'Raccomandazioni',
    'selected_checklist_items': 'Elementi Lista Selezionati',
    'welcome_back': 'Bentornato',
    'forgot_password': 'Password dimenticata?',
    'enter_email': 'Inserisci la tua email',
    'enter_password': 'Inserisci la tua password',
    'invalid_email': 'Inserisci un\'email valida',
    'password_too_short': 'La password deve contenere almeno 6 caratteri',
    'enter_email_to_reset_password': 'Inserisci il tuo indirizzo email e ti invieremo un link per reimpostare la password.',
    'password_reset_email_sent': 'Se esiste un account con quell\'email, abbiamo inviato un link per reimpostare la password.',
    'send_reset_link': 'Invia link di reimpostazione',
    'back_to_login': 'Torna al login',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': 'Verifica Gratuita di Diagnostica e-Safety',
    'free_specific_car_problem_check': 'Verifica Gratuita di Problema dell\'Auto - Immagine',
    'take_photo_or_select_from_gallery': 'Scatta foto o seleziona dalla galleria',
    'record_new_video_or_upload_existing': 'Registra nuovo video o carica esistente',
    'free_car_problem_check_video': 'Verifica Gratuita di Problema dell\'Auto - Video',
    'cashing_in_your_car': 'Riscatto della tua auto',
    'cashing_in_tile_1': 'Riscatto della tua auto - Immagine',
    'cashing_in_tile_2': 'Riscatto della tua auto - Video',
    'view_all': 'Visualizza Tutto',
    'todays_activity': 'Attività di Oggi',
    'complete_your_vehicle_inspections': 'Completa le tue ispezioni del veicolo',
    'completed': 'Completato',
    'pending': 'In Attesa',
    
    // Upload page texts
    'select_media_source': 'Seleziona Sorgente Media',
    'upload_progress': 'Caricamento in Corso',
    'upload_complete': 'Caricamento Completato',
    'retry_upload': 'Riprova Caricamento',
    'choose_from_gallery_or_capture_new_photo': 'Scegli dalla galleria o scatta una nuova foto',
    'choose_from_gallery_or_record_new_video': 'Scegli dalla galleria o registra un nuovo video',
    'gallery': 'Galleria',
    'select_existing_photo': 'Seleziona foto esistente',
    'camera': 'Fotocamera',
    'take_new_photo': 'Scatta nuova foto',
    'record': 'Registra',
    'select_existing_video': 'Seleziona video esistente',
    'record_new_video': 'Registra nuovo video',
    'uploading': 'Caricamento...',
    'select_image_first': 'Seleziona Prima l\'Immagine',
    'select_video_first': 'Seleziona Prima il Video',
    'video_selected': 'Video Selezionato',
    'ready_to_upload': 'Pronto per il caricamento',
  };
  
  // Portuguese texts
  static const Map<String, String> _portugueseTexts = {
    'dashboard': 'Painel',
    'profile': 'Perfil',
    'recent_activity': 'Atividade Recente',
    'upload_image': 'Carregar Imagem',
    'upload_video': 'Carregar Vídeo',
    'select_checklist': 'Selecionar Lista',
    'account_settings': 'Configurações da Conta',
    'language': 'Idioma',
    'notifications': 'Notificações',
    'help_support': 'Ajuda e Suporte',
    'about': 'Sobre',
    'logout': 'Sair',
    'select_language': 'Selecionar Idioma',
    'language_changed': 'Idioma Alterado',
    'language_change_message': 'O idioma do aplicativo foi alterado. As alterações terão efeito imediatamente.',
    'cancel': 'Cancelar',
    'ok': 'OK',
    'analysis_sent': 'Análise Enviada!',
    'analysis_sent_message': 'Seu mídia foi enviado para análise de IA. Você receberá os resultados em breve.',
    'inspection_result': 'Resultado da Inspeção',
    'analysis_details': 'Detalhes da Análise',
    'recommendations': 'Recomendações',
    'selected_checklist_items': 'Itens da Lista Selecionados',
    'welcome_back': 'Bem-vindo de volta',
    'forgot_password': 'Esqueceu a senha?',
    'enter_email': 'Digite seu email',
    'enter_password': 'Digite sua senha',
    'invalid_email': 'Por favor, insira um email válido',
    'password_too_short': 'A senha deve ter pelo menos 6 caracteres',
    'enter_email_to_reset_password': 'Digite seu endereço de email e enviaremos um link para redefinir sua senha.',
    'password_reset_email_sent': 'Se existir uma conta com esse email, enviamos um link de redefinição de senha.',
    'send_reset_link': 'Enviar link de redefinição',
    'back_to_login': 'Voltar ao login',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': 'Verificação Gratuita de Diagnóstico e-Safety',
    'free_specific_car_problem_check': 'Verificação Gratuita de Problema do Carro - Imagem',
    'take_photo_or_select_from_gallery': 'Tire uma foto ou selecione da galeria',
    'record_new_video_or_upload_existing': 'Grave novo vídeo ou carregue existente',
    'free_car_problem_check_video': 'Verificação Gratuita de Problema do Carro - Vídeo',
    'cashing_in_your_car': 'Resgate do seu carro',
    'cashing_in_tile_1': 'Resgate do seu carro - Imagem',
    'cashing_in_tile_2': 'Resgate do seu carro - Vídeo',
    'view_all': 'Ver Tudo',
    'todays_activity': 'Atividade de Hoje',
    'complete_your_vehicle_inspections': 'Complete suas inspeções de veículos',
    'completed': 'Concluído',
    'pending': 'Pendente',
    
    // Upload page texts
    'select_media_source': 'Selecionar Fonte de Mídia',
    'upload_progress': 'Progresso do Upload',
    'upload_complete': 'Upload Completo',
    'retry_upload': 'Tentar Upload Novamente',
    'choose_from_gallery_or_capture_new_photo': 'Escolher da galeria ou capturar nova foto',
    'choose_from_gallery_or_record_new_video': 'Escolher da galeria ou gravar novo vídeo',
    'gallery': 'Galeria',
    'select_existing_photo': 'Selecionar foto existente',
    'camera': 'Câmera',
    'take_new_photo': 'Tirar nova foto',
    'record': 'Gravar',
    'select_existing_video': 'Selecionar vídeo existente',
    'record_new_video': 'Gravar novo vídeo',
    'uploading': 'Carregando...',
    'select_image_first': 'Selecione a Imagem Primeiro',
    'select_video_first': 'Selecione o Vídeo Primeiro',
    'video_selected': 'Vídeo Selecionado',
    'ready_to_upload': 'Pronto para carregar',
  };
  
  // Chinese texts
  static const Map<String, String> _chineseTexts = {
    'dashboard': '仪表板',
    'profile': '个人资料',
    'recent_activity': '最近活动',
    'upload_image': '上传图片',
    'upload_video': '上传视频',
    'select_checklist': '选择清单',
    'account_settings': '账户设置',
    'language': '语言',
    'notifications': '通知',
    'help_support': '帮助与支持',
    'about': '关于',
    'logout': '退出登录',
    'select_language': '选择语言',
    'language_changed': '语言已更改',
    'language_change_message': '应用语言已更改。更改将立即生效。',
    'cancel': '取消',
    'ok': '确定',
    'analysis_sent': '分析已发送！',
    'analysis_sent_message': '您的媒体已提交进行AI分析。您将很快收到结果。',
    'inspection_result': '检查结果',
    'analysis_details': '分析详情',
    'recommendations': '建议',
    'selected_checklist_items': '选定的清单项目',
    'welcome_back': '欢迎回来',
    'forgot_password': '忘记密码？',
    'enter_email': '输入您的邮箱',
    'enter_password': '输入您的密码',
    'invalid_email': '请输入有效的邮箱',
    'password_too_short': '密码必须至少6个字符',
    'enter_email_to_reset_password': '输入您的邮箱地址，我们将向您发送重置密码的链接。',
    'password_reset_email_sent': '如果存在使用该邮箱的账户，我们已发送密码重置链接。',
    'send_reset_link': '发送重置链接',
    'back_to_login': '返回登录',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': '免费e-Safety诊断检查',
    'free_specific_car_problem_check': '免费汽车问题检查 - 图片',
    'take_photo_or_select_from_gallery': '拍照或从相册选择',
    'record_new_video_or_upload_existing': '录制新视频或上传现有视频',
    'free_car_problem_check_video': '免费汽车问题检查 - 视频',
    'cashing_in_your_car': '兑现您的汽车',
    'cashing_in_tile_1': '兑现您的汽车 - 图片',
    'cashing_in_tile_2': '兑现您的汽车 - 视频',
    'view_all': '查看全部',
    'todays_activity': '今日活动',
    'complete_your_vehicle_inspections': '完成您的车辆检查',
    'completed': '已完成',
    'pending': '待处理',
    
    // Upload page texts
    'select_media_source': '选择媒体源',
    'upload_progress': '上传进度',
    'upload_complete': '上传完成',
    'retry_upload': '重试上传',
    'choose_from_gallery_or_capture_new_photo': '从相册选择或拍摄新照片',
    'choose_from_gallery_or_record_new_video': '从相册选择或录制新视频',
    'gallery': '相册',
    'select_existing_photo': '选择现有照片',
    'camera': '相机',
    'take_new_photo': '拍摄新照片',
    'record': '录制',
    'select_existing_video': '选择现有视频',
    'record_new_video': '录制新视频',
    'uploading': '上传中...',
    'select_image_first': '请先选择图片',
    'select_video_first': '请先选择视频',
    'video_selected': '视频已选择',
    'ready_to_upload': '准备上传',
  };
  
  // Japanese texts
  static const Map<String, String> _japaneseTexts = {
    'dashboard': 'ダッシュボード',
    'profile': 'プロフィール',
    'recent_activity': '最近のアクティビティ',
    'upload_image': '画像をアップロード',
    'upload_video': '動画をアップロード',
    'select_checklist': 'チェックリストを選択',
    'account_settings': 'アカウント設定',
    'language': '言語',
    'notifications': '通知',
    'help_support': 'ヘルプとサポート',
    'about': 'について',
    'logout': 'ログアウト',
    'select_language': '言語を選択',
    'language_changed': '言語が変更されました',
    'language_change_message': 'アプリの言語が変更されました。変更はすぐに反映されます。',
    'cancel': 'キャンセル',
    'ok': 'OK',
    'analysis_sent': '分析を送信しました！',
    'analysis_sent_message': 'あなたのメディアがAI分析に送信されました。結果はすぐに届きます。',
    'inspection_result': '検査結果',
    'analysis_details': '分析詳細',
    'recommendations': '推奨事項',
    'selected_checklist_items': '選択されたチェックリスト項目',
    'welcome_back': 'おかえりなさい',
    'forgot_password': 'パスワードをお忘れですか？',
    'enter_email': 'メールアドレスを入力',
    'enter_password': 'パスワードを入力',
    'invalid_email': '有効なメールアドレスを入力してください',
    'password_too_short': 'パスワードは6文字以上である必要があります',
    'enter_email_to_reset_password': 'メールアドレスを入力すると、パスワードリセット用のリンクを送信します。',
    'password_reset_email_sent': 'そのメールアドレスでアカウントが存在する場合、パスワードリセットリンクを送信しました。',
    'send_reset_link': 'リセットリンクを送信',
    'back_to_login': 'ログインに戻る',
    
    // Home tab texts
    'free_e_safety_diagnostic_check': '無料e-Safety診断チェック',
    'free_specific_car_problem_check': '無料車両問題チェック - 画像',
    'take_photo_or_select_from_gallery': '写真を撮るかギャラリーから選択',
    'record_new_video_or_upload_existing': '新しいビデオを録画またはアップロード',
    'free_car_problem_check_video': '無料車両問題チェック - 動画',
    'cashing_in_your_car': 'あなたの車を現金化',
    'cashing_in_tile_1': 'あなたの車を現金化 - 画像',
    'cashing_in_tile_2': 'あなたの車を現金化 - 動画',
    'view_all': 'すべて表示',
    'todays_activity': '今日のアクティビティ',
    'complete_your_vehicle_inspections': '車両検査を完了してください',
    'completed': '完了',
    'pending': '保留中',
    
    // Upload page texts
    'select_media_source': 'メディアソースを選択',
    'upload_progress': 'アップロード進行中',
    'upload_complete': 'アップロード完了',
    'retry_upload': 'アップロードを再試行',
    'choose_from_gallery_or_capture_new_photo': 'ギャラリーから選択するか新しい写真を撮影',
    'choose_from_gallery_or_record_new_video': 'ギャラリーから選択するか新しいビデオを録画',
    'gallery': 'ギャラリー',
    'select_existing_photo': '既存の写真を選択',
    'camera': 'カメラ',
    'take_new_photo': '新しい写真を撮る',
    'record': '録画',
    'select_existing_video': '既存のビデオを選択',
    'record_new_video': '新しいビデオを録画',
    'uploading': 'アップロード中...',
    'select_image_first': 'まず画像を選択',
    'select_video_first': 'まずビデオを選択',
    'video_selected': 'ビデオが選択されました',
    'ready_to_upload': 'アップロード準備完了',
  };
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();
  
  @override
  bool isSupported(Locale locale) {
    return ['en', 'es', 'fr', 'de', 'it', 'pt', 'zh', 'ja'].contains(locale.languageCode);
  }
  
  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }
  
  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
