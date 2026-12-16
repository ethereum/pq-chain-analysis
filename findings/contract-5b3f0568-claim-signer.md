---
id: contract-5b3f0568-claim-signer
format: 2
title: Bonus distributor pays any signed claim on one forgeable ECDSA signer key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim and the code is not upgradeable, so the fix is a redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
value:
  usd: 62592
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy a distributor that verifies claims with a post-quantum scheme, then move the tokens out and retire this one.
evidence_level: bytecode
checks:
- id: claim-sel
  bytecode: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  has: 637796e4ce
  says: the code has the signed claim function 0x7796e4ce
  for: [what]
- id: cmp
  bytecode: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  has: 6007546001600160a01b03908116911614
  says: the recovered address is compared for equality with the address in slot 7
  for: [what, evidence-1, justification]
- id: setter
  bytecode: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  has: "6007805460016001"
  says: updateSigner loads and rewrites slot 7
  for: [what, evidence-1, justification]
- id: owner-gate
  bytecode: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  has: 6000546001600160a01b031633146101e0
  says: the setter checks that the caller is the owner in slot 0
  for: [what, evidence-1, justification]
- id: no1271
  bytecode: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature, so a replacement signer is still an ECDSA key
  for: [justification, action, notes]
- id: signer
  storage: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  slot: "0x7"
  is: "0x0000000000000000000000003329e49914a6b4d745972775cd95281fb274b0f9"
  says: slot 7 holds the claim signer 0x3329e499 at the block
  for: [what, notes]
- id: signer-code
  code: "0x3329e49914a6b4d745972775cd95281fb274b0f9"
  is: empty
  says: the signer is a plain account
  for: [notes]
- id: update-owner
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  is: "0x"
  says: the owner can rotate the signer at the block
  for: [action, evidence-2]
- id: update-other
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  data: "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "Ownable: caller is not the owner"
  says: an account that is not the owner cannot rotate the signer
  for: [evidence-2]
- id: owner
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  fn: owner()(address)
  is: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  says: the owner is 0x66a2d663
  for: [evidence-2, action]
- id: owner-code
  code: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  is: empty
  says: the owner is a plain account
  for: [evidence-2]
- id: owner-live
  nonce: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  min: 1
  says: the owner key has sent transactions
  for: [evidence-2, action]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"]
  is: "99738"
  says: the distributor holds 0.099 USDT at the block
  for: [what, evidence-3]
- id: steth
  call: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  fn: balanceOf(address)(uint256)
  args: ["0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"]
  is: "22936403377189408493"
  says: the distributor holds 22.93 stETH at the block
  for: [what, evidence-3]
- id: wd-owner
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  data: "0x41f4a959000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe8400000000000000000000000066a2d663f73d151e7ef552196de163d8023bc39e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  is: "0x"
  says: withdrawDust (0x41f4a959) from the owner sends 1 wei of stETH to the owner
  for: [what, evidence-3, action]
- id: wd-other
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  data: "0x41f4a959000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe8400000000000000000000000066a2d663f73d151e7ef552196de163d8023bc39e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "Ownable: caller is not the owner"
  says: no one but the owner can call withdrawDust
  for: [what, evidence-3]
- id: wd-exceed
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  data: "0x41f4a959000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe8400000000000000000000000066a2d663f73d151e7ef552196de163d8023bc39e00000000000000000000000000000000000000000000d3c21bcecceda1000000"
  from: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  reverts_with: "BALANCE_EXCEEDED"
  says: withdrawDust moves stETH out of the distributor, since more than it holds fails in stETH's transfer
  for: [what, evidence-3]
- id: wd-all
  call: "0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  data: "0x41f4a959000000000000000000000000ae7ab96520de3a18e5e111b5eaab095312d7fe8400000000000000000000000066a2d663f73d151e7ef552196de163d8023bc39e0000000000000000000000000000000000000000000000013e4e79596a71ceed"
  from: "0x66a2d663f73d151e7ef552196de163d8023bc39e"
  is: "0x"
  says: the owner can withdraw the whole 22.93 stETH at the block, with no claim window or user allocation holding it back
  for: [whose, evidence-3]
- id: fund-1
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 17959928
  to: 17959956
  topics:
  - "0x00000000000000000000000085862601013731ce7decc9ff6b524580a4e15774"
  - "0x0000000000000000000000005b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  count: 2
  says: 0x85862601 sent the distributor stETH in two top-ups
  for: [whose]
- id: fund-2
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 18524160
  to: 18524160
  topics:
  - "0x00000000000000000000000085862601013731ce7decc9ff6b524580a4e15774"
  - "0x0000000000000000000000005b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  has: "17da3a04c7b3e0000"
  count: 1
  says: 0x85862601 topped up the distributor with 27.5 stETH
  for: [whose]
