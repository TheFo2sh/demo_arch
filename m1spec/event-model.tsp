namespace M1Spec;

/** A condition on a field of the event a policy reacts to. */
model PolicyCondition {
  field: string;
  operator: "eq" | "neq" | "gt" | "gte" | "lt" | "lte" | "contains";
  value: string;
}

/** One rule: when its condition holds (or always, without one), the policy issues the command. */
model PolicyRule {
  id: string;
  condition?: PolicyCondition;

  /** The command's id in the domain language; `commandName` is for reading, not read back. */
  command?: string;

  commandName?: string;
  description?: string;
}

/** What a policy does when an event reaches it: `event` is that event's step id in a story's event model. */
model PolicyReaction {
  event: string;
  rules: PolicyRule[];
}

/** A policy of a domain language, and its decision rules. */
model PolicyRules extends ContractOf {
  reactions: PolicyReaction[];
}

/** A time trigger of a domain language, and its schedule as a cron expression. */
model TimeTriggerSchedule extends ContractOf {
  cron?: string;
}

/** An item of a domain language in a system's column. */
model ColumnItem {
  language: string;
  id: string;
  name: string;
}

/** What sits in a system's column of one domain story's event model. */
model ColumnInStory {
  story: string;
  storyName?: string;
  commands: ColumnItem[];
  policies: ColumnItem[];
  events: ColumnItem[];
}

/**
 * A system - an actor of a domain language - and what sits in its column in each domain story's
 * event model. Its published API is `api-contracts/systems/{id}/main.tsp`, which M1Spec writes.
 */
model SystemColumns {
  id: string;
  name?: string;
  stories: ColumnInStory[];
}
