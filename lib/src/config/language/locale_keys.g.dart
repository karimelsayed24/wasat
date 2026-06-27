import 'package:easy_localization/easy_localization.dart';

abstract class LocaleKeys {
  static const String _orderDetailsTitle = 'order_details_title';
  static String get orderDetailsTitle => _orderDetailsTitle.tr();

  static const String _orderServiceDesc = 'order_service_desc';
  static String get orderServiceDesc => _orderServiceDesc.tr();

  static const String _orderProviderLabel = 'order_provider_label';
  static String get orderProviderLabel => _orderProviderLabel.tr();

  static const String _orderPhases = 'order_phases';
  static String get orderPhases => _orderPhases.tr();

  static const String _orderAcceptOffer = 'order_accept_offer';
  static String get orderAcceptOffer => _orderAcceptOffer.tr();

  static const String _orderRejectOffer = 'order_reject_offer';
  static String get orderRejectOffer => _orderRejectOffer.tr();

  static const String _orderPayDeposit = 'order_pay_deposit';
  static String get orderPayDeposit => _orderPayDeposit.tr();

  static const String _orderPayPhase = 'order_pay_phase';
  static String get orderPayPhase => _orderPayPhase.tr();

  static const String _orderConfirmPhase = 'order_confirm_phase';
  static String get orderConfirmPhase => _orderConfirmPhase.tr();

  static const String _orderMarkDone = 'order_mark_done';
  static String get orderMarkDone => _orderMarkDone.tr();

  static const String _orderEscrowNote = 'order_escrow_note';
  static String get orderEscrowNote => _orderEscrowNote.tr();

  static const String _orderTotalAmount = 'order_total_amount';
  static String get orderTotalAmount => _orderTotalAmount.tr();

  static const String _orderPaidAmount = 'order_paid_amount';
  static String get orderPaidAmount => _orderPaidAmount.tr();

  static const String _orderRemainingAmount = 'order_remaining_amount';
  static String get orderRemainingAmount => _orderRemainingAmount.tr();

  static const String _orderRateNow = 'order_rate_now';
  static String get orderRateNow => _orderRateNow.tr();

  static const String _milestoneStatusUpcoming = 'milestone_status_upcoming';
  static String get milestoneStatusUpcoming => _milestoneStatusUpcoming.tr();

  static const String _milestoneStatusAwaitingPayment = 'milestone_status_awaiting_payment';
  static String get milestoneStatusAwaitingPayment => _milestoneStatusAwaitingPayment.tr();

  static const String _milestoneStatusInProgress = 'milestone_status_in_progress';
  static String get milestoneStatusInProgress => _milestoneStatusInProgress.tr();

  static const String _milestoneStatusAwaitingConfirm = 'milestone_status_awaiting_confirm';
  static String get milestoneStatusAwaitingConfirm => _milestoneStatusAwaitingConfirm.tr();

  static const String _milestoneStatusCompleted = 'milestone_status_completed';
  static String get milestoneStatusCompleted => _milestoneStatusCompleted.tr();

  static const String _milestoneNotStarted = 'milestone_not_started';
  static String get milestoneNotStarted => _milestoneNotStarted.tr();

  static const String _priceOfferTitle = 'price_offer_title';
  static String get priceOfferTitle => _priceOfferTitle.tr();

  static const String _priceOfferSubtitle = 'price_offer_subtitle';
  static String get priceOfferSubtitle => _priceOfferSubtitle.tr();

  static const String _offerNewBadge = 'offer_new_badge';
  static String get offerNewBadge => _offerNewBadge.tr();

  static const String _orderTotalProject = 'order_total_project';
  static String get orderTotalProject => _orderTotalProject.tr();

  static const String _orderDepositLabel = 'order_deposit_label';
  static String get orderDepositLabel => _orderDepositLabel.tr();

  static const String _orderRemainingPhases = 'order_remaining_phases';
  static String get orderRemainingPhases => _orderRemainingPhases.tr();

  static const String _offerPayNote = 'offer_pay_note';
  static String get offerPayNote => _offerPayNote.tr();

  static const String _orderAcceptPay = 'order_accept_pay';
  static String get orderAcceptPay => _orderAcceptPay.tr();

  static const String _orderRejectShort = 'order_reject_short';
  static String get orderRejectShort => _orderRejectShort.tr();

  static const String _orderTrackingTitle = 'order_tracking_title';
  static String get orderTrackingTitle => _orderTrackingTitle.tr();

  static const String _orderHeldSafe = 'order_held_safe';
  static String get orderHeldSafe => _orderHeldSafe.tr();

  static const String _orderOf = 'order_of';
  static String get orderOf => _orderOf.tr();

  static const String _orderConfirmReceivePay = 'order_confirm_receive_pay';
  static String get orderConfirmReceivePay => _orderConfirmReceivePay.tr();

  static const String _orderExecutionPhases = 'order_execution_phases';
  static String get orderExecutionPhases => _orderExecutionPhases.tr();

  static const String _ratingsCustomersOpinions = 'ratings_customers_opinions';
  static String get ratingsCustomersOpinions => _ratingsCustomersOpinions.tr();

  static const String _walletMyWallet = 'wallet_my_wallet';
  static String get walletMyWallet => _walletMyWallet.tr();

  static const String _walletAddBalance = 'wallet_add_balance';
  static String get walletAddBalance => _walletAddBalance.tr();

  static const String _walletHeldIn = 'wallet_held_in';
  static String get walletHeldIn => _walletHeldIn.tr();

  static const String _txnProjectPayment = 'txn_project_payment';
  static String get txnProjectPayment => _txnProjectPayment.tr();

  static const String _txnPhasePayment = 'txn_phase_payment';
  static String get txnPhasePayment => _txnPhasePayment.tr();

  static const String _txnRefund = 'txn_refund';
  static String get txnRefund => _txnRefund.tr();

  static const String _txnAddBalance = 'txn_add_balance';
  static String get txnAddBalance => _txnAddBalance.tr();

  static const String _requestServiceTitle = 'request_service_title';
  static String get requestServiceTitle => _requestServiceTitle.tr();

  static const String _requestServiceSubtitle = 'request_service_subtitle';
  static String get requestServiceSubtitle => _requestServiceSubtitle.tr();

  static const String _requestServiceNameLabel = 'request_service_name_label';
  static String get requestServiceNameLabel => _requestServiceNameLabel.tr();

  static const String _requestServiceNameHint = 'request_service_name_hint';
  static String get requestServiceNameHint => _requestServiceNameHint.tr();

  static const String _requestServiceDescLabel = 'request_service_desc_label';
  static String get requestServiceDescLabel => _requestServiceDescLabel.tr();

  static const String _requestServiceDescHint = 'request_service_desc_hint';
  static String get requestServiceDescHint => _requestServiceDescHint.tr();

  static const String _requestServiceBudgetLabel = 'request_service_budget_label';
  static String get requestServiceBudgetLabel => _requestServiceBudgetLabel.tr();

  static const String _requestServiceAttach = 'request_service_attach';
  static String get requestServiceAttach => _requestServiceAttach.tr();

  static const String _requestServiceSubmit = 'request_service_submit';
  static String get requestServiceSubmit => _requestServiceSubmit.tr();

  static const String _ratingsTitle = 'ratings_title';
  static String get ratingsTitle => _ratingsTitle.tr();

  static const String _ratingsMyRatings = 'ratings_my_ratings';
  static String get ratingsMyRatings => _ratingsMyRatings.tr();

  static const String _ratingsAverage = 'ratings_average';
  static String get ratingsAverage => _ratingsAverage.tr();

  static const String _ratingsCountLabel = 'ratings_count_label';
  static String get ratingsCountLabel => _ratingsCountLabel.tr();

  static const String _ratingsEmpty = 'ratings_empty';
  static String get ratingsEmpty => _ratingsEmpty.tr();

  static const String _walletTitle = 'wallet_title';
  static String get walletTitle => _walletTitle.tr();

  static const String _walletAvailableBalance = 'wallet_available_balance';
  static String get walletAvailableBalance => _walletAvailableBalance.tr();

  static const String _walletHeldBalance = 'wallet_held_balance';
  static String get walletHeldBalance => _walletHeldBalance.tr();

  static const String _walletTransactions = 'wallet_transactions';
  static String get walletTransactions => _walletTransactions.tr();

  static const String _walletWithdraw = 'wallet_withdraw';
  static String get walletWithdraw => _walletWithdraw.tr();

  static const String _walletNoTransactions = 'wallet_no_transactions';
  static String get walletNoTransactions => _walletNoTransactions.tr();

  static const String _walletCurrency = 'wallet_currency';
  static String get walletCurrency => _walletCurrency.tr();

  static const String _profileRequestService = 'profile_request_service';
  static String get profileRequestService => _profileRequestService.tr();

  static const String _profileCreateContract = 'profile_create_contract';
  static String get profileCreateContract => _profileCreateContract.tr();

  static const String _contractsTitle = 'contracts_title';
  static String get contractsTitle => _contractsTitle.tr();

  static const String _contractsSubtitle = 'contracts_subtitle';
  static String get contractsSubtitle => _contractsSubtitle.tr();

  static const String _contractTemplateMedia = 'contract_template_media';
  static String get contractTemplateMedia => _contractTemplateMedia.tr();

  static const String _contractTemplatePhotographer = 'contract_template_photographer';
  static String get contractTemplatePhotographer => _contractTemplatePhotographer.tr();

  static const String _contractTemplateDesign = 'contract_template_design';
  static String get contractTemplateDesign => _contractTemplateDesign.tr();

  static const String _contractPhasesCount = 'contract_phases_count';
  static String get contractPhasesCount => _contractPhasesCount.tr();

  static const String _contractDetailTitle = 'contract_detail_title';
  static String get contractDetailTitle => _contractDetailTitle.tr();

  static const String _contractTotal = 'contract_total';
  static String get contractTotal => _contractTotal.tr();

  static const String _contractCreateSend = 'contract_create_send';
  static String get contractCreateSend => _contractCreateSend.tr();

  static const String _contractPhased = 'contract_phased';
  static String get contractPhased => _contractPhased.tr();

  static const String _contractSingle = 'contract_single';
  static String get contractSingle => _contractSingle.tr();

  static const String _contractTermsLabel = 'contract_terms_label';
  static String get contractTermsLabel => _contractTermsLabel.tr();

  static const String _contractTermsHint = 'contract_terms_hint';
  static String get contractTermsHint => _contractTermsHint.tr();

  static const String _contractSpecsLabel = 'contract_specs_label';
  static String get contractSpecsLabel => _contractSpecsLabel.tr();

  static const String _contractSpecsHint = 'contract_specs_hint';
  static String get contractSpecsHint => _contractSpecsHint.tr();

  static const String _contractDeliveryDate = 'contract_delivery_date';
  static String get contractDeliveryDate => _contractDeliveryDate.tr();

  static const String _contractPhaseTitleHint = 'contract_phase_title_hint';
  static String get contractPhaseTitleHint => _contractPhaseTitleHint.tr();

  static const String _contractSentSuccess = 'contract_sent_success';
  static String get contractSentSuccess => _contractSentSuccess.tr();

  static const String _profileAboutTitle = 'profile_about_title';
  static String get profileAboutTitle => _profileAboutTitle.tr();

