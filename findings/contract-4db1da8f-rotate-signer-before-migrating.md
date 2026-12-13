---
id: contract-4db1da8f-rotate-signer-before-migrating
format: 2
title: Token payouts stop if the validator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: The validator's signature check fails only if that key's account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  code: bytecode
  code_url: https://etherscan.io/address/0x4db1da8f683262a7c40f659845dc73c9ea159fdd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
evidence_level: bytecode
checks:
- id: tx
  tx: '0x8aee14b67380c7a71fbb11bfc1aaee9352252342911c5b87cab7c8e4116964a2'
  to: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  ok: true
  says: a real payout call to this contract succeeded
  for:
  - evidence-1
  - what
- id: replayed
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  data: '0x24f3d506000000000000000000000000f8428a5a99cb452ea50b6ea70b052daa3df4934f0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412c396238417cfdf9f86f8453f62166cab46e738425a3f0a37b080cc9662814e105f57a5bc69474916a6c13bc12a82f18409b3186a0415a79ba88a691032eb11b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e7db2dce4399317342ba4461cbc4702d87e9b45'
  at: 26422897
  is: 0x
  says: the same payout call, re-run just before its block, succeeds
  for:
  - evidence-1
  - what
- id: revoked
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  data: '0x24f3d506000000000000000000000000f8428a5a99cb452ea50b6ea70b052daa3df4934f0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412c396238417cfdf9f86f8453f62166cab46e738425a3f0a37b080cc9662814e105f57a5bc69474916a6c13bc12a82f18409b3186a0415a79ba88a691032eb11b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e7db2dce4399317342ba4461cbc4702d87e9b45'
  at: 26422897
  override:
    '0x4db1da8f683262a7c40f659845dc73c9ea159fdd':
      stateDiff:
        '0x98ca9ed4630a471aee5e48261e014ab044e509131522b3e7704ce87b06048481': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x4c01805a000000000000000000000000577241cbba960ee48eef60ac0a86d77e41dc20a1'
  says: with the validator role of 0x577241cb cleared, the same payout reverts naming the recovered signer
  for:
  - evidence-1
  - justification
  - what
- id: hasrole
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x408a36151f841709116a4e8aca4e0202874f7f54687dcb863b1ea4672dc9d8cf'
  - '0x577241cbba960ee48eef60ac0a86d77e41dc20a1'
  is: true
  says: the recovered signer holds the validator role at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-empty
  code: '0x577241cbba960ee48eef60ac0a86d77e41dc20a1'
  is: empty
  says: the validator key's account has no code at the block
  for:
  - justification
  - what
- id: roleadmin
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x408a36151f841709116a4e8aca4e0202874f7f54687dcb863b1ea4672dc9d8cf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the validator role
  for:
  - evidence-2
  - what
- id: grant
  selector: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - evidence-2
  - what
- id: revoke
  selector: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - evidence-2
  - what
- id: unpaused
  call: '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  fn: paused()(bool)
  is: false
  says: payouts are not paused at the block
  for:
  - notes
