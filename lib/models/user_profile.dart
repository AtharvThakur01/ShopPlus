class UserProfile {
  String name;
  String email;
  String mobile;
  String gender;
  String address;

  UserProfile(
      {required this.name, required this.email, required this.mobile, required this.gender, required this.address});

  factory UserProfile.empty()=>
      UserProfile(name: '',
          email: '',
          mobile: '',
          gender: 'Other',
          address: '');

  Map<String, dynamic> toJson() =>
      {
        'name': name,
        'email': email,
        'mobile': mobile,
        'gender': gender,
        'address': address
      };

  factory UserProfile.fromJson(Map<String, dynamic> j)=>
      UserProfile(name: j['name'] ?? '',
          email: j['email'] ?? '',
          mobile: j['mobile'] ?? '',
          gender: j['gender'] ?? 'Other',
          address: j['address'] ?? '');
}