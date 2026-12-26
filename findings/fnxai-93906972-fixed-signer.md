---
id: fnxai-93906972-fixed-signer
format: 2
title: Stakers cannot redeem if the fixed redeem signer's account takes real code
status: confirmed
severity: CRITICAL
justification: Stakers send the server's signature; only its own account can vouch, and with ownership renounced no
  one can replace it.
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
unfixed: third-party
action: Keep the redeem signer's account free of real code; ownership is renounced, so nothing can replace that key.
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
- id: stake-in
  source: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  file: FNXAI/FNXAI.sol
  lines:
  - 35
  - 38
  has: super._transfer(msg.sender, address(this), stakeAmount);
  says: stake moves the caller's own tokens into the contract
  for:
  - what
  - justification
- id: redeem-caller
  source: '0x939069722d568b5498ccba4356e800eaefefd2a5'
  file: FNXAI/FNXAI.sol
  lines:
  - 58
  - 69
  has: abi.encodePacked(msg.sender, amount, nonce, timestamp)
  says: the signed message names the caller, and redeem pays the caller, so each staker sends the server's signature in their own transaction
  for:
  - what
  - justification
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
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, setter and owner-zero settle it: redeem pays stakers only on serverSigner's ECDSA signature, and setServerSigner is onlyOwner with owner zero, so the key is fixed"
  claims: "2671d53f76b34898a8ba75ebf28c4c8b241716a65baf751fe99b2580292ff0f2"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "ef64ef569d5a0a0109a0d5eee9519aa0c1cde62b4e6101a935d9e3e71f1db042"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and header facts re-ran ok, no other card covers this issue; ownership is renounced and only setServerSigner writes the key: CRITICAL by R3/R4."
  claims: "ef64ef569d5a0a0109a0d5eee9519aa0c1cde62b4e6101a935d9e3e71f1db042"
related: []
---

## What happens

Users stake FNXAI here and redeem it in their own transactions with a signature from a stored server key. Ownership is renounced, so the key cannot change. If its account takes real code, redeem fails: a warm signer does not help, and only that key's own account can vouch, not the staker's.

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
- 2026-12-18: #3445: kept with unfixed: third-party: stakers send the server's signature, the key cannot be replaced, and only its own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