- id: zerc
  call: '0xf8428a5a99cb452ea50b6ea70b052daa3df4934f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4db1da8f683262a7c40f659845dc73c9ea159fdd'
  is: 1488898314104620000000000
  says: the contract holds 1,488,898.31 ZERC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4db1da8f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself: both of the study''s replays of this contract fail with OutOfGas under EIP-8151
    alone, at the sender''s gas limit, with nobody migrating; justification/title: ''nothing breaks unless the validator
    key takes code'' is false; the card should say payouts sent with tight gas limits fail at activation; severity/pattern:
    the change-by-itself breakage is a sender''s gas limit (LOW), so a rated finding is missing or the root issue
    is wrong; INFORMATIONAL notice alone is incomplete (the card was edited after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract: tokens are paid only on an ECDSA signature from a holder of its validator
    role (a real payout re-run with that role cleared reverts naming the signer); if the key''s account takes real
    code, its signatures stop counting. Re-rated LOW to INFORMATIONAL PQ-17, a candidate on bytecode with open questions
    (who holds the default admin role, whose the 1,488,898 ZERC are, whether users rely on uncancellable vouchers).
    The refuter objected that payouts already fail under EIP-8151 at senders'' tight gas limits; that failure is
    this address''s separate card contract-4db1da8f-sender-gas-limits (LOW, PQ-18, kept in an earlier batch), so
    the notice stands. Correction: the justification said nothing breaks unless the key migrates; it now speaks
    only of the signature check.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: a real payout re-run with the validator role cleared reverts naming the signer, the signer has no code, no ERC-1271 path. The gas failure under EIP-8151 is the separate filed card for this address; this card now claims only the signature check. Candidate with open questions; INFORMATIONAL PQ-17 fits."
  claims: "2a5475886ddaf0a8c468b96396fccc52a7b6ec6d0de706e3bfca8ef9240d49b4"
related: []
---

## What happens

This contract pays tokens to a caller who brings a signature from a key holding its validator role. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Holders of the default admin role can grant and revoke the validator role.

## Evidence

- [A payout](https://etherscan.io/tx/0x8aee14b67380c7a71fbb11bfc1aaee9352252342911c5b87cab7c8e4116964a2) passes on a signature from 0x577241cb…, a validator; with that role cleared, the same call reverts.
- [The code](https://etherscan.io/address/0x4db1da8f683262a7c40f659845dc73c9ea159fdd#code) has grantRole and revokeRole, and the default admin role administers the validator role.

## Reviewer notes

### Mechanism

Unverified code (OpenZeppelin AccessControl and Pausable shapes). Payout functions 0x24f3d506 (ERC-20), 0xeabd7bae and 0x91cdfec5 (ERC-721) take a token, an amount or id and a 65-byte signature, recover the signer with ECDSA (the precompile is called with all remaining gas), require hasRole(VALIDATOR_ROLE 0x408a3615..., signer) or revert NotValid(signer) (selector 0x4c01805a), require not paused, transfer the token to msg.sender and bump nonces(msg.sender). Re-running the 2026-11-16 payout at block 26,422,897 succeeds; the same call with the role slot of 0x577241cb... set to zero reverts NotValid(0x577241cb...). getRoleAdmin(VALIDATOR_ROLE) is the default admin role 0x00; grantRole and revokeRole are in the code. A SUPER_VALIDATOR_ROLE (0x49369d4c...) gates pause, unpause, setVersion, skipNonce and the migrate functions that move tokens out. At the block the contract is not paused and holds 1,488,898.31 ZERC (unpriced) and no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the code passes GAS (offsets 0x758, 0xf85, 0x1100, 0x23fe).
- Ruled out: an ERC-1271 path for a validator with code: the decompiled payout functions have none, and the revert names the recovered address.
- Ruled out: a closed path: paused() is false and the validator 0x577241cb... holds the role at the block, with no code.
- Ruled out: a separate rated issue, not folded in here: the replay of 0x8aee14b6... (gas limit 64,899, 64,062 used today) runs out of gas under EIP-8151 alone, a sender gas limit; the replay of 0x3a024923... through 0xdb9b1e94... does too. The reader should file it as its own finding.

### Questions

- Who holds the default admin role (and SUPER_VALIDATOR_ROLE) at block 26,438,999, and is that holder live? Only RoleGranted/RoleRevoked logs show it; the validator 0x577241cb..., the earlier signer 0x4e16b990... and the sender 0x7e7db2dc... hold neither. Without it, the action (grant the validator role to a new key before migrating) cannot be addressed.
- Does a user act irreversibly (off chain) before receiving a validator-signed payout voucher, and can the signer cancel an issued voucher without migrating (skipNonce is gated by SUPER_VALIDATOR_ROLE)? If users rely on held vouchers that the signer cannot cancel, the issue is a signature checked later, not a notice.
- Whose are the 1,488,898 ZERC the contract holds (user deposits or an operator's reward pool)? Without it, whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