  static const String _profilePortfolioTitle = 'profile_portfolio_title';
  static String get profilePortfolioTitle => _profilePortfolioTitle.tr();

  static const String _profileCompletedOrders = 'profile_completed_orders';
  static String get profileCompletedOrders => _profileCompletedOrders.tr();

  static const String _areYouSureYouWantToDeleteAccount = 'are_you_sure_you_want_to_delete_account';
  static String get areYouSureYouWantToDeleteAccount => _areYouSureYouWantToDeleteAccount.tr();

  static const String _badRequest = 'bad_request';
  static String get badRequest => _badRequest.tr();

  static const String _camera = 'camera';
  static String get camera => _camera.tr();

  static const String _selectFile = 'select_file';
  static String get selectFile => _selectFile.tr();

  static const String _selectImage = 'select_image';
  static String get selectImage => _selectImage.tr();

  static const String _cancel = 'cancel';
  static String get cancel => _cancel.tr();

  static const String _cannotSelectAttachmentsExceptPdf = 'cannot_select_attachments_except_pdf';
  static String get cannotSelectAttachmentsExceptPdf => _cannotSelectAttachmentsExceptPdf.tr();

  static const String _category = 'category';
  static String get category => _category.tr();

  static const String _changeEmail = 'change_email';
  static String get changeEmail => _changeEmail.tr();

  static const String _changePassword = 'change_password';
  static String get changePassword => _changePassword.tr();

  static const String _changePhone = 'change_phone';
  static String get changePhone => _changePhone.tr();

  static const String _dataUpdatedSuccessfully = 'data_updated_successfully';
  static String get dataUpdatedSuccessfully => _dataUpdatedSuccessfully.tr();

  static const String _char = 'char';
  static String get char => _char.tr();

  static const String _checkInternet = 'check_internet';
  static String get checkInternet => _checkInternet.tr();

  static const String _contactUs = 'contact_us';
  static String get contactUs => _contactUs.tr();

  static const String _copiedToClipboard = 'copied_to_clipboard';
  static String get copiedToClipboard => _copiedToClipboard.tr();

  static const String _unauthorized = 'unauthorized';
  static String get unauthorized => _unauthorized.tr();

  static const String _confirmNewPassword = 'confirm_new_password';
  static String get confirmNewPassword => _confirmNewPassword.tr();

  static const String _confirmPassword = 'confirm_password';
  static String get confirmPassword => _confirmPassword.tr();

  static const String _confirmValidation = 'confirm_validation';
  static String get confirmValidation => _confirmValidation.tr();

  static const String _continueAsA = 'continue_as_a';
  static String get continueAsA => _continueAsA.tr();

  static const String _createAccount = 'create_account';
  static String get createAccount => _createAccount.tr();

  static const String _verifyAccount = 'verify_account';
  static String get verifyAccount => _verifyAccount.tr();

  static const String _cropper = 'cropper';
  static String get cropper => _cropper.tr();

  static const String _currentPassword = 'current_password';
  static String get currentPassword => _currentPassword.tr();

  static const String _currentPhone = 'current_phone';
  static String get currentPhone => _currentPhone.tr();

  static const String _dateCannontBeAfter = 'date_cannont_be_after';
  static String get dateCannontBeAfter => _dateCannontBeAfter.tr();

  static const String _didNotGetVerifyNumber = 'did_not_get_verify_number';
  static String get didNotGetVerifyNumber => _didNotGetVerifyNumber.tr();

  static const String _doNotHaveAnAccount = 'do_not_have_an_account';
  static String get doNotHaveAnAccount => _doNotHaveAnAccount.tr();

  static const String _doYouHaveTaxNumber = 'do_you_have_tax_number';
  static String get doYouHaveTaxNumber => _doYouHaveTaxNumber.tr();

  static const String _edit = 'edit';
  static String get edit => _edit.tr();

  static const String _details = 'details';
  static String get details => _details.tr();

  static const String _welcome = 'welcome';
  static String get welcome => _welcome.tr();

  static const String _progressFaild = 'progress_faild';
  static String get progressFaild => _progressFaild.tr();

  static const String _serverError = 'server_error';
  static String get serverError => _serverError.tr();

  static const String _errorExeptionNoconnection = 'error_exeption_noconnection';
  static String get errorExeptionNoconnection => _errorExeptionNoconnection.tr();

  static const String _errorExeptionNointernetDesc = 'error_exeption_nointernet_desc';
  static String get errorExeptionNointernetDesc => _errorExeptionNointernetDesc.tr();

  static const String _errorExceptionNotContain = 'error_exception_not_contain';
  static String get errorExceptionNotContain => _errorExceptionNotContain.tr();

  static const String _errorExceptionNotContainDesc = 'error_exception_not_contain_desc';
  static String get errorExceptionNotContainDesc => _errorExceptionNotContainDesc.tr();

  static const String _visitorText = 'visitor_text';
  static String get visitorText => _visitorText.tr();

  static const String _email = 'email';
  static String get email => _email.tr();

  static const String _emptyOtpRequired = 'empty_otp_required';
  static String get emptyOtpRequired => _emptyOtpRequired.tr();

  static const String _errorExceptionNoconnection = 'error_exception_noconnection';
  static String get errorExceptionNoconnection => _errorExceptionNoconnection.tr();

  static const String _errorExeptionNoConnection = 'error_exeption_no_connection';
  static String get errorExeptionNoConnection => _errorExeptionNoConnection.tr();

  static const String _errorexceptionNointernetdesc = 'errorexception_nointernetdesc';
  static String get errorexceptionNointernetdesc => _errorexceptionNointernetdesc.tr();

  static const String _errorexceptionNotcontain = 'errorexception_notcontain';
  static String get errorexceptionNotcontain => _errorexceptionNotcontain.tr();

  static const String _errorexceptionNotcontaindesc = 'errorexception_notcontaindesc';
  static String get errorexceptionNotcontaindesc => _errorexceptionNotcontaindesc.tr();

  static const String _exceptionError = 'exception_error';
  static String get exceptionError => _exceptionError.tr();

  static const String _excpetionErrorDesc = 'excpetion_error_desc';
  static String get excpetionErrorDesc => _excpetionErrorDesc.tr();

  static const String _file = 'file';
  static String get file => _file.tr();

  static const String _fileSelectedSuccessfully = 'file_selected_successfully';
  static String get fileSelectedSuccessfully => _fileSelectedSuccessfully.tr();

  static const String _fillField = 'fill_field';
  static String get fillField => _fillField.tr();

  static const String _forgotPassword = 'forgot_password';
  static String get forgotPassword => _forgotPassword.tr();

  static const String _fullNameShouldBeThreeAtLeast = 'full_name_should_be_three_at_least';
  static String get fullNameShouldBeThreeAtLeast => _fullNameShouldBeThreeAtLeast.tr();

  static const String _home = 'home';
  static String get home => _home.tr();

  static const String _idNumber = 'id_number';
  static String get idNumber => _idNumber.tr();

  static const String _incorrectEmailOrPassword = 'incorrect_email_or_password';
  static String get incorrectEmailOrPassword => _incorrectEmailOrPassword.tr();

  static const String _intenetWeakness = 'intenet_weakness';
  static String get intenetWeakness => _intenetWeakness.tr();

  static const String _internetConnectionRestored = 'internet_connection_restored';
  static String get internetConnectionRestored => _internetConnectionRestored.tr();

  static const String _loading = 'loading';
  static String get loading => _loading.tr();

  static const String _mailValidation = 'mail_validation';
  static String get mailValidation => _mailValidation.tr();

  static const String _must = 'must';
  static String get must => _must.tr();

  static const String _name = 'name';
  static String get name => _name.tr();

  static const String _newEmail = 'new_email';
  static String get newEmail => _newEmail.tr();

  static const String _newPassword = 'new_password';
  static String get newPassword => _newPassword.tr();

  static const String _newPhone = 'new_phone';
  static String get newPhone => _newPhone.tr();

  static const String _noDataFound = 'no_data_found';
  static String get noDataFound => _noDataFound.tr();

  static const String _notFound = 'not_found';
  static String get notFound => _notFound.tr();

  static const String _operationFaild = 'operation_faild';
  static String get operationFaild => _operationFaild.tr();

  static const String _optional = 'optional';
  static String get optional => _optional.tr();

  static const String _passRequiredValidation = 'pass_required_validation';
  static String get passRequiredValidation => _passRequiredValidation.tr();

  static const String _passValidation = 'pass_validation';
  static String get passValidation => _passValidation.tr();

  static const String _password = 'password';
  static String get password => _password.tr();

  static const String _phoneNumber = 'phone_number';
  static String get phoneNumber => _phoneNumber.tr();

  static const String _phoneNumberVerification = 'phone_number_verification';
  static String get phoneNumberVerification => _phoneNumberVerification.tr();

  static const String _phoneValidation = 'phone_validation';
  static String get phoneValidation => _phoneValidation.tr();

  static const String _appPhoneValidation = 'app_phone_validation';
  static String get appPhoneValidation => _appPhoneValidation.tr();

  static const String _photoLibrary = 'photo_library';
  static String get photoLibrary => _photoLibrary.tr();

  static const String _pleaseAdd = 'please_add';
  static String get pleaseAdd => _pleaseAdd.tr();

  static const String _pleaseEnterTheCodeSentTo = 'please_enter_the_code_sent_to';
  static String get pleaseEnterTheCodeSentTo => _pleaseEnterTheCodeSentTo.tr();

  static const String _pleaseEnterTheVerificationCodeSentToYourEmail = 'please_enter_the_verification_code_sent_to_your_email';
  static String get pleaseEnterTheVerificationCodeSentToYourEmail => _pleaseEnterTheVerificationCodeSentToYourEmail.tr();

  static const String _pleaseEnterTheVerificationCodeSentToYourMobilePhone = 'please_enter_the_verification_code_sent_to_your_mobile_phone';
  static String get pleaseEnterTheVerificationCodeSentToYourMobilePhone => _pleaseEnterTheVerificationCodeSentToYourMobilePhone.tr();

  static const String _pleaseEnterYourConfirmPassword = 'please_enter_your_confirm_password';
  static String get pleaseEnterYourConfirmPassword => _pleaseEnterYourConfirmPassword.tr();

  static const String _pleaseEnterYourCurrentPassword = 'please_enter_your_current_password';
  static String get pleaseEnterYourCurrentPassword => _pleaseEnterYourCurrentPassword.tr();

  static const String _pleaseEnterYourNewEmail = 'please_enter_your_new_email';
  static String get pleaseEnterYourNewEmail => _pleaseEnterYourNewEmail.tr();

  static const String _pleaseEnterYourNewPassword = 'please_enter_your_new_password';
  static String get pleaseEnterYourNewPassword => _pleaseEnterYourNewPassword.tr();

  static const String _pleaseEnterYourPassword = 'please_enter_your_password';
  static String get pleaseEnterYourPassword => _pleaseEnterYourPassword.tr();

  static const String _pleaseEnterYourPhoneNumber = 'please_enter_your_phone_number';
  static String get pleaseEnterYourPhoneNumber => _pleaseEnterYourPhoneNumber.tr();

