import 'package:flutter/material.dart';

import '../../../../config/language/locale_keys.g.dart';
import '../../home_tabs/my_booking_tab/entity/booking_entity.dart';

/// A reusable, pre-agreed contract = a price offer split into milestones.
/// Saved as a template the provider can send to a client.
class ContractTemplate {
  final String id;
  final String nameKey;
  final IconData icon;
  final List<OrderMilestone> milestones;

  ContractTemplate({
    required this.id,
    required this.nameKey,
    required this.icon,
    required this.milestones,
  });

  int get total => milestones.fold(0, (s, m) => s + m.price);

  /// Suggested phase titles for each profession — the provider fills the
  /// price, dates and terms themselves (template carries no prices).
  static List<ContractTemplate> get templates => [
        ContractTemplate(
          id: 'media',
          nameKey: LocaleKeys.contractTemplateMedia,
          icon: Icons.campaign_rounded,
          milestones: const [
            OrderMilestone(
              title: 'إعداد الاستراتيجية',
              description: 'خطة محتوى وحملة إعلانية',
              price: 0,
              startDate: '',
              endDate: '',
            ),
            OrderMilestone(
              title: 'إنتاج المحتوى',
              description: 'تصميم وكتابة منشورات الحملة',
              price: 0,
              startDate: '',
              endDate: '',
            ),
            OrderMilestone(
              title: 'النشر والتقارير',
              description: 'إدارة الحملة وتقرير الأداء',
              price: 0,
              startDate: '',
              endDate: '',
            ),
          ],
        ),
        ContractTemplate(
          id: 'photographer',
          nameKey: LocaleKeys.contractTemplatePhotographer,
          icon: Icons.photo_camera_rounded,
          milestones: const [
            OrderMilestone(
              title: 'التحضير والتخطيط',
              description: 'تحديد المواقع والأسلوب',
              price: 0,
              startDate: '',
              endDate: '',
            ),
            OrderMilestone(
              title: 'يوم التصوير',
              description: 'جلسة التصوير الكاملة',
              price: 0,
              startDate: '',
              endDate: '',
            ),
            OrderMilestone(
              title: 'المعالجة والتسليم',
              description: 'تعديل الصور وتسليمها',
              price: 0,
              startDate: '',
              endDate: '',
            ),
          ],
        ),
        ContractTemplate(
          id: 'design',
          nameKey: LocaleKeys.contractTemplateDesign,
          icon: Icons.design_services_rounded,
          milestones: const [
            OrderMilestone(
              title: 'المفاهيم المبدئية',
              description: 'مفاهيم أولية للتصميم',
              price: 0,
              startDate: '',
              endDate: '',
            ),
            OrderMilestone(
              title: 'التنفيذ',
              description: 'تنفيذ المفهوم المختار',
              price: 0,
              startDate: '',
              endDate: '',
            ),
            OrderMilestone(
              title: 'التسليم النهائي',
              description: 'الملفات بالصيغ المفتوحة',
              price: 0,
              startDate: '',
              endDate: '',
            ),
          ],
        ),
      ];
}
