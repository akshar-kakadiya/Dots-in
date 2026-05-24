import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/custom_input_field.dart';
import '../../models/task_model.dart';
import 'package:provider/provider.dart';
import '../../core/providers/calendar_provider.dart';
import 'package:intl/intl.dart';

class AddEventScreen extends StatefulWidget {
  const AddEventScreen({super.key});

  @override
  State<AddEventScreen> createState() => _AddEventScreenState();
}

class _AddEventScreenState extends State<AddEventScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _scheduleAfterController = TextEditingController();
  final _dueDateController = TextEditingController();
  final _videoLinkController = TextEditingController();
  final _durationController = TextEditingController();
  
  String _selectedPriority = 'Medium';
  bool _isRemote = false;
  DateTime _selectedDate = DateTime.now();
  int _selectedDurationMinutes = 30;
  String _selectedReminder = 'Every Monday';

  @override
  void initState() {
    super.initState();
    _dueDateController.text = '2 hours'; // Initial hint-like state
    _durationController.text = '$_selectedDurationMinutes Mins';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _scheduleAfterController.dispose();
    _dueDateController.dispose();
    _videoLinkController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F121B), // Dark background matching image
      body: Container(
        // Outer glow border matching the screenshot
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: AppTheme.blueGlow.withOpacity(0.5), width: 2),
            right: BorderSide(color: AppTheme.blueGlow.withOpacity(0.5), width: 2),
            top: BorderSide(color: AppTheme.blueGlow.withOpacity(0.5), width: 2),
          ),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0D1E3A), // top blue-ish glow
              Color(0xFF0F121B), // center dark
              Color(0xFF091225), // bottom slightly blue
            ],
            stops: [0.0, 0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Add Event',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance for back button
                  ],
                ),
              ),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Task Name
                      CustomInputField(
                        controller: _titleController,
                        hint: 'Task Name',
                        prefixIcon: Icons.task_alt_outlined,
                      ),
                      const SizedBox(height: 24.0),

                      // Priority
                      const Text('Priority', style: TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 12.0),
                      Row(
                        children: [
                          _buildPriorityChip('Low', Colors.redAccent),
                          const SizedBox(width: 12.0),
                          _buildPriorityChip('Medium', Colors.orangeAccent),
                          const SizedBox(width: 12.0),
                          _buildPriorityChip('High', Colors.green),
                        ],
                      ),
                      const SizedBox(height: 24.0),

                      // Description
                      CustomInputField(
                        controller: _descriptionController,
                        label: 'Description',
                        hint: '... Write here...',
                        maxLines: 3,
                        height: 90.0,
                      ),
                      const SizedBox(height: 24.0),

                      // Location
                      CustomInputField(
                        controller: _locationController,
                        hint: 'Location',
                        prefixIcon: Icons.location_on_outlined,
                      ),
                      const SizedBox(height: 12.0),
                      
                      // Remote Checkbox
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isRemote = !_isRemote;
                              });
                            },
                            child: Container(
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                color: _isRemote ? Colors.white : Colors.transparent,
                                border: Border.all(color: Colors.white54, width: 1.5),
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              child: _isRemote
                                  ? const Icon(Icons.check, size: 16, color: Colors.black)
                                  : null,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          const Text('Remote', style: TextStyle(color: Colors.white70, fontSize: 14.0)),
                        ],
                      ),
                      const SizedBox(height: 24.0),

                      // Duration
                      CustomInputField(
                        controller: _durationController,
                        label: 'Duration',
                        hint: '30 Mins',
                        readOnly: true,
                        trailing: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildCounterButton(Icons.remove, () {
                                if (_selectedDurationMinutes > 15) {
                                  setState(() {
                                    _selectedDurationMinutes -= 15;
                                    _durationController.text = '$_selectedDurationMinutes Mins';
                                  });
                                }
                              }),
                              _buildCounterButton(Icons.add, () {
                                setState(() {
                                  _selectedDurationMinutes += 15;
                                  _durationController.text = '$_selectedDurationMinutes Mins';
                                });
                              }),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24.0),

                      // Schedule after & Due Date
                      Row(
                        children: [
                          Expanded(
                            child: CustomInputField(
                              controller: _scheduleAfterController,
                              label: 'Schedule after',
                              hint: '30 mins',
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          Expanded(
                            child: CustomInputField(
                              controller: _dueDateController,
                              label: 'Due Date',
                              hint: '2 hours',
                              readOnly: true,
                              onTap: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _selectedDate,
                                  firstDate: DateTime.now(),
                                  lastDate: DateTime(2030),
                                  builder: (context, child) {
                                    return Theme(
                                      data: ThemeData.dark().copyWith(
                                        colorScheme: const ColorScheme.dark(
                                          primary: AppTheme.cyanGlow,
                                          onPrimary: Colors.black,
                                          surface: AppTheme.cardDarkColor,
                                          onSurface: Colors.white,
                                        ),
                                      ),
                                      child: child!,
                                    );
                                  },
                                );
                                if (picked != null) {
                                  setState(() {
                                    _selectedDate = picked;
                                    _dueDateController.text = DateFormat('MMM d, yyyy').format(_selectedDate);
                                  });
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24.0),

                      // Video Conference
                      CustomInputField(
                        controller: _videoLinkController,
                        label: 'Video Conference',
                        hint: 'Add Link',
                      ),
                      const SizedBox(height: 24.0),

                      // Add Guests
                      CustomInputField(
                        label: 'Add Guests',
                        hint: 'Name@gmail.com',
                        trailing: const Icon(Icons.add, color: Colors.white54),
                      ),
                      const SizedBox(height: 16.0),

                      // Guest Avatars
                      Row(
                        children: [
                          SizedBox(
                            width: 130, // overlap container width
                            height: 36,
                            child: Stack(
                              children: [
                                for (int i = 0; i < 4; i++)
                                  Positioned(
                                    left: i * 24.0,
                                    child: _buildAvatarWithBadge('https://i.pravatar.cc/100?img=${i + 15}'),
                                  ),
                              ],
                            ),
                          ),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Text('+12', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
                          ),
                          const SizedBox(width: 12.0),
                          const Text('View All', style: TextStyle(color: Colors.white70, fontSize: 14.0)),
                        ],
                      ),
                      const SizedBox(height: 32.0),

                      // Set Reminder
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Set Reminder', style: TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.w500)),
                          PopupMenuButton<String>(
                            color: const Color(0xFF1E212B),
                            onSelected: (String result) {
                              setState(() {
                                _selectedReminder = result;
                              });
                            },
                            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                              const PopupMenuItem<String>(value: 'None', child: Text('None', style: TextStyle(color: Colors.white))),
                              const PopupMenuItem<String>(value: 'Every Monday', child: Text('Every Monday', style: TextStyle(color: Colors.white))),
                              const PopupMenuItem<String>(value: 'Every Day', child: Text('Every Day', style: TextStyle(color: Colors.white))),
                            ],
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(_selectedReminder, style: const TextStyle(color: Colors.white70, fontSize: 14.0)),
                                  const SizedBox(width: 4.0),
                                  const Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 16.0),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24.0),

                      // Attach File
                      Row(
                        children: const [
                          Text('Attach File', style: TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.w500)),
                          SizedBox(width: 8.0),
                          Icon(Icons.attach_file, color: Colors.white70, size: 18.0),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Row(
                        children: const [
                          Icon(Icons.check_circle, color: Colors.green, size: 20.0),
                          SizedBox(width: 8.0),
                          Expanded(
                            child: Text('Presentation.ppxt', style: TextStyle(color: Colors.white70, fontSize: 14.0)),
                          ),
                          Icon(Icons.delete_outline, color: Colors.white, size: 20.0),
                        ],
                      ),
                      
                      const SizedBox(height: 48.0),

                      // Save Button
                      SizedBox(
                        width: double.infinity,
                        height: 52.0,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_titleController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a task name')));
                              return;
                            }
                            
                            final newTask = TaskModel(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              title: _titleController.text.trim(),
                              subtitle: _isRemote ? 'Remote' : 'On-site',
                              description: _descriptionController.text.trim(),
                              time: DateFormat('hh:mm a').format(_selectedDate),
                              date: _selectedDate,
                              priority: _selectedPriority,
                              duration: Duration(minutes: _selectedDurationMinutes),
                              location: _locationController.text.trim(),
                              tags: [_selectedPriority.toLowerCase()],
                            );
                            
                            context.read<CalendarProvider>().addTask(newTask);
                            context.read<CalendarProvider>().selectDate(_selectedDate);
                            
                            Navigator.pop(context);
                            
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Event Created Successfully!'),
                                backgroundColor: AppTheme.cyanGlow,
                                behavior: SnackBarBehavior.floating,
                              )
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent, // Replaced by gradient
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF38A1F3), Color(0xFF0052CC)],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: const Center(
                              child: Text(
                                'Save',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityChip(String label, Color dotColor) {
    final isSelected = _selectedPriority == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPriority = label;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8.0,
              height: 8.0,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8.0),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4.0),
        margin: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 16.0),
      ),
    );
  }

  Widget _buildAvatarWithBadge(String url) {
    return Stack(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF0F121B), width: 2.0),
            image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
          ),
        ),
        Positioned(
          top: 0,
          right: 0,
          child: Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: Color(0xFF1E212B),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.close, color: Colors.white, size: 8),
          ),
        ),
      ],
    );
  }
}
