import { createElement } from "lwc";
import SkillBridgePlacements from "c/skillBridgePlacements";

const flushPromises = () => Promise.resolve().then(() => Promise.resolve());

describe("c-skill-bridge-placements", () => {
  afterEach(() => {
    while (document.body.firstChild)
      document.body.removeChild(document.body.firstChild);
  });

  it("renders the student selector and placement heading", async () => {
    const element = createElement("c-skill-bridge-placements", {
      is: SkillBridgePlacements
    });
    document.body.appendChild(element);
    await flushPromises();
    expect(element.shadowRoot.querySelector("lightning-card").title).toBe(
      "Skill Bridge Placement Matches"
    );
    expect(
      element.shadowRoot.querySelector("lightning-combobox")
    ).not.toBeNull();
  });
});
