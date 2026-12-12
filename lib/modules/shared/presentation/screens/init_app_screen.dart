import 'package:flutter/material.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/controllers/screens/init_app_controller.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:loader_overlay/loader_overlay.dart';

class InitAppScreen extends StatefulWidget {
  static const name = '/init';

  const InitAppScreen({super.key});

  @override
  State<InitAppScreen> createState() => _InitAppScreenState();
}

class _InitAppScreenState extends State<InitAppScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _loadingController;
  late AnimationController _glowController; // respiración continua del logo

  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _loadingAnimation;

  late InitAppController _controller;

  // Paleta centralizada (fácil de cambiar de golpe)
  static const Color _bgTop = Color(0xFF141428);
  static const Color _bgMid = Color(0xFF17223F);
  static const Color _bgBottom = Color(0xFF0E2A44);
  static const Color _accent = Color(0xFF34D399);
  static const Color _accentDark = Color(0xFF059669);

  @override
  void initState() {
    super.initState();
    _initAnimations();
    _startSequence();
  }

  void _initAnimations() {
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );

    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    // Glow que "respira" en loop, dándole vida al logo
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    // Escala con un rebote más contenido y elegante que elasticOut
    _scaleAnimation = Tween<double>(begin: 0.85, end: 1).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutBack,
      ),
    );

    // El fade termina antes que la escala para una entrada más limpia
    _fadeAnimation = CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    );

    // Un ligero desplazamiento hacia arriba al aparecer
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutCubic,
      ),
    );

    _loadingAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _loadingController,
        curve: Curves.easeInOut,
      ),
    );
  }

  Future<void> _startSequence() async {
    // 1. Aparece el logo
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();

    // 2. Espera a que termine el logo y arranca el loading
    await Future.delayed(const Duration(milliseconds: 700));
    _loadingController.forward();

    // 3. Inicialización real (cargar datos, verificar auth, etc.)
    await Future.wait([
      _inicializarApp(),

      Future.delayed(const Duration(seconds: 3)), // tiempo mínimo garantizado
    ]);

    // 4. Navega a la siguiente pantalla
    if (mounted) {
      NavigationShellProvider.of(context)?.navigationShell.goBranch(3);
    }
  }

  Future<void> _inicializarApp() async {
    _controller = InitAppController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
    );

    _getData(context, _controller.getAllData);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _loadingController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Fondo con degradado diagonal en lugar de color plano
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_bgTop, _bgMid, _bgBottom],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // --- Logo: momento protagonista (slide + scale + fade + glow) ---
              SlideTransition(
                position: _slideAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        AnimatedBuilder(
                          animation: _glowController,
                          builder: (context, child) {
                            final t = _glowController.value; // 0 -> 1
                            return Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [_accent, _accentDark],
                                ),
                                borderRadius: BorderRadius.circular(32),
                                boxShadow: [
                                  BoxShadow(
                                    color: _accent.withOpacity(0.25 + t * 0.35),
                                    blurRadius: 28 + t * 22,
                                    spreadRadius: 1 + t * 3,
                                  ),
                                ],
                              ),
                              child: child,
                            );
                          },
                          child: const Icon(
                            Icons.account_balance_wallet_rounded,
                            size: 62,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Mi App',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Tus finanzas, claras',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // --- Barra de carga moderna (pill con degradado + glow) ---
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 56),
                child: AnimatedBuilder(
                  animation: _loadingAnimation,
                  builder: (context, _) {
                    final value = _loadingAnimation.value;
                    return Column(
                      children: [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final maxW = constraints.maxWidth;
                            return Stack(
                              children: [
                                // Riel
                                Container(
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                // Relleno
                                Container(
                                  height: 6,
                                  width: maxW * value,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [_accent, _accentDark],
                                    ),
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _accent.withOpacity(0.5),
                                        blurRadius: 8,
                                        spreadRadius: 0.5,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '${(value * 100).toInt()}%',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 12,
                            letterSpacing: 1.5,
                            fontFeatures: const [
                              FontFeature.tabularFigures(),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}

void _getData(
  BuildContext context,
  Future<ResponseControllerEntity?> Function() function,
) async {
  await function();
}