  static const String _scripInjectionValidate = 'scrip_injection_validate';
  static String get scripInjectionValidate => _scripInjectionValidate.tr();

  static const String _filedValidation = 'filed_validation';
  static String get filedValidation => _filedValidation.tr();

  static const String _please = 'please';
  static String get please => _please.tr();

  static const String _search = 'search';
  static String get search => _search.tr();

  static const String _confirm = 'confirm';
  static String get confirm => _confirm.tr();

  static const String _next = 'next';
  static String get next => _next.tr();

  static const String _others = 'others';
  static String get others => _others.tr();

  static const String _no = 'no';
  static String get no => _no.tr();

  static const String _yes = 'yes';
  static String get yes => _yes.tr();

  static const String _writeWhatYouWant = 'write_what_you_want';
  static String get writeWhatYouWant => _writeWhatYouWant.tr();

  static const String _viewAll = 'view_all';
  static String get viewAll => _viewAll.tr();

  static const String _location = 'location';
  static String get location => _location.tr();

  static const String _showDetails = 'show_details';
  static String get showDetails => _showDetails.tr();

  static const String _back = 'back';
  static String get back => _back.tr();

  static const String _submit = 'submit';
  static String get submit => _submit.tr();

  static const String _passSymbols = 'pass_symbols';
  static String get passSymbols => _passSymbols.tr();

  static const String _passExample = 'pass_example';
  static String get passExample => _passExample.tr();

  static const String _malee = 'malee';
  static String get malee => _malee.tr();

  static const String _femalee = 'femalee';
  static String get femalee => _femalee.tr();

  static const String _noItemsFound = 'no_items_found';
  static String get noItemsFound => _noItemsFound.tr();

  static const String _oFF = 'o_f_f';
  static String get oFF => _oFF.tr();

  static const String _userValidityExpired = 'user_validity_expired';
  static String get userValidityExpired => _userValidityExpired.tr();

  static const String _biometricNotAvailable = 'biometric_not_available';
  static String get biometricNotAvailable => _biometricNotAvailable.tr();

  static const String _enterToSignIn = 'enter_to_sign_in';
  static String get enterToSignIn => _enterToSignIn.tr();

  static const String _login = 'login';
  static String get login => _login.tr();

  static const String _register = 'register';
  static String get register => _register.tr();

  static const String _minLengthValidation = 'min_length_validation';
  static String get minLengthValidation => _minLengthValidation.tr();

  static const String _validationHeightRange = 'validation_height_range';
  static String get validationHeightRange => _validationHeightRange.tr();

  static const String _validationWeightRange = 'validation_weight_range';
  static String get validationWeightRange => _validationWeightRange.tr();

  static const String _validationInvalidDate = 'validation_invalid_date';
  static String get validationInvalidDate => _validationInvalidDate.tr();

  static const String _validationMaxLength = 'validation_max_length';
  static String get validationMaxLength => _validationMaxLength.tr();

  static const String _validationWorkingHoursRange = 'validation_working_hours_range';
  static String get validationWorkingHoursRange => _validationWorkingHoursRange.tr();

  static const String _validationSleepHoursRange = 'validation_sleep_hours_range';
  static String get validationSleepHoursRange => _validationSleepHoursRange.tr();

  static const String _validationMealsMin = 'validation_meals_min';
  static String get validationMealsMin => _validationMealsMin.tr();

  static const String _validationSnacksMin = 'validation_snacks_min';
  static String get validationSnacksMin => _validationSnacksMin.tr();

  static const String _validationWaterIntakeMin = 'validation_water_intake_min';
  static String get validationWaterIntakeMin => _validationWaterIntakeMin.tr();

  static const String _validationAttemptsMin = 'validation_attempts_min';
  static String get validationAttemptsMin => _validationAttemptsMin.tr();

  static const String _validationWeightLossMin = 'validation_weight_loss_min';
  static String get validationWeightLossMin => _validationWeightLossMin.tr();

  static const String _validationCommitmentRange = 'validation_commitment_range';
  static String get validationCommitmentRange => _validationCommitmentRange.tr();

  static const String _validationInvalidNumber = 'validation_invalid_number';
  static String get validationInvalidNumber => _validationInvalidNumber.tr();

  static const String _within = 'within';
  static String get within => _within.tr();

  static const String _reduceWeightBy = 'reduce_weight_by';
  static String get reduceWeightBy => _reduceWeightBy.tr();

  static const String _days = 'days';
  static String get days => _days.tr();

  static const String _showLess = 'show_less';
  static String get showLess => _showLess.tr();

  static const String _showMore = 'show_more';
  static String get showMore => _showMore.tr();

  static const String _permissionRequired = 'permission_required';
  static String get permissionRequired => _permissionRequired.tr();

  static const String _blocked = 'blocked';
  static String get blocked => _blocked.tr();

  static const String _appYourSessionIsExpired = 'app_your_session_is_expired';
  static String get appYourSessionIsExpired => _appYourSessionIsExpired.tr();

  static const String _logout = 'logout';
  static String get logout => _logout.tr();

  static const String _introSkip = 'intro_skip';
  static String get introSkip => _introSkip.tr();

  static const String _introFirststep = 'intro_firststep';
  static String get introFirststep => _introFirststep.tr();

  static const String _introOverview = 'intro_overview';
  static String get introOverview => _introOverview.tr();

  static const String _introExplore = 'intro_explore';
  static String get introExplore => _introExplore.tr();

  static const String _introBrowse = 'intro_browse';
  static String get introBrowse => _introBrowse.tr();

  static const String _introWelcome = 'intro_welcome';
  static String get introWelcome => _introWelcome.tr();

  static const String _introPlatforminfo = 'intro_platforminfo';
  static String get introPlatforminfo => _introPlatforminfo.tr();

  static const String _introStartnow = 'intro_startnow';
  static String get introStartnow => _introStartnow.tr();

  static const String _introNext = 'intro_next';
  static String get introNext => _introNext.tr();

  static const String _oops = 'oops';
  static String get oops => _oops.tr();

  static const String _complaints = 'complaints';
  static String get complaints => _complaints.tr();

  static const String _terms = 'terms';
  static String get terms => _terms.tr();

  static const String _policy = 'policy';
  static String get policy => _policy.tr();

  static const String _faqs = 'faqs';
  static String get faqs => _faqs.tr();

  static const String _whoUs = 'who_us';
  static String get whoUs => _whoUs.tr();

  static const String _contactRequestSendSuccessfully = 'contact_request_send_successfully';
  static String get contactRequestSendSuccessfully => _contactRequestSendSuccessfully.tr();

  static const String _messageLabel = 'message_label';
  static String get messageLabel => _messageLabel.tr();

  static const String _messageHint = 'message_hint';
  static String get messageHint => _messageHint.tr();

  static const String _sendBtn = 'send_btn';
  static String get sendBtn => _sendBtn.tr();

  static const String _successMsg = 'success_msg';
  static String get successMsg => _successMsg.tr();

  static const String _fullNameLabel = 'full_name_label';
  static String get fullNameLabel => _fullNameLabel.tr();

  static const String _complaintsTitle = 'complaints_title';
  static String get complaintsTitle => _complaintsTitle.tr();

  static const String _complaintsNew = 'complaints_new';
  static String get complaintsNew => _complaintsNew.tr();

  static const String _complaintsProgress = 'complaints_progress';
  static String get complaintsProgress => _complaintsProgress.tr();

  static const String _complaintsShowDetails = 'complaints_show_details';
  static String get complaintsShowDetails => _complaintsShowDetails.tr();

  static const String _complaintsResolved = 'complaints_resolved';
  static String get complaintsResolved => _complaintsResolved.tr();

  static const String _complaintsAddBtn = 'complaints_add_btn';
  static String get complaintsAddBtn => _complaintsAddBtn.tr();

  static const String _complaintsReasonLabel = 'complaints_reason_label';
  static String get complaintsReasonLabel => _complaintsReasonLabel.tr();

  static const String _complaintsReasonHint = 'complaints_reason_hint';
  static String get complaintsReasonHint => _complaintsReasonHint.tr();

  static const String _complaintsDetailsLabel = 'complaints_details_label';
  static String get complaintsDetailsLabel => _complaintsDetailsLabel.tr();

  static const String _complaintsDetailsHint = 'complaints_details_hint';
  static String get complaintsDetailsHint => _complaintsDetailsHint.tr();

  static const String _complaintsUploadPhotos = 'complaints_upload_photos';
  static String get complaintsUploadPhotos => _complaintsUploadPhotos.tr();

  static const String _complaintsSuccessMsg = 'complaints_success_msg';
  static String get complaintsSuccessMsg => _complaintsSuccessMsg.tr();

  static const String _complaintsReviewMsg = 'complaints_review_msg';
  static String get complaintsReviewMsg => _complaintsReviewMsg.tr();

  static const String _complaintsDetailsTitle = 'complaints_details_title';
  static String get complaintsDetailsTitle => _complaintsDetailsTitle.tr();

  static const String _complaintsReason = 'complaints_reason';
  static String get complaintsReason => _complaintsReason.tr();

  static const String _complaintsPhotos = 'complaints_photos';
  static String get complaintsPhotos => _complaintsPhotos.tr();

  static const String _complaintsAdminResponse = 'complaints_admin_response';
  static String get complaintsAdminResponse => _complaintsAdminResponse.tr();

  static const String _noComplaintsTitle = 'no_complaints_title';
  static String get noComplaintsTitle => _noComplaintsTitle.tr();

  static const String _noComplaintsDesc = 'no_complaints_desc';
  static String get noComplaintsDesc => _noComplaintsDesc.tr();

  static const String _noNotificationsTitle = 'no_notifications_title';
  static String get noNotificationsTitle => _noNotificationsTitle.tr();

  static const String _noNotificationsDesc = 'no_notifications_desc';
  static String get noNotificationsDesc => _noNotificationsDesc.tr();

  static const String _profile = 'profile';
  static String get profile => _profile.tr();

  static const String _warning = 'warning';
  static String get warning => _warning.tr();

  static const String _settingsTitle = 'settings_title';
  static String get settingsTitle => _settingsTitle.tr();

  static const String _settingsEditProfile = 'settings_edit_profile';
  static String get settingsEditProfile => _settingsEditProfile.tr();

  static const String _settingsChangeEmail = 'settings_change_email';
  static String get settingsChangeEmail => _settingsChangeEmail.tr();

  static const String _settingsChangePassword = 'settings_change_password';
  static String get settingsChangePassword => _settingsChangePassword.tr();

  static const String _settingsNotifications = 'settings_notifications';
  static String get settingsNotifications => _settingsNotifications.tr();

  static const String _settingsLanguages = 'settings_languages';
  static String get settingsLanguages => _settingsLanguages.tr();

  static const String _settingsDeleteAccount = 'settings_delete_account';
  static String get settingsDeleteAccount => _settingsDeleteAccount.tr();

  static const String _settingsDeleteBlocked = 'settings_delete_blocked';
  static String get settingsDeleteBlocked => _settingsDeleteBlocked.tr();

  static const String _settingsOops = 'settings_oops';
  static String get settingsOops => _settingsOops.tr();

  static const String _profileCountryLabel = 'profile_country_label';
  static String get profileCountryLabel => _profileCountryLabel.tr();

