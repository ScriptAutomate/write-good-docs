# User goals and objectives process

> Thank you for downloading this template from The Good Docs Project! Before using the template, read this document for best practices about how to research, write, and maintain this type of content. Want to explore more templates? Check them out in our [templates GitLab repository](https://gitlab.com/tgdp/templates).

The user goals and objectives template is part of the user-focused docs template pack. You can use this template independently, but it is meant to be used alongside the other templates in the pack to help you with the planning and pre-work needed to write documentation that better meets users' needs.

## About user goals and objectives template

This template guides you through the process of creating two different artifacts that will help you plan out your documentation:

- **User goals:** The real-world outcomes the user wants to achieve independently of your tool.
- **Objectives:** The objectives that support each of your user goals. Users should be able to complete these objectives after reading your documentation. There are two types of objectives:
  - **Knowledge objectives:** The concepts the user needs to know to achieve their goals with the tool.
  - **Task objectives:** The tasks the user needs to do to achieve their goals with the tool.

This process document defines the purpose of user goals and objectives in documentation development and provides tips and best practices for researching, writing, and maintaining them.

## The purpose of the user goals and objectives template

Writing documentation is often one of the final steps in the software development process. By the time developers or writers create it, they may have become so immersed in the details of the tool that they end up writing from the perspective of the tool rather than from the user's point of view.

The user goals and objectives template provides a practical approach for thinking about documentation from the user's perspective rather than focusing solely on tool functionality. This template helps you define user's real-world goals and the supporting objectives required to achieve them. After completing this template, you will have a detailed list of user goals and objectives that you can use to guide your development of user-focused documentation.

## How to research user goals and objectives

The first step in creating user goals and objectives is to learn more about how the tool or feature you need to document is intended to solve users' problems. Software is usually created to solve a problem of some sort, and so you need to do some research to understand what motivated your team to develop this new tool, feature, or enhancement.

### Consult with product managers and UX

If you are working in an organization that has product managers and a UX team, these team members should be your first resource. Product managers play central roles at every stage of product development, and UX teams support this role with their user research and user design skills.

You could consider:

- Meeting with product managers or UX designers to better understand the user needs that motivated the work on this new feature or tool.
- Reviewing feature planning artifacts such as entity-relationship diagrams (ERDs), user stories, user flows, user journeys, Figma design files, or other artifacts that your organization produces when designing a new feature or enhancement.
- Review work items or tickets to see the acceptance criteria that the engineers built. Sometimes these tickets shed additional insights into what the purpose of the new feature or tool is.

Your goal is to build a mental model of how the user will engage with this new tool, feature, or enhancement to solve real-world problems.

### Talk to people who work directly with users

If time permits, discuss user goals with support engineers or field agents who work directly with users, such as sales engineers, developer relations specialists, professional services, and customer engagement specialists. Because they have direct contact with users, these individuals can offer key insights into user pain points, skill levels, and common roadblocks. Those insights may reveal user goals. The sales team can also clarify common use cases and the core problems users hope to solve with the product.

### Connect with users directly

If possible, consider directly talking to users yourself. Find out if your organization has ways that you can get direct user interaction. Investigate things such as community forums, developer experience portals, user meetups, user research sessions, or conferences where you can engage directly with customers.

Find out what users want to do with the tool, where their pain points are, and what real-world goals they hope to achieve.

## How to write user goals and objectives

Now that you've gathered research to gain a broad understanding of the users' needs that motivated your team to develop this new tool, feature, or enhancement, it's time to start developing your user goals and objectives.

### User goals

In their book *Developing Quality Technical Information*, Carey et al. (2014) explain the difference between a user goal and tasks. They write:

"Goals are not the same as tasks. A goal is an outcome that users want, and a task is an activity that users do. Achieving a goal generally involves doing tasks. For example, users who log in to a dating website have a goal of finding a compatible person to date. These users might need to do many tasks on the website to reach their goal, such as creating a profile, reading through profiles of suggested matches, and making plans to meet. Users might also need to do some tasks outside of the website, such as getting a haircut and finding a photo to upload" (p. 32).

In this respect, a user goal is the real-world goal that the user wants to achieve. This goal may exist before they ever consider your product. Understanding this helps you focus on what the user truly wants to accomplish, independent of any tool. As you define user goals, empathize with your users' needs and challenges, so your content shows that you understand what the user needs from documentation.

When developing user goals, consider the following suggestions:

#### Keep goals focused on users, not product features

Frame goals around what users want to achieve or produce, rather than specific tools or features. When documenting user goals, describe what success looks like for the user without referencing tool functionality. This keeps the focus on user value rather than product functionality.

Example:

- :white_check_mark: **Recommended:** As a technical writer, I want to organize notes, drafts, and task lists to easily find information.
- :x: **Not recommended:** The Task Dashboard enables technical writers to create and manage tasks.

The first example focuses on the user by defining what the user wants to achieve and why. The second example does not focus on the user, but instead describes product functionality rather than what the user wants to accomplish.

#### Avoid product-specific terminology

It is often tempting to write a user goal from the perspective of the tool because that is often how engineers who built the tool talk about the tool. One of the key indicators that a user goal is tool-centered is its use of jargon. It might use product-specific terminology that only makes sense within the context of the tool, as opposed to common-sense terms.

Example:

- :white_check_mark: **Recommended:** An engineer wants to ensure business-critical data is always reliable and prevent data loss in the event of a system failure.
- :x: **Not recommended:** An engineer wants to use the Schedule Backup tool in Product X.

The first example shows a real-world goal, describing what the user wants to accomplish and why, independent of any specific tool. In contrast, the second example focuses on product functionality and doesn't tell us what the user is trying to accomplish in the real world or why.

After writing your user goal, ask yourself if the goal would still make sense without the product focus. If not, consider revising it to focus on the user's real-world situation.

#### Avoid vague goal descriptions

When writing user goals, avoid vague descriptors such as "improve" or "manage." These verbs fail to describe what the user wants to achieve. Instead, consider a well-defined goal an opportunity to describe the user's desired outcome and why it matters to them.

Example:

- :white_check_mark: **Recommended:** The department manager wants to send weekly status updates to all stakeholders to keep them informed about project changes and progress.
- :x: **Not recommended:** The department supervisor wants to improve how she communicates with stakeholders.

The first goal example is well-defined because it states what the supervisor wants to accomplish and why it matters. The second goal example is considered vague because it fails to explain how communication will be improved or why the supervisor wants to improve it.

### User objectives

Now that you have defined your user goals, identify the supporting user objectives. This pre-writing stage allows you to identify the specific knowledge and tasks users need to achieve their goals. Defining user objectives helps you identify the steps users need to take to achieve their goals and gain insight into what users may need from the documentation.

As a writer of user-focused documentation, let your user goals and objectives guide your writing. Think of the user goal as the big-picture purpose of your documentation and the user objectives as the specific skills, knowledge, and tasks that help users achieve it. By defining goals and objectives before developing topics, you establish a foundation for deciding what information to include and help ensure your content remains informative, user-focused, and practical.

To help you define the user objectives for each goal, consider the following questions:

- What does the user need to know to achieve their goal?
- How will they demonstrate this knowledge?
- What tasks must they complete to achieve their goal?
- How will they execute these required tasks?

When writing user objectives, use observable action verbs that specify whether the objective focuses on what the user needs to **know** (knowledge objectives) or **do** (task objectives) to achieve each goal. For lists of knowledge-focused and task-focused verbs, see the [user goals and objectives guide](guide_user-goals-and-objectives.md).

#### Knowledge objectives

Describe the concepts, terminology, or information the user must understand or demonstrate understanding to achieve their goal.

Example:

- Describe the difference between role-based and object-based permissions.
- Identify common error types and their typical occurrence.

#### Task objectives

Describe the tasks the user must complete to achieve their goal.

Example:

- Create a merge request in GitLab to propose changes and request review from team members.
- Add a comment to a work item to share information with team members.

#### Use observable action verbs

When writing objectives, select action verbs that describe observable user performance and demonstrate the user's knowledge or ability to complete tasks. Avoid verbs such as *understand, know,* and *manage,* since they fail to describe observable actions or how the user performs them.

Example:

- :white_check_mark: **Recommended:** Configure protected branch rules using GitLab Repository Settings to control who can push or merge changes on critical branches.
- :x: **Not recommended:** Understand protected branch rules in GitLab.

The first example defines observable actions that demonstrate the user's knowledge or ability to complete a task. In contrast, the second example uses a vague verb that fails to describe how the user would demonstrate understanding or perform the objective.

#### Keep the focus on the user

When you work on a product for months, it can become easy to think about the product in terms of its features and functionality rather than the user's real-world goals. As you write task and knowledge objectives, keep the focus on what the user needs to accomplish or understand, rather than the product's features.

Keeping objectives user-focused helps ensure that your documentation reflects user needs rather than the structure of the product. It also helps readers understand how the documentation supports the tasks and goals they are trying to accomplish.

Example:

- :white_check_mark: **Recommended:** Create a project to organize and share source code with team members.
- :white_check_mark: **Recommended:** Explain how issues help users track and manage project work.
- :x: **Not recommended:** Configure project settings.

The first two examples focus on the user's task and knowledge needs rather than on product functionality. In contrast, the third example focuses on managing a product feature instead of describing what the user is trying to accomplish.

## How to maintain user goals and objectives

Your completed set of user goals and objectives can serve as a reference for future documentation projects. When reviewing or updating content, refer back to the saved goals and objectives to verify whether the documentation still meets user needs or requires updating. If necessary, update the goals and objectives to capture any changes in user needs.

Questions to consider when maintaining user goals and objectives:

- Do these goals and objectives still reflect what users are trying to accomplish? If not, what are your users' new goals and objectives?
- Have user needs changed since this documentation was created?
- Has the product changed in ways that affect these goals and objectives?
- Does the documentation clearly help users achieve these goals and objectives?
- Are there any new goals and objectives that should be added?

> Explore other templates from [The Good Docs Project](https://thegooddocsproject.dev/). Use our [feedback form](https://thegooddocsproject.dev/feedback/?template=User%20goals%20and%20objectives%20process) to give feedback on this template.
