---
id: seatstream-5796681c-fixed-signer
format: 2
title: Seat sales stop if the keeper's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the keeper's account takes real code; new seats then stop and no money is locked.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  name: SeatStream
  code: verified
  code_url: https://etherscan.io/address/0x5796681c3e1c34b799e1b2c30d9391816ca1d969#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 90
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new contract with another keeper before the keeper's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  line: 98
  has: if (err != ECDSA.RecoverError.NoError || signer != keeper) revert BadSignature();
  says: open reverts unless the ECDSA-recovered signer is the keeper
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  lines:
  - 96
  - 97
  has: ECDSA.tryRecover(openDigest(tokenId, msg.sender, nonce, deadline), signature);
  says: the signed digest names the caller as depositor, so the buyer sends the open
  for:
  - what
- id: setdep
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  line: 100
  has: p.depositor = msg.sender;
  says: open, after the keeper check, makes the caller a position's depositor
  for:
  - what
- id: immutable
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  line: 27
  has: address public immutable keeper;
  says: the keeper is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  line: 81
  has: keeper = keeper_;
  says: the keeper is set in the constructor
  for:
  - action
  - what
- id: withdraw
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  lines:
  - 256
  - 264
  has: if (p.depositor != msg.sender) revert NotDepositor();
  says: a depositor withdraws by calling, with no signature
  for:
  - justification
  - what
- id: claim
  source: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  file: src/SeatStream.sol
  lines:
  - 210
  - 214
  has: _send(payee, amount);
  says: claim pays everything streamed to the payee
  for:
  - whose
- id: keeper
  call: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  fn: keeper()(address)
  is: '0x4c4f73167deda7bcccb3cfafd7197d8627e029c0'
  says: the keeper at the block
  for:
  - action
- id: keepercode
  code: '0x4c4f73167deda7bcccb3cfafd7197d8627e029c0'
  is: empty
  says: the keeper's account has no code at the block
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  is: '49931944444444444'
  says: the contract holds 0.0499 ETH
  for:
  - evidence-3
  - justification
  - whose
- id: claimable
  call: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  fn: claimable()(uint256)
  is: '49931944444444444'
  says: all of the balance is streamed and owed to the payee
  for:
  - evidence-3
  - justification
  - whose
- id: opensoff
  call: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  fn: opensDisabled()(bool)
  is: 'false'
  says: opens are not disabled at the block
  for:
  - evidence-3
- id: tx
  tx: '0xdd6965a69990b4e7e649abfebb43407d5b6a8749207817e9829b0b37ca5f972d'
  to: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  ok: true
  says: a buyer's open succeeded
  for:
  - evidence-2
- id: opened
  logs: '0x5796681c3e1c34b799e1b2c30d9391816ca1d969'
  topic: '0x845855e587a69a0b1a7f70b349fc0e31fe91892e001e45291e2efff250fc32e6'
  from: 26184490
  to: 26184490
  count: 1
  says: the contract emitted one Opened event in that block
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5796681c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: buyers lose nothing (a failed open reverts their ETH) and the operator, whose keeper
    signs, is the one who loses while the buyer sends the checking call; by the lead''s interim rule (#209) it should
    say no-vouch, not third-party'
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SeatStream: a seat opens only with a signature from the keeper 0x4c4f...29c0 (no code), fixed at
    deployment; the signed message names the caller as depositor (lines 96-97), so buyers send the opens; the ETH
    held equals claimable() and is owed to the payee (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party.
    The refuter objected that no third party loses (a refused buyer keeps its ETH, the operator loses sales) and
    asked for no-vouch under the lead''s interim rule; the reader kept third-party because the owner''s PQ-17 ruling
    of 2026-12-19 is the specific rule for a trusted key (''users who submit the key''s signatures cannot make that
    key vouch: unfixed: third-party''), as for the lane''s other free-mint cards. Both labels say unfixed; an owner
    may relabel.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. SeatStream: a seat opens only with a signature from the keeper 0x4c4f...29c0 (no code), fixed at deployment; the signed message names the caller as depositor (lines 96-97), so buyers send the opens; the ETH held equals claimable() and is owed to the payee (whose operator). PQ-17 INFORMATIONAL with unfixed: third-party. The refuter objected that no third party loses (a refused buyer keeps its ETH, the operator loses sales) and asked for no-vouch under the lead's interim rule; the reader kept third-party because the owner's PQ-17 ruling of 2026-12-19 is the specific rule for a trusted key ('users who submit the key's signatures cannot make that key vouch: unfixed: third-party'), as for the lane's other free-mint cards. Both labels say unfixed; an owner may relabel."
  claims: "c00b2a294aff4cf284ea0e47c3530cf9aa8c58b6289a0b738ce914152e9e827a"
related: []
---

## What happens

Opening a prepaid seat needs a signature from the keeper, a key fixed at deployment. If the keeper's account takes real code, no seat can open; an EIP-7702 delegation keeps working. Buyers send the opens and cannot make the keeper vouch; withdrawals need no signature.

## Evidence

- [open](https://etherscan.io/address/0x5796681c3e1c34b799e1b2c30d9391816ca1d969#code) recovers the signer and reverts unless it is the immutable keeper.
- [A buyer opened a seat](https://etherscan.io/tx/0xdd6965a69990b4e7e649abfebb43407d5b6a8749207817e9829b0b37ca5f972d) with the keeper's signature at block 26,184,490.
- The [contract](https://etherscan.io/address/0x5796681c3e1c34b799e1b2c30d9391816ca1d969) holds 0.05 ETH, all streamed and owed to the payee; opens are not disabled.

## Reviewer notes

### Mechanism

open (SeatStream.sol lines 88-105) builds an EIP-712 digest over tokenId, msg.sender as depositor, the token's nonce and a deadline, recovers it with OpenZeppelin ECDSA.tryRecover and reverts unless the result equals the immutable keeper (line 98). keeper is set once in the constructor (line 81) and nothing else writes it; the contract has no admin and no proxy. open is the only function that sets a position's depositor (line 100). Because the digest binds msg.sender, the buyer must send the open; the buyer cannot make the keeper's account vouch. withdraw, withdrawTo, collectRefund, claim, release, revokeOpens, pause, resume and disableOpens use caller checks only, so they keep working whatever code the keeper's account holds. At the block the contract's ETH balance equals claimable (0.0499 ETH), so no position or refund holds money: it is streamed ETH that claim pays to the payee.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a keeper with code: open calls only ECDSA.tryRecover (lines 96-98)
- Ruled out: a way to replace the keeper: it is immutable (line 27), written only in the constructor (line 81); no proxy, no admin
- Ruled out: locked funds: withdraw (lines 120-122, 256-265) needs only the depositor as caller; at the block balance equals claimable, so no deposit is held
- Ruled out: operator paths: release, revokeOpens, pause and resume check msg.sender against keeper or payee, which works for an account with real code
- Ruled out: a signature others already acted on: a buyer pays only in the open that checks it, and the keeper or payee can void any authorization with revokeOpens (lines 168-173) without migrating
- Ruled out: a break with nobody migrating: tryRecover forwards all gas, and the open of 0xdd6965a6 used 100,993 of its 106,080 gas limit, a margin above the 3,100 more a cold recovery costs
- Ruled out: covered by the amended text: the buyer sends the paying call (digest binds msg.sender) and the keeper's money is not what is at stake, so the ruling of 2026-12-19 gives third-party

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
