---
id: forwarder-80881239-signed-shortcut-lost
format: 2
title: cNGN's forwarder stops relaying for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; that signer can still call the target directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x808812398d1c26ce847d46722fa77d452e23404f'
  name: Forwarder
  project: cngn
  code: verified
  code_url: https://etherscan.io/address/0x808812398d1c26ce847d46722fa77d452e23404f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57da45ee907f9d58d781c6ed5abf730eb6673d80'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell accounts that sign forward requests to call cNGN directly, not through this forwarder, once they move
  to real code.
evidence_level: executed
checks:
- id: recover
  source: '0x808812398d1c26ce847d46722fa77d452e23404f'
  file: contracts/forwarder.sol
  line: 102
  has: ).recover(signature);
  says: verify recovers the signer of the EIP-712 forward request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x808812398d1c26ce847d46722fa77d452e23404f'
  file: contracts/forwarder.sol
  line: 105
  has: return (signer == req.from && req.nonce == _nonces[req.from]);
  says: the recovered signer must equal the request's from address
  for:
  - evidence-1
  - justification
  - what
- id: append
  source: '0x808812398d1c26ce847d46722fa77d452e23404f'
  file: contracts/forwarder.sol
  line: 149
  has: abi.encodePacked(req.data, req.from)
  says: the relayed call carries the signer's address for the target to treat as sender
  for:
  - action
  - what
- id: domain
  source: '0x808812398d1c26ce847d46722fa77d452e23404f'
  file: contracts/forwarder.sol
  line: 42
  has: EIP712("cNGN", "0.0.1")
  says: the forwarder's signing domain is named cNGN
  for:
  - project
- id: token-name
  call: '0x17cdb2a01e7a34cbb3dd4b83260b05d0274c8dab'
  fn: name()(string)
  is: cNGN
  says: the token the relayed mint called is cNGN
  for:
  - project
- id: tx-mint
  tx: '0xf9974c500178d835bc870123e1067a9d377836686649d1c45ccc1fca3f0f3f47'
  to: '0x808812398d1c26ce847d46722fa77d452e23404f'
  ok: true
  says: a relayed request (a cNGN mint) went through this forwarder
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0xf9974c500178d835bc870123e1067a9d377836686649d1c45ccc1fca3f0f3f47'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the relayed request reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-7702
  replay: '0xf9974c500178d835bc870123e1067a9d377836686649d1c45ccc1fca3f0f3f47'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, it still passes
  for:
  - evidence-2
  - what
- id: direct-mint
  call: '0x17cdb2a01e7a34cbb3dd4b83260b05d0274c8dab'
  fn: mint(uint256,address)(bool)
  args:
  - '25000000000'
  - '0xd4479bd126f2a96fb8dc5f196a63cb027a36f0e7'
  from: '0x568036c10b00ce1975d1408dc298cbd22f25af3b'
  at: 26408235
  is: true
  says: the same signer could make the same mint by calling cNGN directly, with no signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80881239, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only to signed-shortcut-lost, INFORMATIONAL PQ-19: cNGN''s meta-transaction
    forwarder relays a call only when the request''s from account signed it with ECDSA, with no ERC-1271 path; that
    account can make the same call directly (an eth_call at block 26408235 shows the signer minting on cNGN directly;
    at the pinned block its canMint is already 0). A replay passes under EIP-8151, reverts with real code at the
    signer, passes with an EIP-7702 delegation. Project cngn from the forwarder''s EIP712("cNGN", ...) line and
    the token''s name. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the forwarder recovers with ECDSA and requires the from account, the replays pass under EIP-8151 and with a delegation and fail with real code, a direct mint by the signer succeeds at an earlier block; the project rests on the EIP-712 domain line and the token name. INFORMATIONAL PQ-19 fits."
  claims: "3c3d9b0e9d66048ba1396156d8627cdf57139b86c967a0439131e5ecea35c7e5"
related: []
---

## What happens

This forwarder relays a call for an account, such as a cNGN mint, when that account signed the request with ECDSA. An account that moves to real code can no longer sign here; an EIP-7702 delegation keeps working. It can still call the token itself.

## Evidence

- [verify](https://etherscan.io/address/0x808812398d1c26ce847d46722fa77d452e23404f#code) recovers the signer and requires it to equal the request's from address.
- A [real mint relayed here](https://etherscan.io/tx/0xf9974c500178d835bc870123e1067a9d377836686649d1c45ccc1fca3f0f3f47) reverts when replayed with real code at its signer, and passes with a delegation.

## Reviewer notes

### Mechanism

execute (owner only) and executeByBridge (authorized bridges only) call _executeTransaction, which requires canForward(req.from) on the admin operations contract, checks blacklists, then verify: the EIP-712 hash of the request is recovered with ECDSA and must equal req.from with the next nonce. The call to req.to carries req.from appended (ERC-2771), so the target treats req.from as the sender. Under EIP-8151 a req.from with real code recovers nothing and verify returns false. The relayed transaction 0xf9974c50 minted cNGN for signer 0x5680...3af3b via executeByBridge; the same signer could call cNGN mint directly one block earlier with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry by own signature only: the forwarder registers nobody; it relays calls that the signer can also make directly (direct cNGN mint from the signer returns true at block 26,408,235).
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 90-106).
- Ruled out: breaks by itself: the replay under EIP-8151 alone passes; the forwarder gives the recovery all gas (OpenZeppelin ECDSA).
- Ruled out: dormant: paused() is false at the block and the forwarder relayed transactions in the last 90 days.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
