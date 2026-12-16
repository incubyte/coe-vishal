# Development plan: prescription refill request API

Part 1 · Day 2 · [day file](../../part-1/day-02-tdd-thin-slices.md)

A Rails API, built **test-first and by hand**, one thin vertical slice at a
time. Each slice is committed when it goes green.

## Rules

- **Vertical:** every slice works end to end: an HTTP request goes in and a
  real response comes out. "Add the Patient model" is a layer, not a slice.
- **Demo-able:** one request spec or one `curl` shows it working.
- **Thin:** minutes to build. If a slice would take more than about 15
  minutes, split it.
- **One failing test at a time:** commit `red: <behaviour>`, then make it
  pass and commit `green: <behaviour>`.
- **No design beyond the next slice** until the current slice is green and
  committed.

## Bands

| Band | What it adds | Aim |
|---|---|---|
| A. Walking skeleton | Something that answers over HTTP | 1–2 slices |
| B. Core request | Patient asks for a refill and gets `pending` back | 2–3 slices |
| C. Duplicate guard | Second pending request for the same prescription is rejected | 1–2 slices |
| D. Clinician approval | Pending → approved | 2–3 slices |
| E. Refills remaining | Counting refills and running out | 2–3 slices |
| F. Concurrency | The guard holds for two requests at the same moment | 1–2 slices |
| G. Edges (only if time) | Unknown prescription, wrong patient, etc. | any |

Bands A–C are the planner's **core slice**: one clinic, one patient, a refill
request and the duplicate guard. **Time box: 90 minutes.**

## Slices

★ marks where the planner's core slice ends (time box: 90 minutes).

| # | Band | Slice (demo-able behaviour) | Demo / test |
|---|---|---|---|
| 1 | A | The app boots and answers `GET /up` with 200 | request spec, `curl /up` |
| 2 | A | `POST /prescriptions/1/refill_requests` returns 201 `pending` (hard-coded) | request spec, `curl -X POST` |
| 3 | B | The refill request is stored for a real prescription of one patient in one clinic; `GET /refill_requests/:id` returns it | request spec |
| 4 | B | Unknown prescription returns 404 | request spec |
| 5 ★ | C | A second request while one is pending returns 409; still one pending request | request spec |
| 6 | D | A clinician approves a pending request: 200 `approved`, with who and when | request spec |
| 7 | D | Approving a request that is not pending returns 409 | request spec |
| 8 | D | After approval, a new request for the same prescription is allowed | request spec |
| 9 | E | Approval uses up one refill (`refills_remaining` goes down by one) | request spec |
| 10 | E | Requesting a refill with none remaining returns 422 | request spec |
| 11 | E | Approving when none remain returns 422 | request spec |
| 12 | F | Two requests at the same moment: exactly one 201 and one 409 | concurrency spec |
| 13 | F | Two approvals at the same moment: one 200, one 409, refills down by exactly one | concurrency spec |

## Slice details

Only the next band is detailed. The rest stay as one line each until the
band before them is green and committed.

### Band A: walking skeleton

Goal: prove the whole path works (routing, controller, JSON response, the
test setup and the commit rhythm) before there is any domain logic.

#### A1. The app boots and answers

Rails 8 generates `GET /up` (`rails/health#show`), so this slice is mostly
free. The hand-written part is the **first request test**, which proves the
test setup works.

```http
GET /up HTTP/1.1
Host: localhost:3000
```

```http
HTTP/1.1 200 OK
Content-Type: text/html; charset=utf-8
```

- **Test:** a request to `/up` returns 200.
- **Demo:** `curl -i http://localhost:3000/up`
- **Done when:** the test passes in a clean checkout with one command.

#### A2. The refill endpoint exists and answers `pending`

The real URL with a **hard-coded** response: no models, no database, no
patient or clinic yet.

```http
POST /prescriptions/1/refill_requests HTTP/1.1
Host: localhost:3000
Content-Type: application/json
Accept: application/json
```

No request body yet.

```http
HTTP/1.1 201 Created
Content-Type: application/json; charset=utf-8

{
  "status": "pending"
}
```

- **Test (red first):** POST to `/prescriptions/1/refill_requests` returns
  `201` and a JSON body whose `status` is `"pending"`.
- **Demo:**
  ```sh
  curl -i -X POST http://localhost:3000/prescriptions/1/refill_requests \
    -H 'Accept: application/json'
  ```
- **Done when:** the test is green and committed (`red:` then `green:`).
- **Not in this slice:** an `id` in the response, persistence, a
  `Prescription` model, validating the prescription id, the duplicate
  guard. Each of those waits for its own failing test in band B or C.

#### Decided now, because A2 needs it

| Decision | Choice | Why now |
|---|---|---|
| Resource shape | `refill_requests` nested under `prescriptions` | A refill is always for one prescription; the URL is the contract A2 tests |
| Create status | `201 Created` | A2's test asserts it |
| Status field | `"status": "pending"` as a string | A2's test asserts it |
| Test framework | RSpec request specs | The first test in A1 needs it |

Deliberately **not** decided yet: the error status for a duplicate (band C),
how a request leaves `pending` (band D), the patient and clinic shape
(band B).

## Questions settled while building

| Question | Answer, and the slice that settled it |
|---|---|
| **B:** does the clinic need to exist yet? | Yes, as plain data: a patient belongs to a clinic (slice 3). No clinic endpoints. |
| **C:** what makes a request stop being pending? | Approval (slice 6). The guard only counts `pending`, so a new request is allowed after approval (slice 8). |
| **D:** can a clinician reject as well? | Not built: no slice asked for it. |
| **E:** does running out block the request, the approval, or both? | Both: the request answers 422 (slice 10), and so does the approval if refills ran out after the request was made (slice 11). |
| **F:** which test proves the guard breaks? | Two threads with a barrier between validation and insert (slice 12); the same pattern for two approvals (slice 13). |

## Setup

- Ruby 3.4, Rails 8.1 (API only), RSpec, PostgreSQL.
- Docker Compose runs PostgreSQL and the test suite; see the
  [README](README.md).