- id: fund-3
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 18611732
  to: 18611732
  topics:
  - "0x00000000000000000000000085862601013731ce7decc9ff6b524580a4e15774"
  - "0x0000000000000000000000005b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  count: 1
  says: 0x85862601 topped up the distributor with stETH again
  for: [whose]
- id: fund-4
  logs: "0xae7ab96520de3a18e5e111b5eaab095312d7fe84"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 19418546
  to: 19418546
  topics:
  - "0x00000000000000000000000085862601013731ce7decc9ff6b524580a4e15774"
  - "0x0000000000000000000000005b3f0568b4499646d6992aa600ae0e8b86b4dbe9"
  count: 1
  says: 0x85862601 topped up the distributor with stETH a last time
  for: [whose]
- id: funder-code
  code: "0x85862601013731ce7decc9ff6b524580a4e15774"
  is: empty
  says: the funder is a plain account, not a deposit or bridge contract
  for: [whose]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ecrecover result with slot 7, no 1271; owner-only updateSigner and withdrawDust shown by calls; whose kept open as a question"
  claims: "bb1c4db6875391fa7bc61dff611720282bbcf770a1474604eb0492cc6f0b2642"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer; whose operator: stETH top-ups from one plain account (logs), no per-user allocation, owner withdrawDust of all succeeds at the block"
  claims: "eaeb78580fbbd39dfc6b459e78aad37b7881a2d86c2a20ea0fdbc5094be2a5bc"
related:
- contract-5b3f0568-rotate-signer-before-migrating
---

## What happens

This distributor pays a token claim to the caller when its one stored signer key signs it, checked with ecrecover against slot 7. It holds 22.93 stETH, and its owner can withdraw it. A quantum computer that recovers that key could sign claims in its name.

## Evidence

- The [bytecode](https://etherscan.io/address/0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9#code) recovers the claim with ecrecover and pays only when the recovered address equals the one signer in slot 7; it never asks ERC-1271.
- updateSigner (0xa7ecd37e) rotates that signer from the owner and reverts for anyone else; the [owner](https://etherscan.io/address/0x66a2d663f73d151e7ef552196de163d8023bc39e) is one plain account.
- The [distributor](https://etherscan.io/address/0x5b3f0568b4499646d6992aa600ae0e8b86b4dbe9) holds 22.93 stETH at the block, which its owner can withdraw with withdrawDust.

## Reviewer notes

### Mechanism

Unverified code (3,225 bytes), not a proxy. claimWithSig (0x7796e4ce) recovers a signature with a STATICCALL to the ecrecover precompile that forwards all gas, then compares the returned address with storage slot 7 (the signer, 0x3329e499 at the block, a plain account). updateSigner (0xa7ecd37e) passes the owner check (slot 0 == caller), rejects the zero address and writes slot 7. There is no ERC-1271 path, so the comparison is a plain address equality: a replacement signer is still an ECDSA key, and only a redeploy changes the scheme. The owner 0x66a2d663 is a plain account.

### Checks

- Block 26,638,000: slot 7 signer 0x3329e499 (no code); owner() 0x66a2d663 (no code, nonce 13). The signer was rotated from the earlier 0xfd2ac595 by the owner's transaction 0xa90e01c0 at block 26,491,620.
- updateSigner from the owner succeeds as a call; from another account it reverts "Ownable: caller is not the owner".
- Claims ran through December 2025 (the last on record, tx 0x275ef46d, paid FXN); the EIP-712 struct was not reconstructed from the unverified code, so no forged claim was built and the card claims none.
- EIP-1967 and related proxy slots are empty; the scaffold found no delegatecall or upgrade selector.
- withdrawDust (0x41f4a959) is owner-only and moves stETH out (1 wei succeeds from the owner, more than the balance reverts BALANCE_EXCEEDED in stETH, any other caller reverts). Team: no check names one, so project stays empty.
- whose operator: every stETH transfer into the distributor came from the plain account 0x85862601 (five top-ups from block 17,959,928 to 19,418,546; a scan of its Transfer logs from deployment found no other sender). The code stores only what each claim key has taken; the amount owed comes from the signature, and the only time limit is the signature's deadline. The owner can withdraw the whole balance at the block, so nothing is held for a named user.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999); stays a candidate while whose is open; the holdings text is cut to the stETH its checks read, and withdrawDust is shown owner-only.
- 2026-12-16: whose set to operator from the stETH top-ups by one plain account and the owner's withdrawal of the whole balance by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
