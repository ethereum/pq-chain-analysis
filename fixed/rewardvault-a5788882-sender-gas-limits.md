---
id: rewardvault-a5788882-sender-gas-limits
format: 2
title: Quest reward claims sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate fixes
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  name: RewardVault
  code: verified
  code_url: https://etherscan.io/address/0xa5788882538dd3b086f4f97b8695f16a676ae114#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9badd0342475aa95a1c7f1bca12f1071e62e8553'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Re-estimate the gas limit of claim transactions after EIP-8151 activates.
evidence_level: executed
checks:
- id: recover
  source: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  file: src/RewardVault.sol
  line: 128
  has: address recovered = digest.recover(signature);
  says: claim recovers the signer of the claim digest with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  file: src/RewardVault.sol
  line: 129
  has: require(recovered == claimSigner, "signer");
  says: a recovered address other than the claim signer reverts
  for:
  - evidence-1
  - what
- id: pay
  source: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  file: src/RewardVault.sol
  line: 135
  has: agent.safeTransfer(msg.sender, amount);
  says: a valid claim pays the AGENT amount to the caller
  for:
  - what
- id: rescue
  source: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  file: src/RewardVault.sol
  lines:
  - 139
  - 141
  has: function rescue(address to, uint256 amount) external onlyOwner {
  says: the owner can move any amount of AGENT out of the vault
  for:
  - whose
- id: ec-gas
  bytecode: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 given GAS, not a fixed amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  fn: claimSigner()(address)
  is: '0x9badd0342475aa95a1c7f1bca12f1071e62e8553'
  says: the claim signer at the block is the address recovered in the replayed claims
  for:
  - what
- id: owner
  call: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  fn: owner()(address)
  is: '0x9badd0342475aa95a1c7f1bca12f1071e62e8553'
  says: the owner at the block is the same account as the claim signer
  for:
  - whose
- id: owner-code
  code: '0x9badd0342475aa95a1c7f1bca12f1071e62e8553'
  is: empty
  says: the owner and claim signer has no code
  for:
  - notes
- id: held
  call: '0x2a97afcab96ff11a3c3ee2ac5cf3b4b922865c04'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  is: '49993300000000000000000000'
  says: the vault holds 49,993,300 AGENT at the block
  for:
  - notes
- id: tx-ok
  tx: '0x44929c721e4d8d941d63eab91ffd7b41409c1c6c4276d4d10dcb241d14db8601'
  to: '0xa5788882538dd3b086f4f97b8695f16a676ae114'
  ok: true
  says: the quest claim was sent straight here and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x44929c721e4d8d941d63eab91ffd7b41409c1c6c4276d4d10dcb241d14db8601'
  run: today
  ok: true
  says: the claim replays as sent under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x44929c721e4d8d941d63eab91ffd7b41409c1c6c4276d4d10dcb241d14db8601'
  run: eip8151
  ok: false
  says: the same claim fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x44929c721e4d8d941d63eab91ffd7b41409c1c6c4276d4d10dcb241d14db8601'
  run: eip8151_signer_delegated
  ok: false
  says: it fails the same way with the signer delegated, so the gas limit decides it
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76g-a5788882, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: LOW kept: PQ-18, the sender''s tight gas limit; recovery gets all gas. No more-gas replay yet, so
    the card stays a candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ECDSA given all but 1/64 of gas (ec-gas); real claim fails under EIP-8151 on its sender limit (dossier replays); not a duplicate of the signer card"
  claims: "376b1348b9a221f76c08ee4a0ba8ee5d4b8d4a1c33c67b43035ab1f870f82fdf"
related: []
---

## What happens

RewardVault pays AGENT quest rewards to a caller who shows a claim signed by the claim signer, recovered with no fixed gas amount. A real claim sent here succeeds, and runs out of gas under EIP-8151 on its sender's gas limit.

## Evidence

- [claim](https://etherscan.io/address/0xa5788882538dd3b086f4f97b8695f16a676ae114#code) recovers the claim signer with ECDSA, which gives the precompile all but 1/64 of the remaining gas.
- [A real quest claim](https://etherscan.io/tx/0x44929c721e4d8d941d63eab91ffd7b41409c1c6c4276d4d10dcb241d14db8601) sent here succeeds as sent and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

claim (RewardVault.sol lines 104-137) builds a digest of chain id, this address, msg.sender, kind, claimId, amount and deadline, recovers it with OpenZeppelin ECDSA (line 128) and requires the result to equal claimSigner (line 129), then pays amount AGENT to msg.sender (line 135). The runtime code calls the ecrecover builtin with STATICCALL given GAS, so no gas amount is fixed in the code. At block 26,438,999 claimSigner and owner are both 0x9badd0342475aa95a1c7f1bca12f1071e62e8553 (no code), the address recovered in the replayed claims; the vault holds 49,993,300 AGENT, questPaid is 6,700 AGENT of a 20,000,000 cap, and the owner can withdraw any amount with rescue (line 139). Transaction 0x44929c72 (block 26,410,419) from 0x271029595427453d32b80eb9a090b6d2d76caf70 (no code) had a gas limit of 84,336 and used 78,710; its eip8151 run fails with OutOfGasError having used all 84,336, and the eip8151_signer_delegated run fails identically, so the gas limit decides it. A second claim, 0x505f6d7f (limit 100,847, used 95,822), fails the same way under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only STATICCALL in the runtime code is given GAS.
- Ruled out: a failure from code at the signer: the eip8151_signer_delegated run fails with the same OutOfGasError and the same gas used as the eip8151 run.
- Ruled out: a bundled signed step: the claim is sent straight to this contract by the claimer, and claim recovers only the claim signer.
- Ruled out: a closed path: claims were made up to block 26,431,935, nothing pauses claim, and questPaid is far below questCapGlobal at the block.
- Ruled out: the claim signer's own migration notice (the eip8151_signer_code run reverts): a separate issue, not folded here; setClaimSigner (line 60) lets the owner replace the signer.

### Questions

- Replay 0x44929c721e4d8d941d63eab91ffd7b41409c1c6c4276d4d10dcb241d14db8601 with run eip8151_more_gas: the dossier has none, so that more gas fixes it rests on the code forwarding all but 1/64 of the gas, and how much more this claim uses is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
