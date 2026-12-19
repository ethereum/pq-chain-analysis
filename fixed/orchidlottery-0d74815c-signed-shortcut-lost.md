---
id: orchidlottery-0d74815c-signed-shortcut-lost
format: 2
title: Orchid OXT lottery signers lose signed tickets once they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer takes real code; the signer can already pay directly, so migrating locks
  nothing.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  name: OrchidLottery
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0x0d74815c436524b0aad7b348ebb0f772d6a27135#code
  copies: 2
  family: 378d15075c09c18280ab5ffca89dd932
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Pay recipients through give() from the signer's own account, or fund a fresh signer key with push, before
  moving a signer to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  line: 237
  has: address signer = ecrecover(keccak256(
  says: grab recovers the ticket's signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: pot
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  line: 264
  has: take(funder, signer, recipient, amount, ratio, receipt);
  says: grab pays from the pot of the recovered signer
  for:
  - evidence-1
  - what
- id: pay
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  lines:
  - 185
  - 209
  has: require(token_.transfer(recipient, amount));
  says: take pays the recipient OXT from the funder's pot for that signer
  for:
  - evidence-1
  - what
- id: give
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  lines:
  - 267
  - 270
  has: address signer = msg.sender;
  says: give lets the signer pay from its pot by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  lines:
  - 287
  - 304
  has: if (escrow != 0)
  says: pull lets the funder withdraw the pot's amount at once; only escrow waits for the unlock
  for:
  - notes
- id: push
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  line: 138
  has: require(token_.transferFrom(funder, address(this), total));
  says: push funds a pot for any signer key from the funder's own OXT
  for:
  - action
  - evidence-3
  - whose
- id: token
  call: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  fn: what()(address)
  args: []
  is: '0x4575f41308ec1483f3d399aa9a2826d74da13deb'
  says: the lottery pays in OXT
  for:
  - evidence-3
  - what
- id: balance
  call: '0x4575f41308ec1483f3d399aa9a2826d74da13deb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  is: '0'
  says: the lottery holds no OXT, so no pot is funded at the block
  for:
  - evidence-3
  - what
- id: no-3000
  bytecode: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  has: 610bb8
  absent: true
  says: the runtime code pushes no constant 3,000 gas
  for:
  - notes
- id: team
  source: '0x0d74815c436524b0aad7b348ebb0f772d6a27135'
  file: lottery.sol
  line: 2
  has: The Orchid Authors
  says: the source is copyright the Orchid authors
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-0d74815c, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Orchid OrchidLottery: grab pays a recipient from a funder''s pot on a ticket whose signer comes
    from ecrecover (lottery.sol 237), with no ERC-1271 path. Not PQ-15: the signer can already empty the pot''s
    amount with give (lines 267-270), paying any address, itself included, with no signature and no delay, so migrating
    takes nothing more from a recipient; only the escrow waits for warn. Moved from PQ-15 CRITICAL to PQ-19 signed-shortcut-lost,
    INFORMATIONAL: a signer whose account takes real code loses the ticket shortcut, while give still works. Holds
    no OXT and no ETH at the block. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grab recovers the ticket signer by ecrecover (lottery.sol:237) and pays its pot via take (264); give (267-270) pays directly; what() is OXT and balance 0 at the block"
  claims: "5c24b51c30588d9677350518e009594a54d03bd6c4ce558d65fbb64dbdc9a993"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 2 of lottery.sol in the verified source reads \"Copyright (C) 2017-2019  The Orchid Authors\"."
  claims: "4706fc23b4a1d6edbe41631b79e10108e9feefb61daf4117726adb7c0f304305"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: orchid: lottery.sol:2 reads \"The Orchid Authors\"; all 10 checks and the header facts hold on the node"
  claims: "55f51ccac78a1c1754656bab4f94cc323c97948eaae224ee5e04048739dde532"
related: []
---

## What happens

Orchid's OXT lottery pays a recipient from a funder's pot for a winning ticket the pot's signer signed with ECDSA. A signer whose account takes real code can no longer sign tickets, but can still pay by calling give(). It holds no OXT at the block.

## Evidence

- [grab](https://etherscan.io/address/0x0d74815c436524b0aad7b348ebb0f772d6a27135#code) recovers the ticket's signer with ecrecover and pays from that signer's pot.
- [give](https://etherscan.io/address/0x0d74815c436524b0aad7b348ebb0f772d6a27135#code) pays from the same pot when the signer calls it directly, with no signature.
- The [lottery](https://etherscan.io/address/0x0d74815c436524b0aad7b348ebb0f772d6a27135) holds 0 OXT at block 26,438,999: no pot is funded today, and any funder can fund one with push.

## Reviewer notes

### Mechanism

grab (lines 220-265) checks the reveal against the commit and the win ratio, hashes the ticket with the chain id and this address, recovers the signer with ecrecover over the eth-signed hash (line 237), requires a non-zero result, records the ticket per recipient, and calls take(funder, signer, ...) (line 264). take (lines 184-216) looks up lotteries_[funder].pots_[signer] and transfers up to pot.amount_ in OXT to the recipient (line 209); when amount_ runs short it zeroes escrow_ instead of paying it. give (lines 267-270) calls the same take with signer = msg.sender, so the signer pays any recipient directly, with no signature; this works for a signer account with real code. pull (lines 287-304) lets the funder withdraw amount_ at any time; only escrow_ waits for warn plus one day. Under EIP-8151 ecrecover returns zero for a signer whose account has real code, so grab reverts and its outstanding tickets stop paying. The row was filed as a signature checked again after the recipient relied on it; it is not that: at any time the signer can empty amount_ to any address through give, and the funder through pull, so a recipient never relied on a balance the signer could not already take back, and migrating adds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a signature checked again after the recipient relied on it: the signer can already move the whole paying balance to any address with give (lines 267-270) and the funder can pull it at once (lines 290-295), so it is a notice.
- Ruled out: a gas amount fixed in the code: Solidity 0.5.13's ecrecover forwards all gas, and the runtime code has no PUSH2 3000 (0x610bb8).
- Ruled out: an ERC-1271 path for a signer with real code: grab has none (lines 220-265).
- Ruled out: a proxy or upgrade: the tool read no proxy slots and no upgrade function.
- Team: line 2 of lottery.sol in the verified source reads "Copyright (C) 2017-2019  The Orchid Authors".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
