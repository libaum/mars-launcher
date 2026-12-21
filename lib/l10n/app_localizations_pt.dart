// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsCheatSheet => 'Lista de gestos';

  @override
  String get settingsSetDefaultLauncher => 'App de início padrão';

  @override
  String get settingsSectionAppShortcuts => 'Atalhos de apps';

  @override
  String get settingsAppNumber => 'Número de atalhos';

  @override
  String get settingsSwipeLeft => 'Deslizar à esquerda';

  @override
  String get settingsSwipeRight => 'Deslizar à direita';

  @override
  String get settingsClock => 'Relógio';

  @override
  String get settingsWeather => 'Clima';

  @override
  String get settingsBattery => 'Bateria';

  @override
  String get settingsCalendar => 'Calendário';

  @override
  String get settingsSectionAppearance => 'Aparência';

  @override
  String get settingsFontSize => 'Tamanho da fonte';

  @override
  String get fontSizeSmall => 'P';

  @override
  String get fontSizeMedium => 'M';

  @override
  String get fontSizeLarge => 'G';

  @override
  String get settingsBackgroundColor => 'Cor de fundo';

  @override
  String get settingsSearchColor => 'Cor da pesquisa';

  @override
  String get settingsSectionOther => 'Outros';

  @override
  String get settingsKeyboardOnSearch => 'Teclado ao pesquisar';

  @override
  String get settingsHiddenApps => 'Apps ocultos';

  @override
  String get settingsMarsApps => 'Apps da Mars';

  @override
  String get settingsAbout => 'Sobre';

  @override
  String get notSet => 'Não definido';

  @override
  String get cancel => 'Cancelar';

  @override
  String get done => 'Concluir';

  @override
  String get reset => 'Restaurar';

  @override
  String get weatherDialogTitle => 'Ativar clima?';

  @override
  String get weatherDialogBody =>
      'Para mostrar a temperatura atual, sua localização é enviada anonimamente ao Open-Meteo.\n\nEsses dados são usados apenas para atualizar o clima e nunca são rastreados nem vendidos.';

  @override
  String get weatherDialogEnable => 'Ativar';

  @override
  String get weatherPermissionRequired =>
      'Atualizar o clima requer permissão de localização';

  @override
  String get weatherPermissionOpenSettings =>
      'Sem acesso à localização — abrindo as configurações do app';

  @override
  String get cheatSheetTitle => 'Lista de gestos';

  @override
  String get cheatSectionCore => 'Básicos';

  @override
  String get cheatSectionNavigation => 'Navegação';

  @override
  String get cheatSectionWidgets => 'Widgets';

  @override
  String get cheatTapApp => 'Tocar no app';

  @override
  String get cheatOpen => 'Abrir';

  @override
  String get cheatHoldApp => 'Segurar no app';

  @override
  String get cheatSetApp => 'Escolher app';

  @override
  String get cheatHoldAnywhere => 'Segurar em área vazia';

  @override
  String get cheatDoubleTap => 'Tocar duas vezes';

  @override
  String get cheatToggleTheme => 'Alternar tema';

  @override
  String get cheatSwipeUp => 'Deslizar para cima';

  @override
  String get cheatSearch => 'Pesquisar';

  @override
  String get cheatSwipeDown => 'Deslizar para baixo';

  @override
  String cheatQuickApp(int number) {
    return 'App rápido $number';
  }

  @override
  String get cheatTapWidget => 'Tocar no widget';

  @override
  String get cheatOpenLinkedApp => 'Abrir app vinculado';

  @override
  String get cheatHoldClock => 'Segurar no relógio';

  @override
  String get cheatAlarmMaker => 'Criar alarme';

  @override
  String get cheatHoldEvent => 'Segurar no evento';

  @override
  String get cheatTodoList => 'Lista de tarefas';

  @override
  String get cheatHoldTemp => 'Segurar na temperatura';

  @override
  String get cheatSunUv => 'Nascer/pôr do sol, UV';

  @override
  String get onboardingWelcomeTitle => 'Boas-vindas ao Mars';

  @override
  String get onboardingWelcomeBody =>
      'Não tem muita coisa aqui. A ideia é essa.';

  @override
  String get onboardingShortcutsTitle => 'Seus atalhos';

  @override
  String get onboardingShortcutsBody =>
      '[Segure um espaço] para escolher um app. Toque nele para abrir.';

  @override
  String get onboardingSearchBody => '[Deslize para cima] para pesquisar apps.';

  @override
  String get onboardingSettingsBody =>
      '[Segure um espaço vazio] para personalizar o Mars.';

  @override
  String get onboardingRestTitle => 'O resto é com você';

  @override
  String get onboardingRestBody =>
      'Widgets, temas e gestos. Descubra aos poucos ou confira a [lista de gestos] em Configurações.';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingBack => 'Voltar';

  @override
  String get onboardingNext => 'Avançar';

  @override
  String get appMenuRename => 'Renomear';

  @override
  String get appMenuHide => 'Ocultar';

  @override
  String get appMenuInfo => 'Informações do app';

  @override
  String get appMenuUninstall => 'Desinstalar';

  @override
  String toastRenamed(String oldName, String newName) {
    return '“$oldName” renomeado para “$newName”.';
  }

  @override
  String toastNameReset(String name) {
    return 'Nome restaurado para “$name”';
  }

  @override
  String toastAppHidden(String appName) {
    return '$appName agora está oculto.';
  }

  @override
  String renameDialogTitle(String appName) {
    return 'Renomear “$appName”';
  }

  @override
  String get renameHint => 'Digite o novo nome';

  @override
  String get renameErrorEmpty => 'O nome não pode ficar vazio.';

  @override
  String get renameChange => 'Alterar';

  @override
  String get todoTitle => 'Tarefas';

  @override
  String get todoClearAll => 'limpar tudo';

  @override
  String get todoHint => 'Digite uma tarefa';

  @override
  String get calendarNoEvents => 'sem eventos';

  @override
  String get alarmDialogTitle => 'Criar novo alarme';

  @override
  String get marsAppsAdd => '+ adicionar app';

  @override
  String get marsAppsAddTitle => 'Adicionar pelo nome do pacote';

  @override
  String marsAppsRemoveTitle(String name) {
    return 'Remover “$name”?';
  }

  @override
  String get remove => 'Remover';

  @override
  String get add => 'Adicionar';

  @override
  String get marsAppsInvalidPackage => 'Nome de pacote inválido.';

  @override
  String get marsAppsAlreadyListed => 'Já está na lista.';

  @override
  String get marsAppsPlayStore => 'Google Play ↗';

  @override
  String get aboutStory1 =>
      'Há alguns anos, li Minimalismo digital, de Cal Newport, e comecei a pensar em como usar o celular de um jeito mais tranquilo e consciente. Não conseguia trocar o meu por um celular básico, mas eu queria que o meu fosse assim. Então criei o launcher que me faltava.';

  @override
  String get aboutStory2 =>
      'Uso o launcher todos os dias desde então e fui adaptando aos poucos à minha rotina. Com o tempo, ele virou uma tela inicial rápida e sem distrações, com pequenas ferramentas bem pensadas e gestos que não atrapalham. A ideia nunca foi acrescentar mais coisas, mas simplificar o uso do celular.';

  @override
  String get aboutStory3 =>
      'O que começou como uma ferramenta pessoal virou um jeito de usar o celular que eu queria compartilhar com outras pessoas. Talvez ajude você também a usar o celular com um pouco mais de calma e propósito. :)';

  @override
  String aboutWeatherAttribution(String source, String license) {
    return 'Dados do clima fornecidos por $source ($license).';
  }

  @override
  String get aboutLicense => 'licença';

  @override
  String get aboutMars =>
      'Mars — Minimalist And Really Simple. Uma família de ferramentas pequenas e tranquilas que continua crescendo, guiada por uma ideia: resolver bem um problema, sem disputar sua atenção. Sem anúncios, sem rastreamento, sem nada feito para prender você. Criadas por uma pessoa, por convicção — ferramentas feitas para ajudar você, não para manipular.';

  @override
  String get aboutMoreApps => 'Mais apps da Mars';

  @override
  String get aboutGetInTouch => 'Entrar em contato';

  @override
  String get aboutRate => 'Avaliar Mars Launcher';
}
