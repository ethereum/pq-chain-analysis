---
id: contract-1f1644d5-rotate-signer-before-migrating
format: 2
title: Staking reward claims stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims fail only if the signer key's account takes real code; the live owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x04c84cf0e5f225607eb5dc4fff233d9cd156d0f6'
value:
  usd: 223
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setServerSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 60019060a0016020604051602081039080840390855afa
  says: the claim calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 6002546001600160a01b03828116911614
  says: the recovered address is compared with the signer stored in slot 2
  for:
  - evidence-1
  - justification
  - what
- id: recover-msg
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 7265636f766572206661696c73
  says: a claim whose recovered signer does not match reverts with "recover fails"
  for:
  - evidence-1
  - what
- id: onlywho
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 6f6e6c792077686f
  says: the claim reverts with "only who" unless the named user is the caller
  for:
  - what
- id: payout
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 610b4a8a8a610c5056
  says: the claim ends by sending the amount in ETH to the user through the sendValue routine
  for:
  - what
- id: setter
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 5b61074e610bf6565b600280546001600160a01b0319166001600160a01b0392909216919091179055
  says: setServerSigner runs the owner check and writes the new signer into slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  fn: setServerSigner(address)
  says: the code dispatches setServerSigner
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  has: 5b6000546001600160a01b03163314610744
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  fn: owner()(address)
  is: '0x04c84cf0e5f225607eb5dc4fff233d9cd156d0f6'
  says: the owner is 0x04c84cf0...d0f6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x04c84cf0e5f225607eb5dc4fff233d9cd156d0f6'
  is: empty
  says: the owner is a plain account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x04c84cf0e5f225607eb5dc4fff233d9cd156d0f6'
  min: 5
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
- id: signer
  storage: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  slot: '0x2'
  is: '0x0000000000000000000000002cfaeec859c0e2796acdd76af1e43a09320ca473'
  says: the stored signer is 0x2cfaeec8...a473
  for:
  - evidence-1
- id: signer-code
  code: '0x2cfaeec859c0e2796acdd76af1e43a09320ca473'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: claim-tx
  tx: '0x82121d76fa1d258b14d276bbad9a7d28368a37c68abdc5a86b0f8043ac4f8e12'
  to: '0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4'
  ok: true
  says: a staker's claim (selector 0xf984cedd) to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1f1644d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-37, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the claim path in the bytecode and agree with the refuter: ETH is paid only on an ECDSA
    match with the signer in slot 2, and only the owner, a live plain account, can replace it with setServerSigner.
    INFORMATIONAL PQ-17 migration notice; candidate because the source is unverified.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims settled by node checks: ecrecover result compared with slot-2 signer (\"recover fails\"), owner-only setServerSigner writes slot 2, owner live (no code, nonce 5), no other card"
  claims: "c45c96fe4f6801be8570cbc13727be4be14ee6788db80108f833f32deb60035f"
related: []
---

## What happens

This staking contract pays ETH rewards to a staker who sends a claim signed by one stored signer key, checked with ECDSA. If that signer's account takes real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4#code) recovers the claim's signer with ECDSA and reverts with "recover fails" unless it is the stored signer.
- The owner, a plain account that has sent transactions, can replace the signer through setServerSigner ([code](https://etherscan.io/address/0x1f1644d58e653dbf85c52ef6d71b38805ac9b2f4#code)).
- Stakers have claimed through this path, for example in [this transaction](https://etherscan.io/tx/0x82121d76fa1d258b14d276bbad9a7d28368a37c68abdc5a86b0f8043ac4f8e12).

## Reviewer notes

### Mechanism

Function 0xf984cedd (user, amount, days[], v, r, s) requires user == msg.sender ("only who") and a non-empty days list, hashes user, amount and days, and calls the ecrecover precompile with all gas (0x9d8). It requires the recovered address to be non-zero and equal to storage slot 2 (0xa0a-0xa1a, else "recover fails"), records the last day, marks each day in a per-user bitmap (reverting on "certain day claimed"), and sends amount in ETH to the user (Address.sendValue at 0xc50). setServerSigner (0x746) is guarded by the Ownable check at 0xbf6 and overwrites slot 2. At block 26,438,999 slot 2 is 0x2cfaeec8...a473, an account with no code and nonce 0 (never sent a transaction, so presumed live); the owner (slot 0, owner()) is 0x04c84cf0...d0f6, an account with no code and nonce 5. The contract holds 0.1234 ETH. The owner can also withdraw ETH or any token but this contract's own with recovery(address,uint256) (0x6ae, 0x728), so the ETH is not locked if claims stop. Staking, unstaking and withdrawing YEN (slot 1, 0x915f...ae88) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has neither the 0x1626ba7e nor the 0x20c13b0b selector, and the only recovery compares with slot 2.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (GAS STATICCALL at 0x9d7), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a signature another party already acted on: the signature is checked and the reward paid in the same call, so no party holds a signature it acted on earlier.
- Ruled out: a closed path: the signer is set to an account without code, the owner is a live plain account, and the contract holds ETH to pay claims.
- Ruled out: a proxy: the tool reads no proxy, and the code has no delegatecall (scan).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
