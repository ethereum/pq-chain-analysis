---
id: nebula-bc5a6045-rotate-signer-before-migrating
format: 2
title: Nebula's oracle updates refuse a consul whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works while Gravity's consuls can still reach its quorum of three; they can replace their list there
  before migrating.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  name: Nebula
  code: verified
  code_url: https://etherscan.io/address/0xbc5a6045d012bcae3996d612f7c7ded48adec5a6#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a consul's key in the Gravity contract with updateConsuls before that consul moves its account to
  real code.
evidence_level: source
checks:
- id: consul-recover
  source: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  file: Nebula.sol
  line: 242
  has: 'count += ecrecover(dataHash, v[i], r[i], s[i]) == consuls[i] ? 1 : 0;'
  says: updateOracles recovers each consul signature with ecrecover and counts those that match the consul list
  for:
  - evidence-1
  - justification
  - what
- id: consuls-read
  source: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  file: Nebula.sol
  line: 239
  has: address[] memory consuls = Gravity(gravityContract).getConsuls();
  says: the consul list is read from the Gravity contract
  for:
  - evidence-1
  - what
- id: set-oracles
  source: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  file: Nebula.sol
  lines:
  - 244
  - 246
  has: require(count >= bftValue, "invalid bft count"); oracles = newOracles;
  says: enough matches replace the oracle list
  for:
  - what
- id: gravity
  call: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  fn: gravityContract()(address)
  is: '0x7e36fea9672dff7965d155c29811eab235c113a1'
  says: Nebula's Gravity contract is 0x7e36fea9672dff7965d155c29811eab235c113a1
  for:
  - action
  - what
- id: consuls
  call: '0x7e36fea9672dff7965d155c29811eab235c113a1'
  fn: getConsuls()(address[])
  is:
  - '0x977fa57a02cc421e26099a4f499605cb7dd853d2'
  - '0xd13a6cd149336a323f925fd5b660e322e048558e'
  - '0x6ac9bd01c19abff57119e859652d4a2a5e4f9217'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  says: Gravity lists three consul keys and two zero entries
  for:
  - justification
  - what
- id: c1
  code: '0x977fa57a02cc421e26099a4f499605cb7dd853d2'
  is: empty
  says: the first consul is an account without code
  for:
  - what
- id: c2
  code: '0xd13a6cd149336a323f925fd5b660e322e048558e'
  is: empty
  says: the second consul is an account without code
  for:
  - what
- id: c3
  code: '0x6ac9bd01c19abff57119e859652d4a2a5e4f9217'
  is: empty
  says: the third consul is an account without code
  for:
  - what
- id: oracles
  call: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  fn: getOracles()(address[])
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  says: Nebula's oracle list holds only the zero address
  for:
  - what
- id: pulses
  call: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  fn: lastPulseId()(uint256)
  is: 0
  says: no pulse has been recorded
  for:
  - what
- id: rotate-src
  source: '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  file: Nebula.sol
  lines:
  - 24
  - 38
  has: rounds[roundId] = newConsuls; lastRound = roundId;
  says: Gravity's updateConsuls installs a new consul list signed by the current consuls
  for:
  - action
  - justification
- id: rotate-sel
  selector: '0x7e36fea9672dff7965d155c29811eab235c113a1'
  fn: updateConsuls(address[],uint8[],bytes32[],bytes32[],uint256)
  says: the Gravity contract's code has updateConsuls
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbc5a6045d012bcae3996d612f7c7ded48adec5a6'
  is: 0
  says: Nebula holds no ETH
  for:
  - notes
- id: bft-g
  call: '0x7e36fea9672dff7965d155c29811eab235c113a1'
  fn: bftValue()(uint256)
  is: 3
  says: Gravity needs three matches to replace its consul list
  for:
  - justification
- id: reader
  storage: "0x43874993ecbef0b78d474471cb012c65247f0b3a"
  slot: "0x1"
  is: "0x000000000000000000000000bc5a6045d012bcae3996d612f7c7ded48adec5a6"
  says: "the one contract that stores this oracle’s address"
  for: [notes]