  static const String _goodToSee = 'good_to_see';
  static String get goodToSee => _goodToSee.tr();

  static const String _guestChatBlocked = 'guest_chat_blocked';
  static String get guestChatBlocked => _guestChatBlocked.tr();

  static const String _guestNotifBlocked = 'guest_notif_blocked';
  static String get guestNotifBlocked => _guestNotifBlocked.tr();

  static const String _moreGeneralTitle = 'more_general_title';
  static String get moreGeneralTitle => _moreGeneralTitle.tr();

  static const String _moreOthersTitle = 'more_others_title';
  static String get moreOthersTitle => _moreOthersTitle.tr();

  static const String _notificationsTitle = 'notifications_title';
  static String get notificationsTitle => _notificationsTitle.tr();

  static const String _notificationsNoNotifications = 'notifications_no_notifications';
  static String get notificationsNoNotifications => _notificationsNoNotifications.tr();

  static const String _notificationsMarkRead = 'notifications_mark_read';
  static String get notificationsMarkRead => _notificationsMarkRead.tr();

  static const String _notificationsClearAll = 'notifications_clear_all';
  static String get notificationsClearAll => _notificationsClearAll.tr();

  static const String _notificationsDeleteAllNotifications = 'notifications_delete_all_notifications';
  static String get notificationsDeleteAllNotifications => _notificationsDeleteAllNotifications.tr();

  static const String _deleteNotification = 'delete_notification';
  static String get deleteNotification => _deleteNotification.tr();

  static const String _dataUpdatingNowComeLater = 'data_updating_now_come_later';
  static String get dataUpdatingNowComeLater => _dataUpdatingNowComeLater.tr();

  static const String _selectAnOption = 'select_an_option';
  static String get selectAnOption => _selectAnOption.tr();

  static const String _noResultFound = 'no_result_found';
  static String get noResultFound => _noResultFound.tr();

  static const String _noOptionsFound = 'no_options_found';
  static String get noOptionsFound => _noOptionsFound.tr();

  static const String _splashWelcomeTitle = 'splash_welcome_title';
  static String get splashWelcomeTitle => _splashWelcomeTitle.tr();

  static const String _splashWelcomeSubtitle = 'splash_welcome_subtitle';
  static String get splashWelcomeSubtitle => _splashWelcomeSubtitle.tr();

  static const String _startNow = 'start_now';
  static String get startNow => _startNow.tr();

  static const String _onboardingTitleOne = 'onboarding_title_one';
  static String get onboardingTitleOne => _onboardingTitleOne.tr();

  static const String _onboardingSubtitleOne = 'onboarding_subtitle_one';
  static String get onboardingSubtitleOne => _onboardingSubtitleOne.tr();

  static const String _onboardingTitleTwo = 'onboarding_title_two';
  static String get onboardingTitleTwo => _onboardingTitleTwo.tr();

  static const String _onboardingSubtitleTwo = 'onboarding_subtitle_two';
  static String get onboardingSubtitleTwo => _onboardingSubtitleTwo.tr();

  static const String _onboardingTitleThree = 'onboarding_title_three';
  static String get onboardingTitleThree => _onboardingTitleThree.tr();

  static const String _onboardingSubtitleThree = 'onboarding_subtitle_three';
  static String get onboardingSubtitleThree => _onboardingSubtitleThree.tr();

  static const String _onboardingStartJourney = 'onboarding_start_journey';
  static String get onboardingStartJourney => _onboardingStartJourney.tr();

  static const String _authLoginTitle = 'auth_login_title';
  static String get authLoginTitle => _authLoginTitle.tr();

  static const String _authLoginSubtitle = 'auth_login_subtitle';
  static String get authLoginSubtitle => _authLoginSubtitle.tr();

  static const String _authLoginButton = 'auth_login_button';
  static String get authLoginButton => _authLoginButton.tr();

  static const String _authForgetPasswordLink = 'auth_forget_password_link';
  static String get authForgetPasswordLink => _authForgetPasswordLink.tr();

  static const String _authNoAccountQ = 'auth_no_account_q';
  static String get authNoAccountQ => _authNoAccountQ.tr();

  static const String _authCreateAccount = 'auth_create_account';
  static String get authCreateAccount => _authCreateAccount.tr();

  static const String _authRegisterSubtitle = 'auth_register_subtitle';
  static String get authRegisterSubtitle => _authRegisterSubtitle.tr();

  static const String _authNameLabel = 'auth_name_label';
  static String get authNameLabel => _authNameLabel.tr();

  static const String _authAddPhoto = 'auth_add_photo';
  static String get authAddPhoto => _authAddPhoto.tr();

  static const String _authEmailLabel = 'auth_email_label';
  static String get authEmailLabel => _authEmailLabel.tr();

  static const String _authEmailHint = 'auth_email_hint';
  static String get authEmailHint => _authEmailHint.tr();

  static const String _authViaPhone = 'auth_via_phone';
  static String get authViaPhone => _authViaPhone.tr();

  static const String _authViaEmail = 'auth_via_email';
  static String get authViaEmail => _authViaEmail.tr();

  static const String _providerRegisterSubtitle = 'provider_register_subtitle';
  static String get providerRegisterSubtitle => _providerRegisterSubtitle.tr();

  static const String _providerPersonalSection = 'provider_personal_section';
  static String get providerPersonalSection => _providerPersonalSection.tr();

  static const String _authBioLabel = 'auth_bio_label';
  static String get authBioLabel => _authBioLabel.tr();

  static const String _authBioHint = 'auth_bio_hint';
  static String get authBioHint => _authBioHint.tr();

  static const String _authBankSection = 'auth_bank_section';
  static String get authBankSection => _authBankSection.tr();

  static const String _authPortfolioSection = 'auth_portfolio_section';
  static String get authPortfolioSection => _authPortfolioSection.tr();

  static const String _authPortfolioHint = 'auth_portfolio_hint';
  static String get authPortfolioHint => _authPortfolioHint.tr();

  static const String _authPortfolioAdd = 'auth_portfolio_add';
  static String get authPortfolioAdd => _authPortfolioAdd.tr();

  static const String _authBankNameLabel = 'auth_bank_name_label';
  static String get authBankNameLabel => _authBankNameLabel.tr();

  static const String _authAccountNumberLabel = 'auth_account_number_label';
  static String get authAccountNumberLabel => _authAccountNumberLabel.tr();

  static const String _authIbanLabel = 'auth_iban_label';
  static String get authIbanLabel => _authIbanLabel.tr();

  static const String _providerPendingTitle = 'provider_pending_title';
  static String get providerPendingTitle => _providerPendingTitle.tr();

  static const String _providerPendingSubtitle = 'provider_pending_subtitle';
  static String get providerPendingSubtitle => _providerPendingSubtitle.tr();

  static const String _providerPendingNote = 'provider_pending_note';
  static String get providerPendingNote => _providerPendingNote.tr();

  static const String _providerPendingBackToLogin = 'provider_pending_back_to_login';
  static String get providerPendingBackToLogin => _providerPendingBackToLogin.tr();

  static const String _offerCreateTitle = 'offer_create_title';
  static String get offerCreateTitle => _offerCreateTitle.tr();

  static const String _offerCreateSubtitle = 'offer_create_subtitle';
  static String get offerCreateSubtitle => _offerCreateSubtitle.tr();

  static const String _offerTotalLabel = 'offer_total_label';
  static String get offerTotalLabel => _offerTotalLabel.tr();

  static const String _offerAddMilestone = 'offer_add_milestone';
  static String get offerAddMilestone => _offerAddMilestone.tr();

  static const String _offerMilestone = 'offer_milestone';
  static String get offerMilestone => _offerMilestone.tr();

  static const String _offerNoMilestones = 'offer_no_milestones';
  static String get offerNoMilestones => _offerNoMilestones.tr();

  static const String _offerSendButton = 'offer_send_button';
  static String get offerSendButton => _offerSendButton.tr();

  static const String _milestoneTitleLabel = 'milestone_title_label';
  static String get milestoneTitleLabel => _milestoneTitleLabel.tr();

  static const String _milestoneTitleHint = 'milestone_title_hint';
  static String get milestoneTitleHint => _milestoneTitleHint.tr();

  static const String _milestoneDescLabel = 'milestone_desc_label';
  static String get milestoneDescLabel => _milestoneDescLabel.tr();

  static const String _milestonePriceLabel = 'milestone_price_label';
  static String get milestonePriceLabel => _milestonePriceLabel.tr();

  static const String _milestoneStartDate = 'milestone_start_date';
  static String get milestoneStartDate => _milestoneStartDate.tr();

  static const String _milestoneEndDate = 'milestone_end_date';
  static String get milestoneEndDate => _milestoneEndDate.tr();

  static const String _milestoneSelectDate = 'milestone_select_date';
  static String get milestoneSelectDate => _milestoneSelectDate.tr();

  static const String _authPhoneLabel = 'auth_phone_label';
  static String get authPhoneLabel => _authPhoneLabel.tr();

  static const String _authPasswordLabel = 'auth_password_label';
  static String get authPasswordLabel => _authPasswordLabel.tr();

  static const String _authConfirmPasswordLabel = 'auth_confirm_password_label';
  static String get authConfirmPasswordLabel => _authConfirmPasswordLabel.tr();

  static const String _authHaveAccountQ = 'auth_have_account_q';
  static String get authHaveAccountQ => _authHaveAccountQ.tr();

  static const String _authAgreeTo = 'auth_agree_to';
  static String get authAgreeTo => _authAgreeTo.tr();

  static const String _authTerms = 'auth_terms';
  static String get authTerms => _authTerms.tr();

  static const String _authPhoneHint = 'auth_phone_hint';
  static String get authPhoneHint => _authPhoneHint.tr();

  static const String _authForgetPasswordTitle = 'auth_forget_password_title';
  static String get authForgetPasswordTitle => _authForgetPasswordTitle.tr();

  static const String _authForgetPasswordSubtitle = 'auth_forget_password_subtitle';
  static String get authForgetPasswordSubtitle => _authForgetPasswordSubtitle.tr();

  static const String _authConfirmButton = 'auth_confirm_button';
  static String get authConfirmButton => _authConfirmButton.tr();

  static const String _authOtpTitle = 'auth_otp_title';
  static String get authOtpTitle => _authOtpTitle.tr();

  static const String _authOtpSubtitle = 'auth_otp_subtitle';
  static String get authOtpSubtitle => _authOtpSubtitle.tr();

  static const String _authOtpDidNotReceive = 'auth_otp_did_not_receive';
  static String get authOtpDidNotReceive => _authOtpDidNotReceive.tr();

  static const String _authOtpResend = 'auth_otp_resend';
  static String get authOtpResend => _authOtpResend.tr();

  static const String _authResetPasswordTitle = 'auth_reset_password_title';
  static String get authResetPasswordTitle => _authResetPasswordTitle.tr();

  static const String _authResetPasswordSubtitle = 'auth_reset_password_subtitle';
  static String get authResetPasswordSubtitle => _authResetPasswordSubtitle.tr();

  static const String _authNewPasswordLabel = 'auth_new_password_label';
  static String get authNewPasswordLabel => _authNewPasswordLabel.tr();

