export const github = 'https://github.com/matato-labs';
export const tools = [
  {
    name: 'Matato Pi',
    repo: 'matato-pi',
    icon: '/matato-pi.webp',
    description: 'Build a team of AI bots in a local Pi workspace. Give each bot a role, schedule recurring tasks, and connect them to Discord or Telegram.',
  },
  {
    name: 'Matis',
    repo: 'matis',
    icon: '/matis.webp',
    description: 'Map the dependencies in a local codebase. Trace what a change could affect, spot circular imports, and check your architecture rules.',
  },
  {
    name: 'Matato Testing',
    repo: 'matato-testing',
    icon: '/matato-testing.webp',
    description: 'Plan tests with a coding agent, then replay them without one. Check HTTP, WebSocket, and browser flows against the same saved steps.',
  },
  {
    name: 'Matato Skills',
    repo: 'matato-skills',
    icon: '/matato-skills.webp',
    description: 'Give Pi reusable instructions for coding tasks. Trace a design decision, review a patch, or check a browser flow with a single command.',
  },
] as const;

export type ToolId = typeof tools[number]['repo'];

export function documentation(repo: ToolId | 'matato-website', topic = 'index') {
  return `${github}/${repo}/blob/main/docs/${topic}.md`;
}
