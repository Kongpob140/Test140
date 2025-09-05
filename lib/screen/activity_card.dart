import 'package:flutter/material.dart';
import '../models/activity_model.dart';
import 'info_row.dart';
import 'activity_detail_screen.dart';

// วิดเจ็ตสำหรับแสดงผลการ์ดกิจกรรมแต่ละใบ
class ActivityCard extends StatelessWidget {
  // [แก้ไข] เปลี่ยนจากการรับค่าแยกกัน มารับเป็น Object 'Activity' ทั้งก้อน
  final Activity activity;

  const ActivityCard({
    super.key,
    required this.activity,
  });

  @override
  Widget build(BuildContext context) {
    // หุ้ม Card ด้วย InkWell เพื่อให้สามารถกดได้
    return InkWell(
      onTap: () {
        // เมื่อกด ให้ทำการ Navigate ไปยังหน้า ActivityDetailScreen
        Navigator.push(
          context,
          MaterialPageRoute(
            // ส่งข้อมูล activity ทั้ง object ไปยังหน้าถัดไป
            builder: (context) => ActivityDetailScreen(activity: activity),
          ),
        );
      },
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              activity.imagePath, // [แก้ไข] เข้าถึงข้อมูลผ่าน activity object
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey[200],
                  child: const Center(
                    child: Icon(
                      Icons.broken_image,
                      color: Colors.grey,
                      size: 40,
                    ),
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title, // [แก้ไข] เข้าถึงข้อมูลผ่าน activity object
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    activity.subtitle, // [แก้ไข] เข้าถึงข้อมูลผ่าน activity object
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16.0),
                  InfoRow(icon: Icons.people_outline, text: activity.category.displayName),
                  const SizedBox(height: 8.0),
                  InfoRow(icon: Icons.calendar_today_outlined, text: activity.dateTime),
                  const SizedBox(height: 8.0),
                  InfoRow(icon: Icons.location_on_outlined, text: activity.location),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