  static const String _authConfirmNewPasswordLabel = 'auth_confirm_new_password_label';
  static String get authConfirmNewPasswordLabel => _authConfirmNewPasswordLabel.tr();

  static const String _authSuccessRequest = 'auth_success_request';
  static String get authSuccessRequest => _authSuccessRequest.tr();

  static const String _authSuccessSubscription = 'auth_success_subscription';
  static String get authSuccessSubscription => _authSuccessSubscription.tr();

  static const String _authPackageName = 'auth_package_name';
  static String get authPackageName => _authPackageName.tr();

  static const String _authPackageDescription = 'auth_package_description';
  static String get authPackageDescription => _authPackageDescription.tr();

  static const String _authPackageDuration = 'auth_package_duration';
  static String get authPackageDuration => _authPackageDuration.tr();

  static const String _authPackageAdsCount = 'auth_package_ads_count';
  static String get authPackageAdsCount => _authPackageAdsCount.tr();

  static const String _authPackagePriceBeforeTax = 'auth_package_price_before_tax';
  static String get authPackagePriceBeforeTax => _authPackagePriceBeforeTax.tr();

  static const String _authPackageVat = 'auth_package_vat';
  static String get authPackageVat => _authPackageVat.tr();

  static const String _authPackageTotal = 'auth_package_total';
  static String get authPackageTotal => _authPackageTotal.tr();

  static const String _authSubscribeNow = 'auth_subscribe_now';
  static String get authSubscribeNow => _authSubscribeNow.tr();

  static const String _authTermsTitle = 'auth_terms_title';
  static String get authTermsTitle => _authTermsTitle.tr();

  static const String _authTermsContent = 'auth_terms_content';
  static String get authTermsContent => _authTermsContent.tr();

  static const String _navHome = 'nav_home';
  static String get navHome => _navHome.tr();

  static const String _navServicePresenter = 'nav_service_presenter';
  static String get navServicePresenter => _navServicePresenter.tr();

  static const String _navMap = 'nav_map';
  static String get navMap => _navMap.tr();

  static const String _navMyBooking = 'nav_my_booking';
  static String get navMyBooking => _navMyBooking.tr();

  static const String _navMore = 'nav_more';
  static String get navMore => _navMore.tr();

  static const String _homeGreeting = 'home_greeting';
  static String get homeGreeting => _homeGreeting.tr();

  static const String _homeSearchHint = 'home_search_hint';
  static String get homeSearchHint => _homeSearchHint.tr();

  static const String _homeServicesTitle = 'home_services_title';
  static String get homeServicesTitle => _homeServicesTitle.tr();

  static const String _homeOffersTitle = 'home_offers_title';
  static String get homeOffersTitle => _homeOffersTitle.tr();

  static const String _homePresentersTitle = 'home_presenters_title';
  static String get homePresentersTitle => _homePresentersTitle.tr();

  static const String _homeTopRated = 'home_top_rated';
  static String get homeTopRated => _homeTopRated.tr();

  static const String _homeNewRequests = 'home_new_requests';
  static String get homeNewRequests => _homeNewRequests.tr();

  static const String _homeNoNewRequests = 'home_no_new_requests';
  static String get homeNoNewRequests => _homeNoNewRequests.tr();

  static const String _homeViewAll = 'home_view_all';
  static String get homeViewAll => _homeViewAll.tr();

  static const String _homeUserNameSample = 'home_user_name_sample';
  static String get homeUserNameSample => _homeUserNameSample.tr();

  static const String _homeWelcome = 'home_welcome';
  static String get homeWelcome => _homeWelcome.tr();

  static const String _homeUserName = 'home_user_name';
  static String get homeUserName => _homeUserName.tr();

  static const String _homeUserLocationSample = 'home_user_location_sample';
  static String get homeUserLocationSample => _homeUserLocationSample.tr();

  static const String _homeHeroOfferTitle = 'home_hero_offer_title';
  static String get homeHeroOfferTitle => _homeHeroOfferTitle.tr();

  static const String _homeHeroOfferDesc = 'home_hero_offer_desc';
  static String get homeHeroOfferDesc => _homeHeroOfferDesc.tr();

  static const String _homeHeroOfferAction = 'home_hero_offer_action';
  static String get homeHeroOfferAction => _homeHeroOfferAction.tr();

  static const String _homeStatsBookings = 'home_stats_bookings';
  static String get homeStatsBookings => _homeStatsBookings.tr();

  static const String _homeStatsInquiries = 'home_stats_inquiries';
  static String get homeStatsInquiries => _homeStatsInquiries.tr();

  static const String _homeStatsClientOffers = 'home_stats_client_offers';
  static String get homeStatsClientOffers => _homeStatsClientOffers.tr();

  static const String _homeDiscoverPresenters = 'home_discover_presenters';
  static String get homeDiscoverPresenters => _homeDiscoverPresenters.tr();

  static const String _homeScheduleQuestion = 'home_schedule_question';
  static String get homeScheduleQuestion => _homeScheduleQuestion.tr();

  static const String _categoryCarCleaning = 'category_car_cleaning';
  static String get categoryCarCleaning => _categoryCarCleaning.tr();

  static const String _categoryMaintenance = 'category_maintenance';
  static String get categoryMaintenance => _categoryMaintenance.tr();

  static const String _categoryEducation = 'category_education';
  static String get categoryEducation => _categoryEducation.tr();

  static const String _categoryCafe = 'category_cafe';
  static String get categoryCafe => _categoryCafe.tr();

  static const String _categoryBeauty = 'category_beauty';
  static String get categoryBeauty => _categoryBeauty.tr();

  static const String _categoryCleaning = 'category_cleaning';
  static String get categoryCleaning => _categoryCleaning.tr();

  static const String _categoryConsultations = 'category_consultations';
  static String get categoryConsultations => _categoryConsultations.tr();

  static const String _categoryRestaurants = 'category_restaurants';
  static String get categoryRestaurants => _categoryRestaurants.tr();

  static const String _presenterTabMarket = 'presenter_tab_market';
  static String get presenterTabMarket => _presenterTabMarket.tr();

  static const String _presenterTabMedical = 'presenter_tab_medical';
  static String get presenterTabMedical => _presenterTabMedical.tr();

  static const String _presenterTabDoctors = 'presenter_tab_doctors';
  static String get presenterTabDoctors => _presenterTabDoctors.tr();

  static const String _presenterTabHomeServices = 'presenter_tab_home_services';
  static String get presenterTabHomeServices => _presenterTabHomeServices.tr();

  static const String _presenterWorkingHoursShort = 'presenter_working_hours_short';
  static String get presenterWorkingHoursShort => _presenterWorkingHoursShort.tr();

  static const String _presenterRiyadhMarket = 'presenter_riyadh_market';
  static String get presenterRiyadhMarket => _presenterRiyadhMarket.tr();

  static const String _presenterJeddahMarket = 'presenter_jeddah_market';
  static String get presenterJeddahMarket => _presenterJeddahMarket.tr();

  static const String _presenterDammamCenter = 'presenter_dammam_center';
  static String get presenterDammamCenter => _presenterDammamCenter.tr();

  static const String _presenterKhobarComplex = 'presenter_khobar_complex';
  static String get presenterKhobarComplex => _presenterKhobarComplex.tr();

  static const String _presenterMedinaMarket = 'presenter_medina_market';
  static String get presenterMedinaMarket => _presenterMedinaMarket.tr();

  static const String _presenterAbhaMarket = 'presenter_abha_market';
  static String get presenterAbhaMarket => _presenterAbhaMarket.tr();

  static const String _presenterLocRiyadh = 'presenter_loc_riyadh';
  static String get presenterLocRiyadh => _presenterLocRiyadh.tr();

  static const String _presenterLocJeddah = 'presenter_loc_jeddah';
  static String get presenterLocJeddah => _presenterLocJeddah.tr();

  static const String _presenterLocDammam = 'presenter_loc_dammam';
  static String get presenterLocDammam => _presenterLocDammam.tr();

  static const String _presenterLocKhobar = 'presenter_loc_khobar';
  static String get presenterLocKhobar => _presenterLocKhobar.tr();

  static const String _presenterLocMedina = 'presenter_loc_medina';
  static String get presenterLocMedina => _presenterLocMedina.tr();

  static const String _presenterLocAbha = 'presenter_loc_abha';
  static String get presenterLocAbha => _presenterLocAbha.tr();

  static const String _myBookingActive = 'my_booking_active';
  static String get myBookingActive => _myBookingActive.tr();

  static const String _myBookingCompleted = 'my_booking_completed';
  static String get myBookingCompleted => _myBookingCompleted.tr();

  static const String _myBookingCancelled = 'my_booking_cancelled';
  static String get myBookingCancelled => _myBookingCancelled.tr();

  static const String _myBookingsProgressDone = 'my_bookings_progress_done';
  static String get myBookingsProgressDone => _myBookingsProgressDone.tr();

  static const String _myBookingsTitle = 'my_bookings_title';
  static String get myBookingsTitle => _myBookingsTitle.tr();

  static const String _ordersTabAll = 'orders_tab_all';
  static String get ordersTabAll => _ordersTabAll.tr();

  static const String _myBookingsSubtitle = 'my_bookings_subtitle';
  static String get myBookingsSubtitle => _myBookingsSubtitle.tr();

  static const String _myBookingsTabNew = 'my_bookings_tab_new';
  static String get myBookingsTabNew => _myBookingsTabNew.tr();

  static const String _myBookingsTabPendingPayment = 'my_bookings_tab_pending_payment';
  static String get myBookingsTabPendingPayment => _myBookingsTabPendingPayment.tr();

  static const String _myBookingsTabCurrent = 'my_bookings_tab_current';
  static String get myBookingsTabCurrent => _myBookingsTabCurrent.tr();

  static const String _myBookingsTabCompleted = 'my_bookings_tab_completed';
  static String get myBookingsTabCompleted => _myBookingsTabCompleted.tr();

  static const String _myBookingsSubtabCancelled = 'my_bookings_subtab_cancelled';
  static String get myBookingsSubtabCancelled => _myBookingsSubtabCancelled.tr();

  static const String _myBookingsSubtabCompleted = 'my_bookings_subtab_completed';
  static String get myBookingsSubtabCompleted => _myBookingsSubtabCompleted.tr();

  static const String _myBookingsProviderSample = 'my_bookings_provider_sample';
  static String get myBookingsProviderSample => _myBookingsProviderSample.tr();

  static const String _myBookingsBookingDateLabel = 'my_bookings_booking_date_label';
  static String get myBookingsBookingDateLabel => _myBookingsBookingDateLabel.tr();

  static const String _myBookingsBookingDateSample = 'my_bookings_booking_date_sample';
  static String get myBookingsBookingDateSample => _myBookingsBookingDateSample.tr();

  static const String _myBookingsDuration30min = 'my_bookings_duration_30min';
  static String get myBookingsDuration30min => _myBookingsDuration30min.tr();

  static const String _myBookingsCurrencyRiyal = 'my_bookings_currency_riyal';
  static String get myBookingsCurrencyRiyal => _myBookingsCurrencyRiyal.tr();

  static const String _bookingDetailsOrderNumberLabel = 'booking_details_order_number_label';
  static String get bookingDetailsOrderNumberLabel => _bookingDetailsOrderNumberLabel.tr();

