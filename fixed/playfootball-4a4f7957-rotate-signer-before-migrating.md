---
id: playfootball-4a4f7957-rotate-signer-before-migrating
format: 2
title: PlayFootball's free-mint signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Free mints stop if the signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  name: PlayFootball
  code: bytecode
  code_url: https://etherscan.io/address/0x4a4f7957b5124cfe59e39173e81303484e65ef25#code
  copies: 6
  family: 3445850437b7fe4caec1f247e97bf287
  upgradeable: 'no'
  admin: '0xcf730f3a3806c7baa19f38f2e09109df9fcda8ce'
value:
  usd: 72
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setAdminAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: name()(string)
  is: PlayFootball
  says: the contract names itself PlayFootball
  for:
  - name
- id: sel-mint
  says: the signed mint function is in the code
  bytecode: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  has: 63cb799eee
  for:
  - what
- id: mint-sig
  call: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  data: '0xcb799eee00000000000000000000000000000000000000000000000000000000000f423f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not authorized to mint
  says: a well-formed signature by another key is refused
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  slot: '0x10'
  is: '0x0000000000000000000000000e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  says: the stored signer
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x0e0eae8c7faa02bc35e7237aa57a0ad4ee47fa72'
  is: empty
  says: the signer has no code today
  for:
  - what
- id: setter
  selector: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: setAdminAddress(address)
  says: a setter for the signer exists
  for:
  - action
  - evidence-1
  - justification
- id: setter-owner
  call: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: setAdminAddress(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner may replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: owner()(address)
  is: '0xcf730f3a3806c7baa19f38f2e09109df9fcda8ce'
  says: the owner is set
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xcf730f3a3806c7baa19f38f2e09109df9fcda8ce'
  min: 16
  says: the owner has sent transactions
  for:
  - notes
- id: tx
  tx: '0x169c5bfd6b5844da7e45ec7d5e04a03ccdebc01b07df9239e70313e8d7784125'
  to: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  ok: true
  says: a signed mint ran
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: earned
  call: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: tokensEarned()(uint256)
  is: '62'
  says: 62 signed mints so far
  for:
  - what
- id: earned-cap
  storage: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  slot: '0x9'
  is: '0x00000000000000000000000000000000000000000000000000000000000007d0'
  says: the signed mint's cap is 2,000
  for:
  - what
- id: sale-on
  storage: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the paid sale is on
  for:
  - what
- id: paid-mint
  selector: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: mintPlayer(uint256)
  says: a paid mint function is in the code
  for:
  - what
- id: paid-mint-no-sig
  call: '0x4a4f7957b5124cfe59e39173e81303484e65ef25'
  fn: mintPlayer(uint256)
  args:
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x583f0b97'
  says: with no ETH the paid mint stops only at its payment check, asking no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4a4f7957, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract also mints with no signature (mintPlayer, 0.04 ETH each, sale on); the card
    should say only its free earned mint (62 of 2,000 done) needs the signer, and only that mint stops (the card
    was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PlayFootball (unverified): the free earned mint needs the signature of the signer in slot 16
    (no ERC-1271, all gas; 62 of 2,000 used); the owner (live key) can replace it with setAdminAddress. Re-rated
    from LOW to INFORMATIONAL PQ-17. The refuter''s objection is taken: the card now says only the free mint needs
    the signer; mintPlayer (0.04 ETH, sale on) needs none. Stays a candidate (bytecode only).'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing node check (stored EOA signer, signature refused, owner-only setter with a live owner, signed mint tx, paid mint without signature); PQ-17 INFORMATIONAL with liveness impact and a setAdminAddress action fit the migration-notice rules."
  claims: "9f1ce91b61560f72a3d58cbe3c031abbfe9a5aac7418266daa34019a8e4b4a96"
related: []
---

## What happens

PlayFootball's free earned mint gives a token to the caller only with a stored signer's ECDSA signature (62 of 2,000 used); the paid mint needs no signature. If that signer's account moves to real code, the free mints stop; an EIP-7702 delegation keeps working.

## Evidence

- The [contract](https://etherscan.io/address/0x4a4f7957b5124cfe59e39173e81303484e65ef25#code) refuses a mint whose signature does not recover its stored signer, and its owner can replace that signer.
- A signed [mint](https://etherscan.io/tx/0x169c5bfd6b5844da7e45ec7d5e04a03ccdebc01b07df9239e70313e8d7784125) succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation. Function 0xcb799eee(uint256 id, bytes sig) checks the id was not used, recovers an address from sig with the ecrecover precompile (staticcall with all remaining gas), and requires it to equal the address at storage slot 16, else reverts 'Not authorized to mint'; then mints one token to msg.sender. setAdminAddress(address) (0x2c1e816d) writes slot 16 and is owner-only (owner at slot 6, an account without code that has sent transactions).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: a signature that recovers another address reverts 'Not authorized to mint' with no other branch in the decompilation.
- Ruled out: fixed gas: the precompile staticcall takes GAS, all remaining gas.
- Ruled out: a direct mint for users: the only other mint (0x04c12ef1) is owner-only and mints to the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
