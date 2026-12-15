/// Static content of the site, kept apart from the widgets that show it.
library;

class Feature {
  const Feature({required this.icon, required this.title, required this.description});

  final String icon;
  final String title;
  final String description;
}

class TestimonialData {
  const TestimonialData({required this.quote, required this.name, required this.role, required this.avatar});

  final String quote;
  final String name;
  final String role;
  final String avatar;
}

class DirectorData {
  const DirectorData({required this.name, required this.role, required this.avatar, required this.quote});

  final String name;
  final String role;
  final String avatar;
  final String quote;
}

class ClientLogo {
  const ClientLogo({required this.asset, required this.name, required this.width});

  final String asset;
  final String name;
  final double width;
}

const features = <Feature>[
  Feature(
    icon: 'assets/icons/icon-person.svg',
    title: 'Experienced Individuals',
    description: 'Our network is made up of highly experienced professionals who are passionate about what they do.',
  ),
  Feature(
    icon: 'assets/icons/icon-cog.svg',
    title: 'Easy to Implement',
    description: 'Our processes have been refined over years of implementation meaning our teams always deliver.',
  ),
  Feature(
    icon: 'assets/icons/icon-chart.svg',
    title: 'Enhanced Productivity',
    description: 'Our customized platform with in-built analytics helps you manage your distributed teams.',
  ),
];

const testimonials = <TestimonialData>[
  TestimonialData(
    quote:
        '“The team perfectly fit the specialized skill set required. They focused on the most essential features '
        'helping us launch the platform eight months faster than planned.”',
    name: 'Kady Baker',
    role: 'Product Manager at Bookmark',
    avatar: 'assets/avatars/avatar-kady.jpg',
  ),
  TestimonialData(
    quote:
        '“We needed to automate our entire onboarding process. The team came in and built out the whole journey. '
        'Since going live, user retention has gone through the roof!”',
    name: 'Aiysha Reese',
    role: 'Founder of Manage',
    avatar: 'assets/avatars/avatar-aiysha.jpg',
  ),
  TestimonialData(
    quote:
        '“Amazing. Our team helped us build an app that delivered a new experience for hiring a physio. '
        'The launch was an instant success with 100k downloads in the first month.”',
    name: 'Arthur Clarke',
    role: 'Co-founder of MyPhysio',
    avatar: 'assets/avatars/avatar-arthur.jpg',
  ),
];

const _directorQuote = '“Empowered teams create truly amazing products. Set the north star and let them follow it.”';

const directors = <DirectorData>[
  DirectorData(
    name: 'Nikita Marks',
    role: 'Founder & CEO',
    avatar: 'assets/avatars/avatar-nikita.jpg',
    quote: _directorQuote,
  ),
  DirectorData(
    name: 'Christian Duncan',
    role: 'Co-founder & COO',
    avatar: 'assets/avatars/avatar-christian.jpg',
    quote: _directorQuote,
  ),
  DirectorData(
    name: 'Cruz Hamer',
    role: 'Co-founder & CTO',
    avatar: 'assets/avatars/avatar-cruz.jpg',
    quote: _directorQuote,
  ),
  DirectorData(
    name: 'Drake Heaton',
    role: 'Business Development Lead',
    avatar: 'assets/avatars/avatar-drake.jpg',
    quote: _directorQuote,
  ),
  DirectorData(
    name: 'Griffin Wise',
    role: 'Lead Marketing',
    avatar: 'assets/avatars/avatar-griffin.jpg',
    quote: _directorQuote,
  ),
  DirectorData(
    name: 'Aden Allan',
    role: 'Head of Talent',
    avatar: 'assets/avatars/avatar-aden.jpg',
    quote: _directorQuote,
  ),
];

const clients = <ClientLogo>[
  ClientLogo(asset: 'assets/logos/logo-the-verge.png', name: 'The Verge', width: 147),
  ClientLogo(asset: 'assets/logos/logo-jakarta-post.png', name: 'The Jakarta Post', width: 162),
  ClientLogo(asset: 'assets/logos/logo-the-guardian.png', name: 'The Guardian', width: 158),
  ClientLogo(asset: 'assets/logos/logo-tech-radar.png', name: 'TechRadar', width: 148),
  ClientLogo(asset: 'assets/logos/logo-gadgets-now.png', name: 'Gadgets Now', width: 87),
];

const contactTopics = <Feature>[
  Feature(icon: 'assets/icons/icon-person.svg', title: 'The quality of our talent network', description: ''),
  Feature(icon: 'assets/icons/icon-cog.svg', title: 'Usage & implementation of our software', description: ''),
  Feature(icon: 'assets/icons/icon-chart.svg', title: 'How we help drive innovation', description: ''),
];

const companyAddress = '987 Hillcrest Lane\nIrvine, CA\nCalifornia 92714\nCall Us : 949-833-7432';
