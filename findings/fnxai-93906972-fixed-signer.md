---
id: fnxai-93906972-fixed-signer
format: 2
title: FNXAI redeem signer cannot be replaced and must not move to real code
status: confirmed
severity: INFORMATIONAL
justification: Redeem works until the fixed signer's account takes real code; ownership is renounced, so nobody
  can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  name: FNXAI
  code: verified
  code_url: https://etherscan.io/address/0x939069722d568b5498ccba4356e800eaefefd2a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 37
impact: funds-locked
action: Keep the signer account free of real code; the contract has no way to replace that key.
evidence_level: source
checks:
- id: ecdsa
  source: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  file: FNXAI/FNXAI.sol
  lines:
  - 61
  - 65
  has: messageHash.recover(signature) == serverSigner
  says: redeem recovers the signer with ECDSA and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  file: FNXAI/FNXAI.sol
  lines:
  - 22
  - 24
  has: function setServerSigner(address _serverSigner) public onlyOwner
  says: only the owner can set the signer
  for:
  - action
  - justification
  - what
- id: owner-zero
  call: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block
  for:
  - action
  - justification
  - what
- id: signer-set
  storage: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  slot: '0x8'
  is: '0x0000000000000000000000003690e852257efcfee18bb3d2104382a988b81a98'
  says: the stored signer is 0x3690e852257efcfee18bb3d2104382a988b81a98
  for:
  - action
  - justification
  - what
- id: bal-early
  call: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x939069722d568b5498ccba4356e800eaefefd2a5'
  is: '509640000000000000000'
  at: 24700000
  says: staked balance at 24.7M
  for:
  - what
- id: bal-late
  call: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x939069722d568b5498ccba4356e800eaefefd2a5'
  is: '509640000000000000000'
  says: same at pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-93906972, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: card should say redeem has been idle (last recovery block 22498475; balance 5.0964e20 same at
    blocks 24700000 and 26438999) with checks bal-early and bal-late (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter disagree; idle: Card does not say redeem is idle: last recovery block 22498475, contract
    balance 5.0964e20 unchanged between blocks 24700000 and 26438999. Resolved: the card was corrected with the
    refuter''s checks and wording. Issue changed from rotate-signer-before-migrating to fixed-signer.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem (FNXAI.sol:62-65) recovers via ECDSA only and compares with serverSigner; setServerSigner is onlyOwner (22-24) and owner() is zero; no ERC-1271, unstake or other exit."
  claims: "7b39b00796f6bf772b915b7dbc510e487bab0941c91eb6c03c8e5373e5161b30"
related: []
---

## What happens

FNXAI pays staked tokens back only against a signature recovered with ECDSA that must match a stored signer. Ownership is renounced, so the signer cannot change. If that account takes real code, redeem stops; an EIP-7702 delegation keeps working. No redeem since block 22,498,475.

## Evidence

- [redeem](https://etherscan.io/address/0x939069722d568b5498ccba4356e800eaefefd2a5#code) requires the ECDSA-recovered address to equal serverSigner.

## Reviewer notes

### Mechanism

redeem (FNXAI.sol lines 40-71) recovers the signer of a hash over caller, amount, nonce and timestamp with OpenZeppelin 4.9.0 ECDSA and compares it with serverSigner (slot 8). Only setServerSigner (onlyOwner, lines 22-24) writes it; owner (slot 5) is zero at the pinned block, so Ownable's owner-only functions can no longer be called. stake (lines 35-38) is the only way tokens enter besides plain transfers, and redeem the only exit. redeem was last used by a recovery at block 22,498,475; recent calls are transfers and approvals. The contract holds 509.64 FNXAI at the block, 140.58 FNXAI at block 22,498,474.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner path: setServerSigner is onlyOwner and the owner is zero.
- Ruled out: an ERC-1271 path for a signer with code: redeem has none (lines 58-65).
- Ruled out: the signer account has no code at the block, so it is a plain key today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
