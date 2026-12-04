// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get templatesEmpty =>
      'Nenhum modelo. Crie um com + ou adicione os modelos padrão nas configurações.';

  @override
  String get generateKeyFile => 'Gerar arquivo de chave';

  @override
  String get errorCreateKeyFile =>
      'Não foi possível salvar e verificar o arquivo de chave.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Do sistema';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Início';

  @override
  String get navigationGenerate => 'Gerar';

  @override
  String get navigationCheck => 'Verificar';

  @override
  String get demoDatabaseSubtitle =>
      'Banco de dados de exemplo · Senha: demo1234';

  @override
  String get demoDatabasePassword => 'Senha de exemplo: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Remover banco de dados de exemplo';

  @override
  String get demoDatabaseRemoveMessage =>
      'Remover o banco de dados de exemplo? Não será possível restaurá-lo.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Desativar “Lembrar arquivos recentes” também removerá o banco de dados de exemplo, sem possibilidade de restauração. Continuar?';

  @override
  String get demoDatabaseRemoveConfirm => 'Confirmar';

  @override
  String get fileSelectTitle => 'Abrir banco de dados';

  @override
  String get fileSelectOpenMenu => 'Ações do banco de dados';

  @override
  String get fileSelectOpenFile => 'Abrir arquivo';

  @override
  String get fileSelectNewDatabase => 'Novo banco';

  @override
  String get fileSelectRecentFiles => 'Arquivos recentes';

  @override
  String get fileSelectNoRecent =>
      'Nenhum arquivo recente. Abra um banco de dados KeePass (.kdbx) para começar.';

  @override
  String get fileSelectRemove => 'Remover dos arquivos recentes';

  @override
  String get remoteOpenTitle => 'Abrir do servidor';

  @override
  String get remoteServerType => 'Tipo de servidor';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Endereço';

  @override
  String get remoteAddressHintWebDav => 'https://servidor/pasta/';

  @override
  String get remoteAddressHintCloud => 'https://servidor';

  @override
  String get remoteUserName => 'Nome de usuário';

  @override
  String get remotePassword => 'Senha';

  @override
  String get remoteRemember => 'Lembrar as credenciais';

  @override
  String get remoteRememberHint =>
      'As credenciais são salvas no armazenamento seguro do dispositivo. Caso contrário, serão solicitadas sempre que você abrir o arquivo.';

  @override
  String get remoteConnect => 'Conectar';

  @override
  String get remoteUp => 'Pasta superior';

  @override
  String get remoteEmptyFolder => 'Pasta vazia';

  @override
  String get remoteCancel => 'Cancelar';

  @override
  String get remoteSignIn => 'Entrar';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Entrar em $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'O servidor rejeitou o nome de usuário ou a senha.';

  @override
  String get remoteCertificateTitle => 'Certificado não reconhecido';

  @override
  String remoteCertificateBody(String server) {
    return 'O sistema não reconhece o certificado de $server. Aceite-o somente se esta impressão digital SHA-256 corresponder à do seu servidor:';
  }

  @override
  String get remoteCertificateAccept => 'Aceitar';

  @override
  String get errorRemoteAuth =>
      'O servidor rejeitou o nome de usuário ou a senha.';

  @override
  String get errorRemoteUnreachable =>
      'Servidor inacessível. Verifique a conexão e o endereço.';

  @override
  String get errorRemoteNotFound =>
      'Arquivo ou pasta não encontrado no servidor.';

  @override
  String errorRemoteServer(int status) {
    return 'O servidor retornou um erro ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Use um endereço https:// para que a conexão seja criptografada.';

  @override
  String get errorRemoteCanceled => 'Acesso ao servidor cancelado.';

  @override
  String get errorRemoteAddress => 'Endereço inválido.';

  @override
  String get unlockPassword => 'Senha mestra';

  @override
  String get unlockShowPassword => 'Mostrar senha';

  @override
  String get unlockHidePassword => 'Ocultar senha';

  @override
  String get unlockKeyFile => 'Arquivo de chave';

  @override
  String get unlockNoKeyFile => 'Nenhum arquivo de chave';

  @override
  String get unlockChooseKeyFile => 'Escolher arquivo de chave';

  @override
  String get unlockRemoveKeyFile => 'Remover arquivo de chave';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockInProgress => 'Desbloqueando…';

  @override
  String get errorInvalidCredentials => 'Senha ou arquivo de chave incorreto.';

  @override
  String get errorFileCorrupted =>
      'O arquivo está danificado ou não é um banco de dados KeePass.';

  @override
  String get errorUnsupported =>
      'Formato de banco de dados ou algoritmo incompatível.';

  @override
  String get errorFileTooLarge => 'O arquivo excede o limite de 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'O banco de dados excede o limite de tamanho após a descompactação.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Os parâmetros de derivação de chave excedem os limites de memória ou processamento suportados.';

  @override
  String get errorKeyFileUnavailable =>
      'Não foi possível ler o arquivo de chave. Selecione-o novamente.';

  @override
  String get errorFileUnavailable =>
      'Não foi possível ler o banco de dados. Abra o arquivo novamente.';

  @override
  String get errorGeneric => 'Não foi possível abrir o banco de dados.';

  @override
  String get groupLock => 'Bloquear banco de dados';

  @override
  String get groupEmpty => 'Este grupo está vazio.';

  @override
  String get entryUntitled => '(sem título)';

  @override
  String get cancel => 'Cancelar';

  @override
  String get saving => 'Salvando…';

  @override
  String get searchTitle => 'Pesquisar';

  @override
  String get searchHint => 'Pesquisar entradas';

  @override
  String get searchClear => 'Limpar pesquisa';

  @override
  String get searchNoResults => 'Nenhuma entrada encontrada.';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get recentPasswordsTitle => 'Senhas recentes';

  @override
  String get settingsRecentPasswordsHint =>
      'Mostrar na tela inicial as entradas das quais você copiar um campo ou código OTP.';

  @override
  String get settingsRecentPasswordLimit => 'Número de senhas recentes';

  @override
  String get favoritesEmpty => 'Nenhuma entrada favorita.';

  @override
  String get entryFavoriteAdd => 'Adicionar aos favoritos';

  @override
  String get entryFavoriteRemove => 'Remover dos favoritos';

  @override
  String get groupAddEntry => 'Adicionar entrada ou grupo';

  @override
  String get entryTitle => 'Título';

  @override
  String get entryUserName => 'Nome de usuário';

  @override
  String get entryPassword => 'Senha';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL alternativa';

  @override
  String get entryNotes => 'Notas';

  @override
  String entryCopy(String field) {
    return 'Copiar $field';
  }

  @override
  String get entryShow => 'Mostrar';

  @override
  String get entryHide => 'Ocultar';

  @override
  String get entryHiddenValue => 'Valor oculto';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other:
          'Copiado. A área de transferência será limpa em $seconds segundos.',
      many: 'Copiado. A área de transferência será limpa em $seconds segundos.',
      one: 'Copiado. A área de transferência será limpa em $seconds segundo.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Editar';

  @override
  String get entryDelete => 'Excluir';

  @override
  String itemsSelected(int count) {
    return 'Selecionados: $count';
  }

  @override
  String get itemsSelectAll => 'Selecionar tudo';

  @override
  String get itemsSelectAllShort => 'Tudo';

  @override
  String get itemsDeleteRecycle =>
      'Mover os itens selecionados e seu conteúdo para a lixeira?';

  @override
  String get itemsDeletePermanent =>
      'Excluir permanentemente os itens selecionados e seu conteúdo? Esta ação não pode ser desfeita.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Excluir esta entrada? Ela será movida para a lixeira.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Excluir esta entrada permanentemente? Esta ação não pode ser desfeita.';

  @override
  String get entryEditTitleNew => 'Nova entrada';

  @override
  String get entryEditTitle => 'Editar entrada';

  @override
  String get entryEditSave => 'Salvar';

  @override
  String get entryEditAddField => 'Adicionar campo';

  @override
  String get entryEditFieldName => 'Nome do campo';

  @override
  String get entryEditFieldValue => 'Valor';

  @override
  String get entryEditFieldProtected => 'Protegido';

  @override
  String get entryEditRemoveField => 'Remover campo';

  @override
  String get entryEditFieldNameRequired => 'Digite um nome';

  @override
  String get entryEditFieldNameDuplicate => 'Este nome já está em uso';

  @override
  String get entryEditFieldNameReserved =>
      'Este nome está reservado para um campo padrão';

  @override
  String get entryEditDiscardTitle => 'Descartar as alterações?';

  @override
  String get entryEditDiscard => 'Descartar';

  @override
  String get entryEditKeepEditing => 'Continuar editando';

  @override
  String get errorSaveUnavailable =>
      'Não é possível salvar porque o arquivo não está mais acessível. As alterações não foram salvas.';

  @override
  String get errorSaveFailed =>
      'Falha ao salvar. As alterações não foram salvas.';

  @override
  String get errorSaveBusy => 'Já há um salvamento em andamento.';

  @override
  String get errorSaveLocked => 'O banco de dados foi bloqueado.';

  @override
  String get entryEditGenerate => 'Gerar senha';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds s';
  }

  @override
  String get entryTotpInvalid => 'Configurações de TOTP inválidas.';

  @override
  String get generatorTitle => 'Gerador de senhas';

  @override
  String get generatorUse => 'Usar';

  @override
  String get generatorRegenerate => 'Gerar novamente';

  @override
  String generatorEntropy(int bits) {
    return 'Entropia: $bits bits';
  }

  @override
  String get generatorInvalid =>
      'Escolha pelo menos um tipo de caractere ou uma quantidade de palavras.';

  @override
  String get generatorNoValue => 'Gerar uma nova senha';

  @override
  String get generatorProfile => 'Perfil';

  @override
  String get generatorProfileCustom => 'Personalizado';

  @override
  String get generatorCharacters => 'Caracteres';

  @override
  String get generatorLength => 'Comprimento';

  @override
  String get generatorUpperCase => 'Maiúsculas (A-Z)';

  @override
  String get generatorLowerCase => 'Minúsculas (a-z)';

  @override
  String get generatorDigits => 'Dígitos (0-9)';

  @override
  String get generatorMinus => 'Hífen (-)';

  @override
  String get generatorUnderline => 'Sublinhado (_)';

  @override
  String get generatorSpace => 'Espaço';

  @override
  String get generatorSpecials => 'Especiais';

  @override
  String get generatorSpecialsExtended => 'Especiais adicionais';

  @override
  String generatorBrackets(String chars) {
    return 'Parênteses e afins ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Excluir caracteres parecidos ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Pelo menos um caractere de cada grupo';

  @override
  String get generatorPassphrase => 'Frase-senha';

  @override
  String get generatorWordCount => 'Número de palavras';

  @override
  String get generatorSeparator => 'Separador';

  @override
  String get generatorCaseLower => 'minúsculas';

  @override
  String get generatorCaseUpper => 'MAIÚSCULAS';

  @override
  String get generatorCasePascal => 'Inicial maiúscula';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsDatabase => 'Banco de dados';

  @override
  String get settingsSecurity => 'Segurança';

  @override
  String get settingsDisplay => 'Aparência';

  @override
  String get settingsFiles => 'Arquivos';

  @override
  String get settingsSourceCode => 'Código-fonte';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidade';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get settingsAppVersion => 'Versão do aplicativo';

  @override
  String get settingsClipboardTimeout => 'Limpar a área de transferência após';

  @override
  String get settingsLockTimeout => 'Bloquear após inatividade';

  @override
  String get settingsLockNever => 'Nunca';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      many: '$seconds segundos',
      one: '$seconds segundo',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      many: '$minutes minutos',
      one: '$minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Bloquear quando a tela apagar';

  @override
  String get settingsLockOnScreenOffHint =>
      'No iOS, o banco de dados é bloqueado ao bloquear o dispositivo somente se houver um código de acesso definido.';

  @override
  String get settingsSecureScreen => 'Proteger tela';

  @override
  String get screenProtectionWarning =>
      'Não foi possível proteger a tela. Se continuar, o conteúdo do banco de dados poderá aparecer em capturas ou gravações de tela.';

  @override
  String get screenProtectionContinue => 'Aceitar o risco e continuar';

  @override
  String get settingsSecureScreenHint =>
      'Bloqueia capturas e gravações de tela e oculta a prévia nos aplicativos recentes.';

  @override
  String get settingsOpenNotification => 'Notificação de banco de dados aberto';

  @override
  String get settingsOpenNotificationHint =>
      'Enquanto um banco de dados estiver aberto, mostra uma notificação com a ação Bloquear.';

  @override
  String get settingsAutofill => 'Preenchimento automático';

  @override
  String get settingsAutofillOn =>
      'O KeePassMobile é o serviço de preenchimento automático';

  @override
  String get settingsAutofillOff =>
      'Toque para escolher o KeePassMobile nas configurações do sistema';

  @override
  String get autofillChooseDatabase => 'Escolher banco de dados';

  @override
  String get autofillNoRecentFiles =>
      'Nenhum banco de dados recente. Abra primeiro o banco de dados no KeePassMobile.';

  @override
  String get autofillClose => 'Fechar';

  @override
  String get autofillPickTitle => 'Escolher entrada';

  @override
  String autofillFor(String target) {
    return 'Para $target';
  }

  @override
  String get autofillMatches => 'Entradas para este aplicativo ou site';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain em $app';
  }

  @override
  String get autofillApproximateTitle => 'Confirmar destinatário';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry” corresponde apenas a um domínio relacionado ou ao texto da pesquisa. Preencher as credenciais em $target?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” está vinculada a $app. Antes de preencher as credenciais, confirme que reconhece o aplicativo instalado.';
  }

  @override
  String get autofillFillAndRememberApp => 'Lembrar';

  @override
  String get autofillSaveAndRememberApp => 'Criar entrada e lembrar aplicativo';

  @override
  String get autofillRememberAppSignature =>
      'Ao escolher “Lembrar”, os campos serão preenchidos e o certificado de assinatura do aplicativo será salvo neste dispositivo para os próximos preenchimentos.';

  @override
  String get autofillNoMatches =>
      'Nenhuma entrada encontrada. Pesquise no banco de dados abaixo.';

  @override
  String get autofillSearchAll => 'Pesquisar no banco de dados';

  @override
  String get autofillSearchHint => 'Pesquisar';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'O aplicativo $app informa que exibe o site $domain. Outro aplicativo poderia alegar o mesmo para obter as credenciais do site. Use as entradas do site somente se confiar no aplicativo.';
  }

  @override
  String get autofillUseDomainOnce => 'Usar o site desta vez';

  @override
  String get autofillUseDomainAlways => 'Sempre usar o site neste aplicativo';

  @override
  String get autofillRememberTitle => 'Lembrar a entrada?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Os campos serão preenchidos com “$entry” e a associação com $target será lembrada. O campo $field será adicionado à entrada e o banco de dados será salvo.';
  }

  @override
  String get autofillFillOnly => 'Só desta vez';

  @override
  String get autofillFillAndRemember => 'Lembrar';

  @override
  String get openNotificationChannel => 'Banco de dados aberto';

  @override
  String get openNotificationText => 'Banco de dados aberto';

  @override
  String get openNotificationLock => 'Bloquear';

  @override
  String get settingsMaskPassword => 'Ocultar senhas';

  @override
  String get settingsMaskTotp => 'Ocultar códigos TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Mostrar o nome do grupo nos resultados da pesquisa';

  @override
  String get settingsShowGroupInEntry =>
      'Mostrar o grupo nos detalhes da entrada';

  @override
  String get settingsListTextSize => 'Tamanho do texto nas listas';

  @override
  String get settingsSizeSmall => 'Pequeno';

  @override
  String get settingsSizeMedium => 'Médio';

  @override
  String get settingsSizeLarge => 'Grande';

  @override
  String get entryGroup => 'Grupo';

  @override
  String get entryCreated => 'Criação';

  @override
  String get entryModified => 'Última alteração';

  @override
  String get settingsShowUserName => 'Mostrar o nome de usuário nas listas';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Do sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsRememberRecentFiles => 'Lembrar arquivos recentes';

  @override
  String get settingsRememberKeyFile => 'Lembrar arquivo de chave';

  @override
  String get createDatabaseTitle => 'Novo banco de dados';

  @override
  String get createDatabaseConfirm => 'Confirmar senha';

  @override
  String get createDatabaseButton => 'Criar banco de dados';

  @override
  String get createDatabaseInProgress => 'Criando…';

  @override
  String get createDatabaseKeyRequired =>
      'Digite uma senha ou escolha um arquivo de chave.';

  @override
  String get createDatabaseMismatch => 'As senhas não coincidem.';

  @override
  String get createDatabaseInfo =>
      'O banco de dados usa KDBX 4, AES-256 e Argon2id (64 MiB). Em seguida, escolha onde salvá-lo.';

  @override
  String get errorCreateFailed =>
      'Não foi possível criar o banco de dados. Nenhum arquivo foi aberto.';

  @override
  String get groupMore => 'Mais ações';

  @override
  String get groupSort => 'Ordenar';

  @override
  String get groupSortAscending => 'Nome: A–Z';

  @override
  String get groupSortDescending => 'Nome: Z–A';

  @override
  String get groupSortDatabase => 'Ordem do banco de dados';

  @override
  String get groupSortModification => 'Alteração: mais recentes primeiro';

  @override
  String get groupSortCreation => 'Criação: mais antigas primeiro';

  @override
  String get dbSettingsTitle => 'Configurações do banco de dados';

  @override
  String get dbSettingsTemplatesGroup => 'Grupo de modelos de entrada';

  @override
  String get dbSettingsTemplatesNone => 'Nenhum';

  @override
  String get dbSettingsName => 'Nome do banco de dados';

  @override
  String get dbSettingsRootGroupName => 'Nome do grupo raiz';

  @override
  String get dbSettingsDefaultUserName => 'Nome de usuário padrão';

  @override
  String get dbSettingsRecycleBin => 'Lixeira';

  @override
  String get dbSettingsHistoryMaxItems =>
      'Versões no histórico de cada entrada';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Tamanho máximo do histórico de cada entrada (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'Deixe em branco para não limitar';

  @override
  String dbSettingsEncryption(int version) {
    return 'Criptografia (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Algoritmo de criptografia';

  @override
  String get dbSettingsKdf => 'Derivação de chave';

  @override
  String get dbSettingsRounds => 'Rodadas de transformação';

  @override
  String get dbSettingsMemory => 'Memória (MiB)';

  @override
  String get dbSettingsIterations => 'Iterações';

  @override
  String get dbSettingsParallelism => 'Paralelismo (threads)';

  @override
  String get dbSettingsMeasure => 'Medir o tempo de abertura';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'A abertura leva cerca de $seconds s neste dispositivo.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Digite um valor entre $min e $max.';
  }

  @override
  String get dbSettingsSaved => 'Configurações do banco de dados salvas.';

  @override
  String get cipherAes => 'AES-256';

  @override
  String get cipherChaCha20 => 'ChaCha20';

  @override
  String get cipherTwofish => 'Twofish';

  @override
  String get kdfAes => 'AES-KDF';

  @override
  String get kdfArgon2d => 'Argon2d';

  @override
  String get kdfArgon2id => 'Argon2id';

  @override
  String get changeKeyTitle => 'Alterar chave mestra';

  @override
  String get changeKeyNewPassword => 'Nova senha mestra';

  @override
  String get changeKeyButton => 'Alterar chave';

  @override
  String get changeKeyInProgress => 'Alterando a chave…';

  @override
  String get changeKeyInfo =>
      'Após a alteração, o banco de dados só poderá ser aberto com a nova chave.';

  @override
  String get changeKeyDone => 'Chave mestra alterada.';

  @override
  String get exportTitle => 'Exportar uma cópia';

  @override
  String exportDone(String name) {
    return 'Cópia criptografada exportada: $name';
  }

  @override
  String get entryEditTotpSetup => 'Configurar TOTP';

  @override
  String get entryEditTotpUri => 'URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Cole o endereço otpauth:// fornecido pelo serviço (geralmente ao lado do código QR). Ele substituirá as configurações de TOTP da entrada.';

  @override
  String get entryEditTotpInvalid => 'URI otpauth:// inválido.';

  @override
  String get entryEditTotpApply => 'Aplicar';

  @override
  String get generatorSaveProfile => 'Salvar como perfil';

  @override
  String get generatorRemoveProfile => 'Remover perfil';

  @override
  String get generatorProfileName => 'Nome do perfil';

  @override
  String get generatorProfileReserved =>
      'Este nome pertence a um perfil integrado.';

  @override
  String get fileSelectNotPersistent =>
      'Este arquivo só fica acessível enquanto o aplicativo estiver aberto. Depois, você precisará selecioná-lo novamente.';

  @override
  String get deviceBlockedTitle => 'Dispositivo não seguro';

  @override
  String get deviceBlockedBody =>
      'O KeePassMobile não pode ser usado em dispositivos com root, jailbreak ou configuração insegura. Para proteger seus bancos de dados, o aplicativo permanece bloqueado.';

  @override
  String get entryIcon => 'Ícone';

  @override
  String get entryEditChooseIcon => 'Escolher ícone';

  @override
  String entryEditIconNumber(int number) {
    return 'Ícone $number';
  }

  @override
  String get entryExpires => 'Expira';

  @override
  String entryExpiresOn(String date) {
    return 'Expira em $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Expirou em $date';
  }

  @override
  String get entryEditExpiryDate => 'Data de validade';

  @override
  String get entryTags => 'Etiquetas';

  @override
  String get entryEditTagsHint => 'Separe por vírgula ou ponto e vírgula';

  @override
  String get entryHistory => 'Histórico';

  @override
  String entryHistoryVersion(String date) {
    return 'Versão de $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, somente leitura.';
  }

  @override
  String get entryHistoryRestore => 'Restaurar';

  @override
  String get entryHistoryDelete => 'Excluir versão';

  @override
  String get entryHistoryRestoreConfirm =>
      'Restaurar esta versão? A versão atual continuará no histórico.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Excluir esta versão do histórico? Esta ação não pode ser desfeita.';

  @override
  String get entryHistoryUndated => 'Versão sem data';

  @override
  String get close => 'Fechar';

  @override
  String get entryAttachments => 'Anexos';

  @override
  String get entryEditAttachmentAdd => 'Adicionar anexo';

  @override
  String get entryEditAttachmentRemove => 'Remover anexo';

  @override
  String get entryEditAttachmentUnreadable =>
      'Não foi possível ler o arquivo selecionado.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'O arquivo excede o tamanho máximo de $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'O anexo já existe';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Esta entrada já tem um anexo chamado “$name”. Substituir ou manter os dois?';
  }

  @override
  String get entryEditAttachmentReplace => 'Substituir';

  @override
  String get entryEditAttachmentRename => 'Manter os dois';

  @override
  String get entryAttachmentNoPreview =>
      'Não há prévia disponível para este tipo de arquivo.';

  @override
  String entryAttachmentSave(String name) {
    return 'Salvar $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” será salvo sem a criptografia do banco de dados. Qualquer pessoa com acesso ao arquivo poderá lê-lo. Continuar?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Salvar';

  @override
  String entryAttachmentSaved(String name) {
    return 'Anexo salvo: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'Não foi possível salvar o anexo.';

  @override
  String get entryUrlOpen => 'Abrir no navegador';

  @override
  String get entryUrlNotSupported =>
      'Só é possível abrir endereços http e https.';

  @override
  String get entryUrlNoApp => 'Nenhum aplicativo pode abrir este endereço.';

  @override
  String get unlockBiometric => 'Desbloquear com biometria';

  @override
  String get biometricPromptTitle => 'Desbloquear o banco de dados';

  @override
  String get biometricPromptCancel => 'Usar senha';

  @override
  String get biometricEnableTitle => 'Ativar desbloqueio biométrico';

  @override
  String get biometricUpdateTitle => 'Atualizar desbloqueio biométrico';

  @override
  String get errorBiometricUnavailable =>
      'Biometria indisponível. Cadastre uma impressão digital ou o rosto e configure o bloqueio de tela no dispositivo.';

  @override
  String get errorBiometricFailed =>
      'Falha no desbloqueio biométrico. Use a senha.';

  @override
  String get errorBiometricInvalidated =>
      'O desbloqueio biométrico foi desativado porque os dados biométricos do dispositivo mudaram. Desbloqueie com a senha e ative-o novamente nas configurações do banco de dados.';

  @override
  String get errorBiometricStale =>
      'O banco de dados foi alterado em outro lugar ou a chave mudou. Desbloqueie com a senha para atualizar o desbloqueio biométrico.';

  @override
  String get dbSettingsBiometric => 'Desbloqueio biométrico';

  @override
  String get dbSettingsBiometricInfo =>
      'Abra este banco de dados com sua impressão digital ou seu rosto. Somente a chave derivada fica no dispositivo, protegida por biometria.';

  @override
  String get dbSettingsKdfLocked =>
      'Com o desbloqueio biométrico ativo, a derivação de chave fica fixa. Para alterá-la, desative o desbloqueio biométrico, bloqueie o banco de dados e abra-o novamente com a senha.';

  @override
  String get errorSaveKdfLocked =>
      'Não é possível alterar a derivação de chave nesta sessão. Abra o banco de dados com a senha.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Chave mestra alterada. O desbloqueio biométrico foi desativado. Ative-o novamente nas configurações do banco de dados.';

  @override
  String get biometricOfferTitle => 'Desbloqueio biométrico';

  @override
  String get biometricOfferBody =>
      'Abrir este banco de dados com sua impressão digital ou seu rosto? A chave derivada ficará neste dispositivo, protegida por biometria. Escolha “Nunca” para não receber mais esta oferta para este banco. Você pode ativar a opção em Configurações → Configurações do banco de dados.';

  @override
  String get biometricOfferEnable => 'Ativar';

  @override
  String get biometricOfferNever => 'Nunca';

  @override
  String get biometricOfferEnabled => 'Desbloqueio biométrico ativado.';

  @override
  String get externalChangeTitle => 'Arquivo alterado em outro lugar';

  @override
  String externalChangeBody(String name) {
    return 'Outro aplicativo ou dispositivo alterou “$name” após a abertura. “Sincronizar” mescla as duas versões. “Sobrescrever” substitui o arquivo por esta versão e descarta as alterações externas.';
  }

  @override
  String get externalChangeSynchronize => 'Sincronizar';

  @override
  String get externalChangeOverwrite => 'Sobrescrever';

  @override
  String get externalChangeCancel => 'Cancelar';

  @override
  String get errorSaveExternalCanceled =>
      'O salvamento foi cancelado porque o arquivo foi alterado em outro lugar. Suas alterações não foram salvas.';

  @override
  String get errorSyncKeyMismatch =>
      'Não foi possível sincronizar porque o arquivo alterado em outro lugar tem outra chave mestra. Nenhum dado foi gravado.';

  @override
  String get errorSyncNeedsPassword =>
      'Não é possível sincronizar sem a senha. Bloqueie o banco de dados e abra-o novamente com a senha mestra. Nenhum dado foi gravado.';

  @override
  String get errorSyncDifferentDatabase =>
      'Não foi possível sincronizar porque o arquivo foi substituído por outro banco de dados. Nenhum dado foi gravado.';

  @override
  String get syncNow => 'Sincronizar agora';

  @override
  String get syncInProgress => 'Sincronizando…';

  @override
  String get syncUnchanged =>
      'O arquivo não mudou. Não há nada para sincronizar.';

  @override
  String get syncDone =>
      'O banco de dados foi sincronizado com as alterações externas.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://servidor:22/pasta/';

  @override
  String get sshUseKey => 'Usar uma chave privada SSH';

  @override
  String get sshPrivateKey => 'Chave privada OpenSSH';

  @override
  String get sshChooseKey => 'Escolher arquivo de chave privada';

  @override
  String get sshPassphrase => 'Frase-senha da chave privada';

  @override
  String get sshHostTitle => 'Verificar servidor SSH';

  @override
  String sshHostBody(String server) {
    return 'Primeira conexão com $server. Antes de aceitar, compare esta impressão digital com a fornecida pelo administrador do servidor.';
  }

  @override
  String get errorSshHostChanged =>
      'A chave SSH do servidor mudou. Conexão bloqueada. Verifique a identidade do servidor com o administrador.';

  @override
  String get errorSshKey => 'Chave privada inválida ou frase-senha incorreta.';

  @override
  String get errorSftp =>
      'Falha na operação SFTP. Verifique as permissões e se o servidor permite renomear arquivos.';

  @override
  String get errorRemoteConflict =>
      'O arquivo no servidor mudou durante o salvamento. Nenhum dado foi gravado no servidor. Sincronize e tente novamente.';

  @override
  String get settingsRemoteCache => 'Cache local de bancos de dados remotos';

  @override
  String get settingsRemoteCacheHint =>
      'Mantém uma cópia KDBX criptografada, excluída dos backups. Desativar esta opção não apaga as alterações que aguardam envio.';

  @override
  String get settingsRemoteCacheClear => 'Excluir cópias locais sincronizadas';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'As alterações que aguardam envio serão preservadas. Será preciso conectar ao servidor para recriar as cópias locais.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Limpeza das cópias sincronizadas concluída.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Algumas cópias não puderam ser verificadas ou mudaram durante a limpeza.';

  @override
  String get cacheOffline => 'Sem conexão. Usando a cópia local criptografada.';

  @override
  String get cachePending =>
      'As alterações foram salvas neste dispositivo e aguardam envio ao servidor.';

  @override
  String get cacheUnavailable =>
      'Cache local indisponível. Não há garantia de uma cópia offline.';

  @override
  String get cacheChanged =>
      'A cópia local mudou em outra sessão. Reabra o banco de dados antes de sincronizar. Nenhuma cópia foi sobrescrita.';

  @override
  String get unlockFromCache => 'Abrir a cópia local sem contatar o servidor';

  @override
  String get cacheSyncFailed =>
      'Falha na sincronização. A cópia local foi preservada.';

  @override
  String get unlockChooseAgain => 'Escolher o arquivo novamente';

  @override
  String get groupCreate => 'Novo grupo';

  @override
  String get groupEdit => 'Editar grupo';

  @override
  String get iconImport => 'Importar imagem';

  @override
  String get iconCustom => 'Ícone personalizado';

  @override
  String get databasesClose => 'Fechar banco de dados';

  @override
  String get databasesMove => 'Mover para outro banco de dados';

  @override
  String get databasesMoveIncomplete =>
      'A cópia foi salva, mas não foi possível remover o original.';

  @override
  String get databasesCopy => 'Copiar para outro banco de dados';

  @override
  String get linkedDatabaseFailure =>
      'Não foi possível abrir um banco de dados vinculado. Se estiver em um servidor, abra-o manualmente primeiro e salve as credenciais.';

  @override
  String get linkedDatabaseAdd => 'Adicionar banco de dados vinculado';

  @override
  String get linkedDatabaseAddHint =>
      'Vincula outro banco de dados aberto para desbloqueá-lo automaticamente junto com este.';

  @override
  String get linkedDatabasePassword =>
      'Senha do banco vinculado (armazenada neste banco)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Este vínculo contém regras específicas do dispositivo. Ao permiti-lo, ele será ativado neste dispositivo.';

  @override
  String get linkedDatabaseTitle => 'Abrir o banco de dados vinculado?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Permitir acesso a $database? Arquivo de chave: $keyFile. A autorização será lembrada para este vínculo.';
  }

  @override
  String get linkedDatabaseAllow => 'Permitir';

  @override
  String get databasesTitle => 'Bancos de dados abertos';

  @override
  String get databasesOpenAnother => 'Abrir outro banco de dados';

  @override
  String get searchGoToGroup => 'Ir para o grupo';

  @override
  String get groupName => 'Nome do grupo';

  @override
  String get groupNameRequired => 'Digite um nome para o grupo.';

  @override
  String get groupDelete => 'Excluir grupo';

  @override
  String get groupDeleteToBin =>
      'Mover este grupo e todo o seu conteúdo para a lixeira?';

  @override
  String get groupDeletePermanent =>
      'Excluir permanentemente este grupo e todo o seu conteúdo? Esta ação não pode ser desfeita.';

  @override
  String get itemMoveTitle => 'Mover';

  @override
  String get itemNoDestination => 'Nenhum grupo de destino disponível.';

  @override
  String get itemRestore => 'Restaurar';

  @override
  String get itemDuplicate => 'Duplicar';

  @override
  String get itemDuplicateSuffix => 'cópia';

  @override
  String get errorItemOperation =>
      'Esta operação não é permitida para o item ou o grupo de destino.';

  @override
  String get errorFieldReference =>
      'Não foi possível resolver a referência ao campo.';

  @override
  String get searchOptions => 'Opções de pesquisa';

  @override
  String get searchFieldTitle => 'Título';

  @override
  String get searchFieldUserName => 'Nome de usuário';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Senha';

  @override
  String get searchFieldNotes => 'Notas';

  @override
  String get searchFieldOther => 'Outros campos';

  @override
  String get searchFieldTags => 'Etiquetas';

  @override
  String get searchFieldGroup => 'Nome do grupo';

  @override
  String get searchCaseSensitive => 'Diferenciar maiúsculas de minúsculas';

  @override
  String get searchExcludeExpired => 'Excluir entradas expiradas';

  @override
  String get searchRegex => 'Expressão regular';

  @override
  String get searchRegexError =>
      'Expressão inválida ou tempo de pesquisa esgotado.';

  @override
  String get searchRegexSubmit =>
      'Inicie a pesquisa para executar a expressão.';

  @override
  String get autofillSaveTitle => 'Salvar credenciais';

  @override
  String get autofillSaveDescription =>
      'Revise estes dados antes de criar uma entrada.';

  @override
  String get autofillSaveTarget => 'Site ou aplicativo';

  @override
  String get autofillSaveUser => 'Nome de usuário';

  @override
  String get autofillSaveDatabase => 'Banco de dados';

  @override
  String get autofillSavePassword => 'Senha';

  @override
  String get autofillSaveConfirm => 'Criar entrada';

  @override
  String get autofillSaveRetry =>
      'Para tentar novamente, feche esta tela e envie o formulário de login de novo.';

  @override
  String get groupAddTitle => 'Adicionar';

  @override
  String get templatesInstall => 'Adicionar modelos padrão';

  @override
  String get templatesInstallHint =>
      'Cria um grupo Modelos com exemplos de cartões, redes Wi-Fi e documentos de identidade.';

  @override
  String get templateShowAllFields => 'Mostrar todos os campos';

  @override
  String get templatesInstallConfirm =>
      'Adicionar ao banco de dados os modelos padrão que faltam?';

  @override
  String get templatesInstallSuccess =>
      'Os modelos padrão estão prontos para uso.';

  @override
  String get templateGroup => 'Modelos';

  @override
  String get templateIdCard => 'Documento de identidade';

  @override
  String get templateWlan => 'Rede sem fio';

  @override
  String get templateNote => 'Nota segura';

  @override
  String get templateCreditCard => 'Cartão de crédito';

  @override
  String get templateMembership => 'Associação';

  @override
  String get templateNumber => 'Número';

  @override
  String get templateName => 'Nome';

  @override
  String get templatePlace => 'Local de emissão';

  @override
  String get templateIssueDate => 'Data de emissão';

  @override
  String get templateHolder => 'Titular do cartão';

  @override
  String get entryTemplateEmpty => 'Nova entrada';

  @override
  String get entryMoreTemplates => 'Mais modelos...';

  @override
  String get settingsExpireTan =>
      'Marcar as entradas TAN como expiradas ao abri-las';

  @override
  String get settingsExpireTanHint =>
      'Marca um TAN como usado quando você abre os detalhes da entrada.';

  @override
  String get entryEditTotpScan => 'Ler código QR';

  @override
  String get entryEditTotpScanError =>
      'Câmera indisponível. Verifique as permissões e tente novamente.';

  @override
  String get entryColor => 'Cor';

  @override
  String get entryColorNone => 'Nenhuma';

  @override
  String entryColorIndicator(String color) {
    return 'Cor: $color';
  }

  @override
  String get entryColorRed => 'Vermelho';

  @override
  String get entryColorOrange => 'Laranja';

  @override
  String get entryColorYellow => 'Amarelo';

  @override
  String get entryColorGreen => 'Verde';

  @override
  String get entryColorTeal => 'Verde-azulado';

  @override
  String get entryColorBlue => 'Azul';

  @override
  String get entryColorPurple => 'Roxo';

  @override
  String get entryColorPink => 'Rosa';

  @override
  String get entryColorBrown => 'Marrom';

  @override
  String get entryColorGray => 'Cinza';

  @override
  String get settingsLockInBackground => 'Bloquear em segundo plano';

  @override
  String get settingsLockInBackgroundHint =>
      'Bloqueia o banco de dados ao alternar para outro aplicativo, exceto durante atividades do sistema iniciadas pelo aplicativo.';

  @override
  String get generatorSaveAsEntry => 'Salvar como nova entrada';

  @override
  String get generatorChooseGroup => 'Escolher grupo de destino';

  @override
  String get checkAllGood => 'Tudo certo';

  @override
  String get checkImprove => 'Há o que melhorar';

  @override
  String get checkAttention => 'Requer atenção';

  @override
  String get checkEmpty => 'Nenhuma senha para analisar';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count senhas analisadas',
      many: '$count senhas analisadas',
      one: '$count senha analisada',
    );
    return '$_temp0. A verificação é feita no dispositivo, apenas na memória.';
  }

  @override
  String get checkDuplicates => 'Duplicadas';

  @override
  String get checkWeak => 'Fracas';

  @override
  String get checkOtherProtected => 'Outros campos protegidos';

  @override
  String checkExclusions(String references) {
    return 'Exclui entradas da lixeira, modelos, campos vazios, TOTP e referências $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Usado em $count entradas';
  }

  @override
  String get checkVeryWeak => 'Muito fraca';

  @override
  String get checkWeakLevel => 'Fraca';

  @override
  String get checkTooShort => 'Curta demais';

  @override
  String get checkDigitsOnly => 'Apenas dígitos';

  @override
  String get checkLowVariety => 'Pouca variedade ou repetição';

  @override
  String get checkCommonPattern => 'Padrão ou palavra comum';

  @override
  String get checkLimitedComplexity => 'Complexidade limitada';

  @override
  String get checkProtectedExplanation =>
      'PINs, CVVs e códigos secundários costumam ter comprimentos ou formatos numéricos exigidos pelo serviço. Altere-os apenas quando valores mais longos ou exclusivos forem permitidos.';

  @override
  String get checkReused => 'Valor reutilizado';

  @override
  String get changeKeyCurrentPassword => 'Senha mestra atual';

  @override
  String get changeKeyCurrentRequired => 'Digite a senha atual.';

  @override
  String get changeKeyWrongCurrentPassword => 'A senha atual está incorreta.';

  @override
  String get autofillNoFillableFields =>
      'Esta entrada não tem valores para os campos solicitados pelo aplicativo ou site. Adicione um nome de usuário ou uma senha e tente novamente.';

  @override
  String get dialogSaveUnencryptedTitle => 'Salvar sem criptografia';

  @override
  String get dialogRestoreVersionTitle => 'Restaurar versão';

  @override
  String get dialogDeleteVersionTitle => 'Excluir versão';

  @override
  String get dialogDiscardBody =>
      'Se você sair sem salvar, suas alterações serão perdidas.';

  @override
  String get dialogGroupBody => 'Escolha o nome e o ícone do grupo.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Escolha o banco de dados a vincular e digite a senha dele.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Digite suas credenciais para se conectar ao servidor.';

  @override
  String get dialogProfileBody => 'Escolha um nome para salvar estas opções.';

  @override
  String get dialogFill => 'Preencher';

  @override
  String get dialogAdd => 'Adicionar';

  @override
  String get iconImportTooLarge =>
      'A imagem de origem excede o limite de 15 MB. Escolha um arquivo menor.';

  @override
  String get iconImportUnsupported =>
      'Não é possível decodificar este arquivo como imagem raster. Escolha um arquivo PNG, JPEG ou WebP.';

  @override
  String get iconImportReadError =>
      'Não foi possível ler o arquivo. Ele pode estar indisponível ou o provedor pode ter negado o acesso. Selecione-o novamente.';

  @override
  String get iconImportOutputError =>
      'Não foi possível criar o ícone PNG (96 × 96, no máximo 1 MB). Tente outra imagem.';

  @override
  String get iconCropTitle => 'Recortar ícone';

  @override
  String get iconCropBody =>
      'Mova a imagem e ajuste o zoom para enquadrar um ícone quadrado.';

  @override
  String get iconCropConfirm => 'Usar recorte';

  @override
  String get iconCropZoomIn => 'Ampliar';

  @override
  String get iconCropZoomOut => 'Reduzir';

  @override
  String get generatorCombined => 'Combinada';

  @override
  String get generatorSuffix => 'Sufixo aleatório';

  @override
  String get generatorAdvanced => 'Opções avançadas';

  @override
  String get generatorStrengthLow => 'Entropia baixa';

  @override
  String get generatorStrengthMedium => 'Entropia média';

  @override
  String get generatorStrengthHigh => 'Entropia alta';

  @override
  String get generatorProfileSimple => '12 caracteres: letras e dígitos';

  @override
  String get generatorProfileSpecial =>
      '12 caracteres com símbolos e parênteses';

  @override
  String get generatorProfileLong => '64 caracteres de todos os grupos';

  @override
  String get generatorProfileWords => '7 palavras da EFF em minúsculas';

  @override
  String get generatorProfileCombined =>
      '5 palavras com inicial maiúscula + 2 caracteres';

  @override
  String get generatorRequiredCharacters => 'Caracteres obrigatórios';

  @override
  String get generatorRequiredCharactersHint =>
      'Cada caractere distinto é incluído, mesmo que se pareça com outro.';

  @override
  String get generatorCustomSeparator => 'Separador personalizado';

  @override
  String get recycleBinEmpty => 'Esvaziar lixeira';

  @override
  String get recycleBinEmptyDescription =>
      'Todas as entradas e todos os subgrupos da lixeira serão excluídos permanentemente. Esta ação não pode ser desfeita.';

  @override
  String get recycleBinEmptyConfirm => 'Esvaziar';

  @override
  String get errorSaveRecovery =>
      'O arquivo original pode estar incompleto ou danificado. Exporte agora a cópia criptografada verificada antes de fechar. No Android, uma cópia privada de recuperação é mantida até que um salvamento seja verificado.';
}
