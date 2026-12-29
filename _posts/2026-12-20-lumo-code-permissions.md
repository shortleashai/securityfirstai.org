---
layout: post
title: "Lumo Code Permissions: What Works, With Samples"
date: 2026-12-20
description: "What I learned attacking Lumo Code's permissions.json: rules match text, not paths; deny beats allow; and eight guidelines for a strong permissions file, with Linux and Windows samples."
image: /assets/img/lumo-permissions-thumbnail.jpg
author: Short Leash
tags: [AI Agents, Permissions, Lumo Code, Claude Code]
redirect_from:
  - /linkedin-post-lumo-permissions-security.html
---

 For those who don't know, Proton is a true security-first tech company. They design their products around end-to-end encrypted and most, if not all, of the client-end applications are open source. I'm not sponsored or affiliated in any way (I wish I was. If anyone from Proton sees this-call me!), but I am a big fan and have been a subscriber for a long time, probably 10 years now...

All that is just a preface to share something I recently learned using one of their latest products. Lumo Code is similar to Claude Code but is private and end-to-end encrypted. Like Claude Code it has a fine-grained permissions feature. Personally, I found the configuration documentation to be a little confusing, and the AI couldn't seem to get it right either. I learned that Lumo Code uses a permissions.json file, so I asked the AI to make a sample perm file that would limit the harness to only specific bash commands, specific tools, and only in specific folders. Even after fully reviewing the official documentation and several attempts, it still couldn't get it to work correctly.

I, however, wasn't going to let this go. AIs can go from genius to "unhinged cat" in a split second, so I needed a proven security model before trusting it. I simplified the permissions file and began testing by a process of trial and error until I understood the limits and mechanism of the fine-grained security rules.

This is probably already well known to many, but it was only after some manual testing and several rounds of back and forth with Lumo that it finally became clear to me: the key to the permissions file is simple text matching. Under the hood, it's probably some kind of regex thing, but lord knows I hate regex. Fortunately, the AI loves it, so with that new insight, we figured out some basic guidelines for creating a strong permission file that will keep your AI on a short leash and prevent over privileged access. Along with these guidelines I thought it would be helpful to provide some sample perm files for Windows and Linux:

    Linux: [sample-permissions-linux.json](https://github.com/shortleashai/securityfirstai.org/blob/main/samples/lumo-code-permissions/linux.json)
    Windows: [sample-permissions-windows.json](https://github.com/shortleashai/securityfirstai.org/blob/main/samples/lumo-code-permissions/windows.json)

Guidelines for a permissions.json file:

1. Rules match text, not paths. 'ls ./..' passes a rule written for "this folder". Anchor allows to absolute paths, and deny any command containing '..'.

2. Deny beats allow. A blanket deny blocks your own allow list. There is no default-deny in Lumo, so use default-ask plus a deny list.

3. Pin full executable paths, not just folders. Flags break anchored allows, and a bare folder name needs an explicit deny.

 Example: '/usr/bin/git status' admits that script only, but '/usr/bin/git*' admits any binary starting with 'git', so pin the exact path and avoid wildcards.

4. Bash command arguments are tricky. Arguments are part of the matched string, so 'script.sh*' would also pass 'script.sh.different-script-entirely.sh'. Adding a space before the wildcard like this, 'script.sh *' anchors the wildcard to the argument position. It will pass any argument ok, but is obviously not foolproof in preventing malicious file execution. Limited security, but it still helps a little. Alternatively, just pin the specific flags that you want, and use deny patterns like ' ..' to catch the argument forms you never want to see.

5. A malformed file fails silently. Invalid JSON seemed to disabled the entire ruleset reverting to prompting for everything, so validate every edit.

6. Confinement differs by tool. Filesystem tools for example are already confined by the harness. The shell is confined only by your defined rules.

7. Harness modes override rules only in the greater security direction. Read-only blocks allowed commands, for example, but never-ask does not weaken denies.

8. Test your own perm config before trusting it.

Based on my read of Anthropic's Claude Code permissions documentation, these guidelines translate over well, but I haven't tested it yet. The main differences seem to be that Claude Code's rules live under a 'permissions' key in a settings file (project, local, or user level) rather than in a separate permissions.json file, and that Claude Code has modes that can actually loosen the rules. For example, bypassPermissions mode, allows everything that is not explicitly denied. Deny rules, however, still apply in every mode.

Since Claude Code's permission syntax is close to Lumo's, we also wrote equivalent sample files for it. These are untested, so treat them as a starting point rather than a proven configuration, and feedback is welcome.

    Linux: [sample-claude-permissions-linux.json](https://github.com/shortleashai/securityfirstai.org/blob/main/samples/claude-code-permissions/linux.json)
    Windows: [sample-claude-permissions-windows.json](https://github.com/shortleashai/securityfirstai.org/blob/main/samples/claude-code-permissions/windows.json)
