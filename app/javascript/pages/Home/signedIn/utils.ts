export {
  pluralize,
  toSentence,
  secondsToDisplay,
  percentOf,
  logScale,
} from "../../../utils";

// Fixed order, defined per theme in garuda.css. Series past the eighth are
// folded into "Other" so a colour is never reused.
export const CHART_COLORS = [1, 2, 3, 4, 5, 6, 7, 8].map(
  (slot) => `var(--chart-${slot})`,
);
export const OTHER_COLOR = "var(--chart-other)";