  static const String _bookingDetailsOrderNumberSample = 'booking_details_order_number_sample';
  static String get bookingDetailsOrderNumberSample => _bookingDetailsOrderNumberSample.tr();

  static const String _bookingDetailsTimeSample = 'booking_details_time_sample';
  static String get bookingDetailsTimeSample => _bookingDetailsTimeSample.tr();

  static const String _bookingDetailsLocationLabel = 'booking_details_location_label';
  static String get bookingDetailsLocationLabel => _bookingDetailsLocationLabel.tr();

  static const String _bookingDetailsLocationSample = 'booking_details_location_sample';
  static String get bookingDetailsLocationSample => _bookingDetailsLocationSample.tr();

  static const String _bookingDetailsNotesTitle = 'booking_details_notes_title';
  static String get bookingDetailsNotesTitle => _bookingDetailsNotesTitle.tr();

  static const String _bookingDetailsNotesSample = 'booking_details_notes_sample';
  static String get bookingDetailsNotesSample => _bookingDetailsNotesSample.tr();

  static const String _bookingStatusPendingBanner = 'booking_status_pending_banner';
  static String get bookingStatusPendingBanner => _bookingStatusPendingBanner.tr();

  static const String _bookingStatusApprovedBanner = 'booking_status_approved_banner';
  static String get bookingStatusApprovedBanner => _bookingStatusApprovedBanner.tr();

  static const String _bookingStatusExtraInvoiceBanner = 'booking_status_extra_invoice_banner';
  static String get bookingStatusExtraInvoiceBanner => _bookingStatusExtraInvoiceBanner.tr();

  static const String _bookingStatusCancelledReasonTitle = 'booking_status_cancelled_reason_title';
  static String get bookingStatusCancelledReasonTitle => _bookingStatusCancelledReasonTitle.tr();

  static const String _bookingStatusCancelledReasonSample = 'booking_status_cancelled_reason_sample';
  static String get bookingStatusCancelledReasonSample => _bookingStatusCancelledReasonSample.tr();

  static const String _bookingActionGoToPayment = 'booking_action_go_to_payment';
  static String get bookingActionGoToPayment => _bookingActionGoToPayment.tr();

  static const String _bookingInvoiceSummaryTitle = 'booking_invoice_summary_title';
  static String get bookingInvoiceSummaryTitle => _bookingInvoiceSummaryTitle.tr();

  static const String _bookingInvoiceOrderPrice = 'booking_invoice_order_price';
  static String get bookingInvoiceOrderPrice => _bookingInvoiceOrderPrice.tr();

  static const String _bookingInvoiceVat = 'booking_invoice_vat';
  static String get bookingInvoiceVat => _bookingInvoiceVat.tr();

  static const String _bookingInvoiceTotal = 'booking_invoice_total';
  static String get bookingInvoiceTotal => _bookingInvoiceTotal.tr();

  static const String _bookingInvoiceProviderPrice = 'booking_invoice_provider_price';
  static String get bookingInvoiceProviderPrice => _bookingInvoiceProviderPrice.tr();

  static const String _bookingInvoiceVisitPrice = 'booking_invoice_visit_price';
  static String get bookingInvoiceVisitPrice => _bookingInvoiceVisitPrice.tr();

  static const String _paymentScreenTitle = 'payment_screen_title';
  static String get paymentScreenTitle => _paymentScreenTitle.tr();

  static const String _paymentMethodTitle = 'payment_method_title';
  static String get paymentMethodTitle => _paymentMethodTitle.tr();

  static const String _paymentMethodElectronic = 'payment_method_electronic';
  static String get paymentMethodElectronic => _paymentMethodElectronic.tr();

  static const String _paymentMethodSecureSubtitle = 'payment_method_secure_subtitle';
  static String get paymentMethodSecureSubtitle => _paymentMethodSecureSubtitle.tr();

  static const String _paymentWarningMessage = 'payment_warning_message';
  static String get paymentWarningMessage => _paymentWarningMessage.tr();

  static const String _paymentPayNowBtn = 'payment_pay_now_btn';
  static String get paymentPayNowBtn => _paymentPayNowBtn.tr();

  static const String _paymentSuccessTitle = 'payment_success_title';
  static String get paymentSuccessTitle => _paymentSuccessTitle.tr();

  static const String _paymentSuccessDownloadInvoice = 'payment_success_download_invoice';
  static String get paymentSuccessDownloadInvoice => _paymentSuccessDownloadInvoice.tr();

  static const String _paymentSuccessBackHome = 'payment_success_back_home';
  static String get paymentSuccessBackHome => _paymentSuccessBackHome.tr();

  static const String _bookingDetailsViewInvoice = 'booking_details_view_invoice';
  static String get bookingDetailsViewInvoice => _bookingDetailsViewInvoice.tr();

  static const String _bookingCancelAction = 'booking_cancel_action';
  static String get bookingCancelAction => _bookingCancelAction.tr();

  static const String _bookingCancelSheetTitle = 'booking_cancel_sheet_title';
  static String get bookingCancelSheetTitle => _bookingCancelSheetTitle.tr();

  static const String _bookingCancelSheetSubtitle = 'booking_cancel_sheet_subtitle';
  static String get bookingCancelSheetSubtitle => _bookingCancelSheetSubtitle.tr();

  static const String _bookingCancelReasonLabel = 'booking_cancel_reason_label';
  static String get bookingCancelReasonLabel => _bookingCancelReasonLabel.tr();

  static const String _bookingCancelReasonHint = 'booking_cancel_reason_hint';
  static String get bookingCancelReasonHint => _bookingCancelReasonHint.tr();

  static const String _bookingCancelSendBtn = 'booking_cancel_send_btn';
  static String get bookingCancelSendBtn => _bookingCancelSendBtn.tr();

  static const String _addBookingProviderSample = 'add_booking_provider_sample';
  static String get addBookingProviderSample => _addBookingProviderSample.tr();

  static const String _addBookingProviderPhoneSample = 'add_booking_provider_phone_sample';
  static String get addBookingProviderPhoneSample => _addBookingProviderPhoneSample.tr();

  static const String _addBookingProviderLocationSample = 'add_booking_provider_location_sample';
  static String get addBookingProviderLocationSample => _addBookingProviderLocationSample.tr();

  static const String _addBookingServiceTitleSample = 'add_booking_service_title_sample';
  static String get addBookingServiceTitleSample => _addBookingServiceTitleSample.tr();

  static const String _addBookingServiceDescriptionSample = 'add_booking_service_description_sample';
  static String get addBookingServiceDescriptionSample => _addBookingServiceDescriptionSample.tr();

  static const String _addBookingDateSample = 'add_booking_date_sample';
  static String get addBookingDateSample => _addBookingDateSample.tr();

  static const String _addBookingPriceLabel = 'add_booking_price_label';
  static String get addBookingPriceLabel => _addBookingPriceLabel.tr();

  static const String _notificationsDeleteAll = 'notifications_delete_all';
  static String get notificationsDeleteAll => _notificationsDeleteAll.tr();

  static const String _notifDeleteOneConfirm = 'notif_delete_one_confirm';
  static String get notifDeleteOneConfirm => _notifDeleteOneConfirm.tr();

  static const String _notifDeleteAllConfirm = 'notif_delete_all_confirm';
  static String get notifDeleteAllConfirm => _notifDeleteAllConfirm.tr();

  static const String _notifDeleteOneSuccess = 'notif_delete_one_success';
  static String get notifDeleteOneSuccess => _notifDeleteOneSuccess.tr();

  static const String _notifDeleteAllSuccess = 'notif_delete_all_success';
  static String get notifDeleteAllSuccess => _notifDeleteAllSuccess.tr();

  static const String _notifEmptyState = 'notif_empty_state';
  static String get notifEmptyState => _notifEmptyState.tr();

  static const String _notifDeleteBtn = 'notif_delete_btn';
  static String get notifDeleteBtn => _notifDeleteBtn.tr();

  static const String _notificationBookingTitle = 'notification_booking_title';
  static String get notificationBookingTitle => _notificationBookingTitle.tr();

  static const String _notificationBookingBody = 'notification_booking_body';
  static String get notificationBookingBody => _notificationBookingBody.tr();

  static const String _notificationTimeAgo2h = 'notification_time_ago_2h';
  static String get notificationTimeAgo2h => _notificationTimeAgo2h.tr();

  static const String _notifGeneralTitle = 'notif_general_title';
  static String get notifGeneralTitle => _notifGeneralTitle.tr();

  static const String _notifCardTitle = 'notif_card_title';
  static String get notifCardTitle => _notifCardTitle.tr();

  static const String _notifCardDesc = 'notif_card_desc';
  static String get notifCardDesc => _notifCardDesc.tr();

  static const String _notifSampleDate = 'notif_sample_date';
  static String get notifSampleDate => _notifSampleDate.tr();

  static const String _searchHelperTitle = 'search_helper_title';
  static String get searchHelperTitle => _searchHelperTitle.tr();

  static const String _mapPinStatusOpen = 'map_pin_status_open';
  static String get mapPinStatusOpen => _mapPinStatusOpen.tr();

  static const String _mapPinCarWash = 'map_pin_car_wash';
  static String get mapPinCarWash => _mapPinCarWash.tr();

  static const String _mapPinSchoolLabel = 'map_pin_school_label';
  static String get mapPinSchoolLabel => _mapPinSchoolLabel.tr();

  static const String _mapPinRestaurant = 'map_pin_restaurant';
  static String get mapPinRestaurant => _mapPinRestaurant.tr();

  static const String _mapPinMaintenanceCenter = 'map_pin_maintenance_center';
  static String get mapPinMaintenanceCenter => _mapPinMaintenanceCenter.tr();

  static const String _changePhoneNewTitle = 'change_phone_new_title';
  static String get changePhoneNewTitle => _changePhoneNewTitle.tr();

  static const String _changePhoneNewSubtitle = 'change_phone_new_subtitle';
  static String get changePhoneNewSubtitle => _changePhoneNewSubtitle.tr();

  static const String _changePhoneNewLabel = 'change_phone_new_label';
  static String get changePhoneNewLabel => _changePhoneNewLabel.tr();

  static const String _changePhoneOtpOldSubtitle = 'change_phone_otp_old_subtitle';
  static String get changePhoneOtpOldSubtitle => _changePhoneOtpOldSubtitle.tr();

  static const String _changePhoneOtpNewSubtitle = 'change_phone_otp_new_subtitle';
  static String get changePhoneOtpNewSubtitle => _changePhoneOtpNewSubtitle.tr();

  static const String _changePhoneSuccess = 'change_phone_success';
  static String get changePhoneSuccess => _changePhoneSuccess.tr();

  static const String _deleteAccountConfirmQuestion = 'delete_account_confirm_question';
  static String get deleteAccountConfirmQuestion => _deleteAccountConfirmQuestion.tr();

  static const String _deleteAccountReasonLabel = 'delete_account_reason_label';
  static String get deleteAccountReasonLabel => _deleteAccountReasonLabel.tr();

  static const String _deleteAccountReasonHint = 'delete_account_reason_hint';
  static String get deleteAccountReasonHint => _deleteAccountReasonHint.tr();