- id: reader-holds
  call: "0x01e0e2e61f554ecaaec0cc933e739ad90f24a86d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x43874993ecbef0b78d474471cb012c65247f0b3a"]
  is: 1000000000000000000
  says: "it holds 1 GTON"
  for: [notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc5a6045, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: false; two of Gravity''s five consul slots are zero and match any failed recovery,
    and the quorum is 3, so one live consul still replaces the oracle list; updates stop only when all three consuls
    move; what-1 / key-state: the card should say that one consul''s signature is enough, because the two zero slots
    already count as two of the three matches (the card was edited after this answer)'
- who: reader-199, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Nebula (Gravity): updateOracles replaces the oracle list when enough consuls of its Gravity contract
    0x7e36...13a1 sign it, each checked with ECDSA (no ERC-1271), and Gravity''s updateConsuls lets the consuls
    replace their own list, so the author moved the row from fixed-signer to rotate-signer-before-migrating: PQ-17
    INFORMATIONAL, covered (consuls send their own update; nothing pays out; 0 ETH held). Correction by the reader
    on the refuter''s objection: the justification no longer says it breaks when one consul migrates; it says it
    works while the consuls can still reach the quorum of three (bftValue 3, refuter''s check bft-g added).'
- who: "reader-199"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Nebula (Gravity): updateOracles replaces the oracle list when enough consuls of its Gravity contract 0x7e36...13a1 sign it, each checked with ECDSA (no"
  claims: "acc0c8f664d0d53e1b212c8b1809d26b71558a2eab6d090094caa37a6b4ea442"
related: []
---

## What happens

Nebula replaces its oracle list when enough consuls of its Gravity contract sign the new list, each checked with ECDSA. A consul whose account takes real code stops counting; an EIP-7702 delegation keeps working. Its oracle list holds only the zero address and it has recorded no pulse.

## Evidence

- [updateOracles](https://etherscan.io/address/0xbc5a6045d012bcae3996d612f7c7ded48adec5a6#code) recovers each consul signature with ECDSA and compares it with Gravity's consul list.

## Reviewer notes

### Mechanism

updateOracles (Nebula.sol, lines 236-248) hashes the new oracle list, reads the consul list from Gravity(gravityContract).getConsuls() (line 239), recovers one signature per consul with ecrecover and counts matches (line 242), requires the count to reach bftValue (3 at the block) and stores the new oracles (line 246). gravityContract is 0x7e36fea9672dff7965d155c29811eab235c113a1, whose consul list at the block is three EOAs and two zero entries. In Gravity, updateConsuls (lines 24-39 of the same verified file; its selector is in the code at that address) replaces the consul list when the current consuls sign the new one. sendHashValue (lines 219-234) compares recoveries with Nebula's own oracle list, which holds five zero entries at the block; lastPulseId is 0. Once the consuls install a real oracle list, those oracle keys are trusted the same way and replaced by the consuls.

### Checks

- Readers: one. The unverified contract 0x43874993 stores this oracle's address and has held 1 GTON since 2021 and nothing else; it was called once. No other storage or code holds the address (every storage change and all code created on mainnet from its creation to block 26,500,000, searched for its address). The 1 GTON is the team's own: it came from 0xced486e3, which received GTON's first mint and funded the account that built this oracle and its port. Nobody else loses if a consul's signature stops counting.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a consul with code: updateOracles has none (lines 236-248).
- Ruled out: sendValueToSubByte, sendValueToSubInt, sendValueToSubString and subscribe check only msg.sender against the oracle list (lines 250-293), with no signature, so an oracle with real code still calls them directly.
- Ruled out: funds: Nebula holds 0 ETH at the block and has no function that pays out; the subscription reward is only a stored number (lines 285-293).
- Ruled out: a gas amount fixed in the code: ecrecover is called with all gas (lines 223, 242).
- Ruled out: unfixed: nothing of value is paid on a consul's signature here and updateOracles is public, so the consuls can send their own update and vouch for it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: its consuls' quorum alone changes its oracles; the rating waits on a search for its readers.
- 2026-12-31: question closed: its one reader holds nothing of value; back to fixed/ (#6858).
