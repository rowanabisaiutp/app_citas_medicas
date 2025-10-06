// features/auth/presentation/pages/register_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../constants/custom_text_field.dart';
import '../constants/custom_card.dart';
import '../constants/app_theme.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _genderController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.loginBackgroundGradient,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: CustomCard(
              width: MediaQuery.of(context).size.width * 0.95,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Patient info
                    Text(
                      'Información del Paciente',
                      style: AppTheme.titleText.copyWith(
                        fontSize: 20,
                        color: AppTheme.darkColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
              
              CustomTextField(
                controller: _usernameController,
                label: 'Username',
                prefixIcon: Icons.person,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _emailController,
                label: 'Email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _passwordController,
                label: 'Password',
                prefixIcon: Icons.lock,
                obscureText: true,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _firstNameController,
                label: 'Nombre',
                prefixIcon: Icons.person_outline,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _lastNameController,
                label: 'Apellido',
                prefixIcon: Icons.person_outline,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _dateOfBirthController,
                label: 'Fecha de Nacimiento (YYYY-MM-DD)',
                prefixIcon: Icons.calendar_today,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _genderController,
                label: 'Género',
                prefixIcon: Icons.wc,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 8),
              
              CustomTextField(
                controller: _phoneController,
                label: 'Teléfono',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) => value?.isEmpty == true ? 'Requerido' : null,
              ),
              const SizedBox(height: 24),
              
              // Register button
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    Navigator.pushReplacementNamed(context, '/home');
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.error)),
                    );
                  }
                },
                builder: (context, state) {
                  return Column(
                    children: [
                      ElevatedButton(
                        onPressed: state is AuthLoading ? null : _register,
                        style: AppTheme.primaryButtonStyle,
                        child: state is AuthLoading 
                            ? const CircularProgressIndicator()
                            : const Text('Registrar'),
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('¿Ya tienes cuenta? Inicia sesión'),
                      ),
                    ],
                  );
                },
              ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _register() {
    if (_formKey.currentState?.validate() == true) {
      final registerData = {
        'username': _usernameController.text,
        'email': _emailController.text,
        'password': _passwordController.text,
        'role': 'patient',
        'patientData': {
          'first_name': _firstNameController.text,
          'last_name': _lastNameController.text,
          'date_of_birth': _dateOfBirthController.text,
          'gender': _genderController.text,
          'phone': _phoneController.text,
        }
      };
      
      context.read<AuthBloc>().add(RegisterRequested(registerData: registerData));
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dateOfBirthController.dispose();
    _genderController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