  static const String _editProfileTitle = 'edit_profile_title';
  static String get editProfileTitle => _editProfileTitle.tr();

  static const String _editProfileNameLabel = 'edit_profile_name_label';
  static String get editProfileNameLabel => _editProfileNameLabel.tr();

  static const String _editProfileSaveChanges = 'edit_profile_save_changes';
  static String get editProfileSaveChanges => _editProfileSaveChanges.tr();

  static const String _editProfileSampleName = 'edit_profile_sample_name';
  static String get editProfileSampleName => _editProfileSampleName.tr();

  static const String _contactUsSuccessTitle = 'contact_us_success_title';
  static String get contactUsSuccessTitle => _contactUsSuccessTitle.tr();

  static const String _contactUsSuccessDesc = 'contact_us_success_desc';
  static String get contactUsSuccessDesc => _contactUsSuccessDesc.tr();

  static const String _complaintSuccessTitle = 'complaint_success_title';
  static String get complaintSuccessTitle => _complaintSuccessTitle.tr();

  static const String _complaintSuccessDesc = 'complaint_success_desc';
  static String get complaintSuccessDesc => _complaintSuccessDesc.tr();

  static const String _complaintsSheetTitle = 'complaints_sheet_title';
  static String get complaintsSheetTitle => _complaintsSheetTitle.tr();

  static const String _complaintsSheetSubtitle = 'complaints_sheet_subtitle';
  static String get complaintsSheetSubtitle => _complaintsSheetSubtitle.tr();

  static const String _complaintsSheetPlaceholder = 'complaints_sheet_placeholder';
  static String get complaintsSheetPlaceholder => _complaintsSheetPlaceholder.tr();

  static const String _complaintsProcessed = 'complaints_processed';
  static String get complaintsProcessed => _complaintsProcessed.tr();

  static const String _complaintsNumberFormat = 'complaints_number_format';
  static String get complaintsNumberFormat => _complaintsNumberFormat.tr();

  static const String _complaintsSampleProblem1 = 'complaints_sample_problem_1';
  static String get complaintsSampleProblem1 => _complaintsSampleProblem1.tr();

  static const String _complaintsSampleProblem2 = 'complaints_sample_problem_2';
  static String get complaintsSampleProblem2 => _complaintsSampleProblem2.tr();

  static const String _complaintsSampleDate = 'complaints_sample_date';
  static String get complaintsSampleDate => _complaintsSampleDate.tr();

  static const String _complaintsSampleAdminReply = 'complaints_sample_admin_reply';
  static String get complaintsSampleAdminReply => _complaintsSampleAdminReply.tr();

  static const String _offerDetailsTitle = 'offer_details_title';
  static String get offerDetailsTitle => _offerDetailsTitle.tr();

  static const String _offerDetailsCreatedLabel = 'offer_details_created_label';
  static String get offerDetailsCreatedLabel => _offerDetailsCreatedLabel.tr();

  static const String _offerDetailsExpiryLabel = 'offer_details_expiry_label';
  static String get offerDetailsExpiryLabel => _offerDetailsExpiryLabel.tr();

  static const String _offerDetailsSampleDate = 'offer_details_sample_date';
  static String get offerDetailsSampleDate => _offerDetailsSampleDate.tr();

  static const String _offerDetailsSamplePrice = 'offer_details_sample_price';
  static String get offerDetailsSamplePrice => _offerDetailsSamplePrice.tr();

  static const String _inquirySuccessTitle = 'inquiry_success_title';
  static String get inquirySuccessTitle => _inquirySuccessTitle.tr();

  static const String _inquirySuccessDesc = 'inquiry_success_desc';
  static String get inquirySuccessDesc => _inquirySuccessDesc.tr();

  static const String _chatInputPlaceholder = 'chat_input_placeholder';
  static String get chatInputPlaceholder => _chatInputPlaceholder.tr();

  static const String _chatListTitle = 'chat_list_title';
  static String get chatListTitle => _chatListTitle.tr();

  static const String _chatSampleName = 'chat_sample_name';
  static String get chatSampleName => _chatSampleName.tr();

  static const String _chatSampleOrder = 'chat_sample_order';
  static String get chatSampleOrder => _chatSampleOrder.tr();

  static const String _chatSampleTime = 'chat_sample_time';
  static String get chatSampleTime => _chatSampleTime.tr();

  static const String _chatSampleMessageTime = 'chat_sample_message_time';
  static String get chatSampleMessageTime => _chatSampleMessageTime.tr();

  static const String _chatSampleProductName = 'chat_sample_product_name';
  static String get chatSampleProductName => _chatSampleProductName.tr();

  static const String _chatSampleProductDesc = 'chat_sample_product_desc';
  static String get chatSampleProductDesc => _chatSampleProductDesc.tr();

  static const String _chatSampleFirstMsg = 'chat_sample_first_msg';
  static String get chatSampleFirstMsg => _chatSampleFirstMsg.tr();

  static const String _moreSendInquiry = 'more_send_inquiry';
  static String get moreSendInquiry => _moreSendInquiry.tr();

  static const String _conversations = 'conversations';
  static String get conversations => _conversations.tr();

  static const String _moreContactUs = 'more_contact_us';
  static String get moreContactUs => _moreContactUs.tr();

  static const String _moreComplaintsFiled = 'more_complaints_filed';
  static String get moreComplaintsFiled => _moreComplaintsFiled.tr();

  static const String _moreSettingsLabel = 'more_settings_label';
  static String get moreSettingsLabel => _moreSettingsLabel.tr();

  static const String _moreTermsConditions = 'more_terms_conditions';
  static String get moreTermsConditions => _moreTermsConditions.tr();

  static const String _profileViewPhoneLabel = 'profile_view_phone_label';
  static String get profileViewPhoneLabel => _profileViewPhoneLabel.tr();

  static const String _profileViewSamplePhone = 'profile_view_sample_phone';
  static String get profileViewSamplePhone => _profileViewSamplePhone.tr();

  static const String _profileViewSampleName = 'profile_view_sample_name';
  static String get profileViewSampleName => _profileViewSampleName.tr();

  static const String _logoutConfirmQuestion = 'logout_confirm_question';
  static String get logoutConfirmQuestion => _logoutConfirmQuestion.tr();

  static const String _addInquiryTitleLabel = 'add_inquiry_title_label';
  static String get addInquiryTitleLabel => _addInquiryTitleLabel.tr();

  static const String _addInquiryTitleHint = 'add_inquiry_title_hint';
  static String get addInquiryTitleHint => _addInquiryTitleHint.tr();

  static const String _privateInquirySubtitle = 'private_inquiry_subtitle';
  static String get privateInquirySubtitle => _privateInquirySubtitle.tr();

  static const String _filterSheetTitle = 'filter_sheet_title';
  static String get filterSheetTitle => _filterSheetTitle.tr();

  static const String _filterSheetSubtitle = 'filter_sheet_subtitle';
  static String get filterSheetSubtitle => _filterSheetSubtitle.tr();

  static const String _filterOptionClosest = 'filter_option_closest';
  static String get filterOptionClosest => _filterOptionClosest.tr();

  static const String _filterOptionHighestPrice = 'filter_option_highest_price';
  static String get filterOptionHighestPrice => _filterOptionHighestPrice.tr();

  static const String _filterOptionLowestPrice = 'filter_option_lowest_price';
  static String get filterOptionLowestPrice => _filterOptionLowestPrice.tr();

  static const String _appointmentChooseSuitableDate = 'appointment_choose_suitable_date';
  static String get appointmentChooseSuitableDate => _appointmentChooseSuitableDate.tr();

  static const String _appointmentAvailableTimes = 'appointment_available_times';
  static String get appointmentAvailableTimes => _appointmentAvailableTimes.tr();

  static const String _appointmentNotesOptionalHint = 'appointment_notes_optional_hint';
  static String get appointmentNotesOptionalHint => _appointmentNotesOptionalHint.tr();

  static const String _appointmentCancelPolicy = 'appointment_cancel_policy';
  static String get appointmentCancelPolicy => _appointmentCancelPolicy.tr();

  static const String _appointmentConfirmBooking = 'appointment_confirm_booking';
  static String get appointmentConfirmBooking => _appointmentConfirmBooking.tr();

  static const String _weekdaySundayShort = 'weekday_sunday_short';
  static String get weekdaySundayShort => _weekdaySundayShort.tr();

  static const String _weekdayMondayShort = 'weekday_monday_short';
  static String get weekdayMondayShort => _weekdayMondayShort.tr();

  static const String _weekdayTuesdayShort = 'weekday_tuesday_short';
  static String get weekdayTuesdayShort => _weekdayTuesdayShort.tr();

  static const String _weekdayWednesdayShort = 'weekday_wednesday_short';
  static String get weekdayWednesdayShort => _weekdayWednesdayShort.tr();

  static const String _weekdayThursdayShort = 'weekday_thursday_short';
  static String get weekdayThursdayShort => _weekdayThursdayShort.tr();

  static const String _weekdayFridayShort = 'weekday_friday_short';
  static String get weekdayFridayShort => _weekdayFridayShort.tr();

  static const String _weekdaySaturdayShort = 'weekday_saturday_short';
  static String get weekdaySaturdayShort => _weekdaySaturdayShort.tr();

  static const String _monthDecemberShort = 'month_december_short';
  static String get monthDecemberShort => _monthDecemberShort.tr();

  static const String _timePeriodAm = 'time_period_am';
  static String get timePeriodAm => _timePeriodAm.tr();

  static const String _timePeriodPm = 'time_period_pm';
  static String get timePeriodPm => _timePeriodPm.tr();

  static const String _chatActiveNow = 'chat_active_now';
  static String get chatActiveNow => _chatActiveNow.tr();

  static const String _chatMessageInquiry = 'chat_message_inquiry';
  static String get chatMessageInquiry => _chatMessageInquiry.tr();

  static const String _chatMessageReply = 'chat_message_reply';
  static String get chatMessageReply => _chatMessageReply.tr();

  static const String _faqUserAhmedSample = 'faq_user_ahmed_sample';
  static String get faqUserAhmedSample => _faqUserAhmedSample.tr();

  static const String _faqQuestionSample = 'faq_question_sample';
  static String get faqQuestionSample => _faqQuestionSample.tr();

  static const String _faqRepliesCount = 'faq_replies_count';
  static String get faqRepliesCount => _faqRepliesCount.tr();

  static const String _faqDateSample = 'faq_date_sample';
  static String get faqDateSample => _faqDateSample.tr();

  static const String _localizationPickTitle = 'localization_pick_title';
  static String get localizationPickTitle => _localizationPickTitle.tr();

  static const String _localizationPickSubtitle = 'localization_pick_subtitle';
  static String get localizationPickSubtitle => _localizationPickSubtitle.tr();

  static const String _localizationPickFieldLabel = 'localization_pick_field_label';
  static String get localizationPickFieldLabel => _localizationPickFieldLabel.tr();

  static const String _localizationPickFieldHint = 'localization_pick_field_hint';
  static String get localizationPickFieldHint => _localizationPickFieldHint.tr();

  static const String _localizationConfirmBtn = 'localization_confirm_btn';
  static String get localizationConfirmBtn => _localizationConfirmBtn.tr();

  static const String _profileActiveNow = 'profile_active_now';
  static String get profileActiveNow => _profileActiveNow.tr();

