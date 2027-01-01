const test = require("node:test");
const assert = require("node:assert/strict");

const {
  initialTickets,
  summarize,
  filterTickets,
  createTicket,
  toggleStatus
} = require("../site/tickets.js");

test("six seed tickets: four open two resolved", () => {
  assert.deepEqual(
    summarize(initialTickets()),
    {total:6,open:4,resolved:2,openHigh:2}
  );
});

test("seed copies are independent", () => {
  const items = initialTickets();
  items[0].status = "Resolved";

  assert.equal(
    initialTickets()[0].status,
    "Open"
  );
});

test("category plus case-insensitive search", () => {
  assert.deepEqual(
    filterTickets(initialTickets(),"Network"," wi-fi ")
      .map(t => t.id),
    ["L103"]
  );
});

test("create adds new open ticket, unique id and preserves prior records", () => {
  const seed = initialTickets();

  const updated = createTicket(seed,{
    title:"Mouse broken",
    location:"Lab B",
    category:"Computers",
    priority:"High"
  });

  assert.equal(seed.length,6);
  assert.equal(updated.at(-1).id,"L107");

  assert.deepEqual(
    summarize(updated),
    {total:7,open:5,resolved:2,openHigh:3}
  );
});

test("reject blank or invalid ticket input", () => {
  assert.throws(() =>
    createTicket(initialTickets(),{
      title:" ",
      location:"Lab B",
      category:"Computers",
      priority:"High"
    })
  );
});

test("resolve then reopen restores original count", () => {
  const updated = toggleStatus(initialTickets(),"L101");

  assert.deepEqual(
    summarize(updated),
    {total:6,open:3,resolved:3,openHigh:1}
  );

  assert.deepEqual(
    summarize(toggleStatus(updated,"L101")),
    {total:6,open:4,resolved:2,openHigh:2}
  );
});
test("counts only open high-priority tickets", () => {
  assert.equal(summarize(initialTickets()).openHigh, 2);
});

test("priority filter returns all high-priority tickets", () => {
  assert.deepEqual(
    filterTickets(initialTickets(), "", "", "High").map(t => t.id),
    ["L101", "L103", "L105"]
  );
});

test("category, priority and search filters work together", () => {
  assert.deepEqual(
    filterTickets(initialTickets(), "Network", "wi-fi", "High").map(t => t.id),
    ["L103"]
  );
});

test("open high-priority count updates after resolve and reopen", () => {
  const tickets = initialTickets();
  const resolved = toggleStatus(tickets, "L101");
  const reopened = toggleStatus(resolved, "L101");

  assert.equal(summarize(tickets).openHigh, 2);
  assert.equal(summarize(resolved).openHigh, 1);
  assert.equal(summarize(reopened).openHigh, 2);
});

test("DEMO: intentional CI failure", () => {
  assert.equal(2 + 2, 5);
});
