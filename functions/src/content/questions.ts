/**
 * Daily question packs. Everyday is free; the others need Duosy Plus.
 * `adult` packs also need both members to have confirmed they are 18+.
 *
 * Each pack holds 365 questions (one year of daily questions), kept in
 * `packs/<id>.json` — the single source the app's bundled copy is generated
 * from (`tool/gen_question_packs.mjs`). Questions are ordered in 12 monthly
 * themes. Question ids are stable: never reuse, renumber or delete an id;
 * add new questions at the end.
 */
import everyday from "./packs/everyday.json";
import deep from "./packs/deep.json";
import longDistance from "./packs/longDistance.json";
import bestFriends from "./packs/bestFriends.json";
import spicy from "./packs/spicy.json";

export interface PackQuestion {
  id: string;
  text: string;
  /** The monthly theme it belongs to ("Food & kitchen"), shown in the app. */
  theme: string;
}

export interface QuestionPack {
  id: string;
  title: string;
  premium: boolean;
  adult: boolean;
  /** Which pair modes the pack suits. */
  modes: Array<"couple" | "friends">;
  questions: PackQuestion[];
}

/** Days in one pass through a pack, in its written order. */
export const QUESTIONS_PER_YEAR = 365;

export const QUESTION_PACKS: Record<string, QuestionPack> = {
  everyday: {
    id: "everyday",
    title: "Everyday",
    premium: false,
    adult: false,
    modes: ["couple", "friends"],
    questions: everyday,
  },
  deep: {
    id: "deep",
    title: "Deep talk",
    premium: true,
    adult: false,
    modes: ["couple", "friends"],
    questions: deep,
  },
  longDistance: {
    id: "longDistance",
    title: "Long distance",
    premium: true,
    adult: false,
    modes: ["couple", "friends"],
    questions: longDistance,
  },
  bestFriends: {
    id: "bestFriends",
    title: "Best friends",
    premium: true,
    adult: false,
    modes: ["friends"],
    questions: bestFriends,
  },
  spicy: {
    id: "spicy",
    title: "After dark (18+)",
    premium: true,
    adult: true,
    modes: ["couple"],
    questions: spicy,
  },
};

export const DEFAULT_PACK = "everyday";