  static const String _profileCall = 'profile_call';
  static String get profileCall => _profileCall.tr();

  static const String _profileChat = 'profile_chat';
  static String get profileChat => _profileChat.tr();

  static const String _profileBookAction = 'profile_book_action';
  static String get profileBookAction => _profileBookAction.tr();

  static const String _profileReviewHighQuality = 'profile_review_high_quality';
  static String get profileReviewHighQuality => _profileReviewHighQuality.tr();

  static const String _profileReviewAmazing = 'profile_review_amazing';
  static String get profileReviewAmazing => _profileReviewAmazing.tr();

  static const String _profileReviewWonderful = 'profile_review_wonderful';
  static String get profileReviewWonderful => _profileReviewWonderful.tr();

  static const String _bookingSuccessSheetTitle = 'booking_success_sheet_title';
  static String get bookingSuccessSheetTitle => _bookingSuccessSheetTitle.tr();

  static const String _bookingSuccessSheetDesc = 'booking_success_sheet_desc';
  static String get bookingSuccessSheetDesc => _bookingSuccessSheetDesc.tr();

  static const String _rateSheetTitle = 'rate_sheet_title';
  static String get rateSheetTitle => _rateSheetTitle.tr();

  static const String _rateSheetLabel = 'rate_sheet_label';
  static String get rateSheetLabel => _rateSheetLabel.tr();

  static const String _rateSheetHint = 'rate_sheet_hint';
  static String get rateSheetHint => _rateSheetHint.tr();

  static const String _reportSheetTitle = 'report_sheet_title';
  static String get reportSheetTitle => _reportSheetTitle.tr();

  static const String _reportSheetDesc = 'report_sheet_desc';
  static String get reportSheetDesc => _reportSheetDesc.tr();

  static const String _reportSheetLabel = 'report_sheet_label';
  static String get reportSheetLabel => _reportSheetLabel.tr();

  static const String _reportSheetHint = 'report_sheet_hint';
  static String get reportSheetHint => _reportSheetHint.tr();

  static const String _sendButton = 'send_button';
  static String get sendButton => _sendButton.tr();

  static const String _presentersTitle = 'presenters_title';
  static String get presentersTitle => _presentersTitle.tr();

  static const String _presenterSearchHint = 'presenter_search_hint';
  static String get presenterSearchHint => _presenterSearchHint.tr();

  static const String _presenterBook = 'presenter_book';
  static String get presenterBook => _presenterBook.tr();

  static const String _presenterOfferLabel = 'presenter_offer_label';
  static String get presenterOfferLabel => _presenterOfferLabel.tr();

  static const String _presenterOfferDesc = 'presenter_offer_desc';
  static String get presenterOfferDesc => _presenterOfferDesc.tr();

  static const String _presenterPriceLabel = 'presenter_price_label';
  static String get presenterPriceLabel => _presenterPriceLabel.tr();

  static const String _presenterWorkingHours = 'presenter_working_hours';
  static String get presenterWorkingHours => _presenterWorkingHours.tr();

  static const String _presenterAddressSample = 'presenter_address_sample';
  static String get presenterAddressSample => _presenterAddressSample.tr();

  static const String _presenterReviewsTitle = 'presenter_reviews_title';
  static String get presenterReviewsTitle => _presenterReviewsTitle.tr();

  static const String _presenterReport = 'presenter_report';
  static String get presenterReport => _presenterReport.tr();

  static const String _presenterRate = 'presenter_rate';
  static String get presenterRate => _presenterRate.tr();

  static const String _mapSearchHint = 'map_search_hint';
  static String get mapSearchHint => _mapSearchHint.tr();

  static const String _myBookingTitle = 'my_booking_title';
  static String get myBookingTitle => _myBookingTitle.tr();

  static const String _myBookingEmptyTitle = 'my_booking_empty_title';
  static String get myBookingEmptyTitle => _myBookingEmptyTitle.tr();

  static const String _myBookingEmptyDesc = 'my_booking_empty_desc';
  static String get myBookingEmptyDesc => _myBookingEmptyDesc.tr();

  static const String _myBookingBrowse = 'my_booking_browse';
  static String get myBookingBrowse => _myBookingBrowse.tr();

  static const String _searchScreenTitle = 'search_screen_title';
  static String get searchScreenTitle => _searchScreenTitle.tr();

  static const String _searchRecent = 'search_recent';
  static String get searchRecent => _searchRecent.tr();

  static const String _searchSuggestions = 'search_suggestions';
  static String get searchSuggestions => _searchSuggestions.tr();

  static const String _filterTitle = 'filter_title';
  static String get filterTitle => _filterTitle.tr();

  static const String _filterCategory = 'filter_category';
  static String get filterCategory => _filterCategory.tr();

  static const String _filterDistance = 'filter_distance';
  static String get filterDistance => _filterDistance.tr();

  static const String _filterRating = 'filter_rating';
  static String get filterRating => _filterRating.tr();

  static const String _filterApply = 'filter_apply';
  static String get filterApply => _filterApply.tr();

  static const String _filterReset = 'filter_reset';
  static String get filterReset => _filterReset.tr();

  static const String _appointmentTitle = 'appointment_title';
  static String get appointmentTitle => _appointmentTitle.tr();

  static const String _appointmentDateLabel = 'appointment_date_label';
  static String get appointmentDateLabel => _appointmentDateLabel.tr();

  static const String _appointmentTimeLabel = 'appointment_time_label';
  static String get appointmentTimeLabel => _appointmentTimeLabel.tr();

  static const String _appointmentNotesLabel = 'appointment_notes_label';
  static String get appointmentNotesLabel => _appointmentNotesLabel.tr();

  static const String _appointmentNotesHint = 'appointment_notes_hint';
  static String get appointmentNotesHint => _appointmentNotesHint.tr();

  static const String _appointmentBookNow = 'appointment_book_now';
  static String get appointmentBookNow => _appointmentBookNow.tr();

  static const String _appointmentSuccess = 'appointment_success';
  static String get appointmentSuccess => _appointmentSuccess.tr();

  static const String _chatTitle = 'chat_title';
  static String get chatTitle => _chatTitle.tr();

  static const String _chatSend = 'chat_send';
  static String get chatSend => _chatSend.tr();

  static const String _chatTypeMessage = 'chat_type_message';
  static String get chatTypeMessage => _chatTypeMessage.tr();

  static const String _chatToday = 'chat_today';
  static String get chatToday => _chatToday.tr();

  static const String _notificationsScreenTitle = 'notifications_screen_title';
  static String get notificationsScreenTitle => _notificationsScreenTitle.tr();

  static const String _notificationsEmpty = 'notifications_empty';
  static String get notificationsEmpty => _notificationsEmpty.tr();

  static const String _faqScreenTitle = 'faq_screen_title';
  static String get faqScreenTitle => _faqScreenTitle.tr();

  static const String _faqSubtitle = 'faq_subtitle';
  static String get faqSubtitle => _faqSubtitle.tr();

  static const String _faqAddQuestion = 'faq_add_question';
  static String get faqAddQuestion => _faqAddQuestion.tr();

  static const String _inquiriesTitle = 'inquiries_title';
  static String get inquiriesTitle => _inquiriesTitle.tr();

  static const String _inquiriesSubtitle = 'inquiries_subtitle';
  static String get inquiriesSubtitle => _inquiriesSubtitle.tr();

  static const String _inquiriesRepliesCount = 'inquiries_replies_count';
  static String get inquiriesRepliesCount => _inquiriesRepliesCount.tr();

  static const String _inquiryReplyUserSample = 'inquiry_reply_user_sample';
  static String get inquiryReplyUserSample => _inquiryReplyUserSample.tr();

  static const String _inquiryReplyTextSample = 'inquiry_reply_text_sample';
  static String get inquiryReplyTextSample => _inquiryReplyTextSample.tr();

  static const String _addInquiryTitle = 'add_inquiry_title';
  static String get addInquiryTitle => _addInquiryTitle.tr();

  static const String _addInquirySubtitle = 'add_inquiry_subtitle';
  static String get addInquirySubtitle => _addInquirySubtitle.tr();

  static const String _addInquiryProviderTypeLabel = 'add_inquiry_provider_type_label';
  static String get addInquiryProviderTypeLabel => _addInquiryProviderTypeLabel.tr();

  static const String _addInquiryProviderTypeHint = 'add_inquiry_provider_type_hint';
  static String get addInquiryProviderTypeHint => _addInquiryProviderTypeHint.tr();

  static const String _addInquiryDescriptionLabel = 'add_inquiry_description_label';
  static String get addInquiryDescriptionLabel => _addInquiryDescriptionLabel.tr();

  static const String _addInquiryDescriptionHint = 'add_inquiry_description_hint';
  static String get addInquiryDescriptionHint => _addInquiryDescriptionHint.tr();

  static const String _addInquiryAttachmentsLabel = 'add_inquiry_attachments_label';
  static String get addInquiryAttachmentsLabel => _addInquiryAttachmentsLabel.tr();

  static const String _addInquiryAttachmentsBtn = 'add_inquiry_attachments_btn';
  static String get addInquiryAttachmentsBtn => _addInquiryAttachmentsBtn.tr();

  static const String _addInquiryProvidersLabel = 'add_inquiry_providers_label';
  static String get addInquiryProvidersLabel => _addInquiryProvidersLabel.tr();

  static const String _addInquiryProvidersNearest = 'add_inquiry_providers_nearest';
  static String get addInquiryProvidersNearest => _addInquiryProvidersNearest.tr();

  static const String _addInquiryProvidersAll = 'add_inquiry_providers_all';
  static String get addInquiryProvidersAll => _addInquiryProvidersAll.tr();

  static const String _addInquiryOrSpecifyArea = 'add_inquiry_or_specify_area';
  static String get addInquiryOrSpecifyArea => _addInquiryOrSpecifyArea.tr();

  static const String _addInquiryCityHint = 'add_inquiry_city_hint';
  static String get addInquiryCityHint => _addInquiryCityHint.tr();

  static const String _addInquirySubmit = 'add_inquiry_submit';
  static String get addInquirySubmit => _addInquirySubmit.tr();

  static const String _addInquirySuccessTitle = 'add_inquiry_success_title';
  static String get addInquirySuccessTitle => _addInquirySuccessTitle.tr();

  static const String _addInquirySuccessSubtitle = 'add_inquiry_success_subtitle';
  static String get addInquirySuccessSubtitle => _addInquirySuccessSubtitle.tr();

  static const String _offersTitle = 'offers_title';
  static String get offersTitle => _offersTitle.tr();

  static const String _offerDescriptionSample = 'offer_description_sample';
  static String get offerDescriptionSample => _offerDescriptionSample.tr();

  static const String _offerDurationTwoDays = 'offer_duration_two_days';
  static String get offerDurationTwoDays => _offerDurationTwoDays.tr();

  static const String _localizationTitle = 'localization_title';
  static String get localizationTitle => _localizationTitle.tr();

  static const String _localizationConfirm = 'localization_confirm';
  static String get localizationConfirm => _localizationConfirm.tr();

  static const String _localizationSearchHint = 'localization_search_hint';
  static String get localizationSearchHint => _localizationSearchHint.tr();

}
