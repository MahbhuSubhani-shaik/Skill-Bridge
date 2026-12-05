export const starterSkills = [
  { id: 's1', title: 'Design a portfolio that gets noticed', category: 'Design', description: 'Build a clear, confident portfolio that tells the story behind your work.', teacher: 'Maya Chen', icon: '✎', tone: 'lavender' },
  { id: 's2', title: 'Excel shortcuts for everyday work', category: 'Technology', description: 'Spend less time clicking and more time getting things done with practical shortcuts.', teacher: 'Jordan Lee', icon: '▦', tone: 'mint' },
  { id: 's3', title: 'Conversational Spanish for travel', category: 'Languages', description: 'Feel at home ordering food, asking directions, and meeting new people.', teacher: 'Sofia Reyes', icon: '☼', tone: 'peach' },
  { id: 's4', title: 'Make your first sourdough loaf', category: 'Everyday', description: 'Learn the rhythm of a starter, a good dough, and that first satisfying crust.', teacher: 'Alex Morgan', icon: '♨', tone: 'peach' },
  { id: 's5', title: 'Build a simple website from scratch', category: 'Technology', description: 'Get comfortable with the building blocks of the web in a friendly walkthrough.', teacher: 'Sam Patel', icon: '⌘', tone: 'blue' },
  { id: 's6', title: 'Watercolor without the pressure', category: 'Creative', description: 'Play with color, learn a few simple techniques, and enjoy the process.', teacher: 'Nina Park', icon: '✿', tone: 'lavender' },
  { id: 's7', title: 'Present your ideas with confidence', category: 'Business', description: 'Shape a clear story and feel more relaxed speaking in front of a group.', teacher: 'Chris Okafor', icon: '↗', tone: 'mint' },
  { id: 's8', title: 'Start a five-minute mindfulness habit', category: 'Wellbeing', description: 'A gentle introduction to breathing practices you can actually stick with.', teacher: 'Priya Shah', icon: '❋', tone: 'blue' }
];

export function filterSkills(skills, { query = '', category = 'All' } = {}) {
  const normalizedQuery = query.trim().toLocaleLowerCase();
  return skills.filter((skill) => {
    const matchesCategory = category === 'All' || skill.category === category;
    const searchableText = `${skill.title} ${skill.description} ${skill.teacher} ${skill.category}`.toLocaleLowerCase();
    return matchesCategory && (!normalizedQuery || searchableText.includes(normalizedQuery));
  });
}
