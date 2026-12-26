---
id: nullmask-d64ef141-verifier-in-storage
format: 2
title: 'Nullmask''s shielded pool pays out on proofs a quantum computer could forge'
status: confirmed
severity: MEDIUM
justification: 'A forged withdrawal proof drains the pool; its admin can switch only once a post-quantum verifier is built.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd64ef1417eb047ed0b54736a5a41f01178c391c6"
  name: "Nullmask"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd64ef1417eb047ed0b54736a5a41f01178c391c6#code
  proxy_of: "0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 39614
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the pool's verifiers with post-quantum verification, including compatible proof generation.
evidence_level: source
checks:
- id: 'getter'
  call: '0xd64ef1417eb047ed0b54736a5a41f01178c391c6'
  fn: 'shieldedWithdrawalVerifier()(address)'
  is: '0x8ef11508ee2bdb615af89a10e9f8b020c9c28d2d'
  says: 'the pool keeps its withdrawal verifier''s address in storage'
  for:
  - what
  - evidence-1
- id: 'verify-call'
  source: '0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b'
  file: 'project/contracts/Nullmask.sol'
  line: 1449
  has: 'if (!IVerifier(verifier).verify(proof, inputs)) revert InvalidProof();'
  says: 'the pool accepts a withdrawal when the stored verifier returns true'
  for:
  - what
  - evidence-1
  - justification
- id: 'withdraw-uses'
  source: '0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b'
  file: 'project/contracts/Nullmask.sol'
  line: 1236
  has: '_verifyProof(shieldedWithdrawalVerifier, proof, publicInputs);'
  says: 'shieldedWithdrawal checks its proof with the stored withdrawal verifier'
  for:
  - what
- id: 'setter'
  source: '0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b'
  file: 'project/contracts/Nullmask.sol'
  line: 967
  has: 'function setVerifiers('
  says: 'setVerifiers replaces the stored verifiers'
  for:
  - justification
  - action
- id: 'pairing'
  source: '0x8ef11508ee2bdb615af89a10e9f8b020c9c28d2d'
  file: 'project/contracts/ShieldedWithdrawalVerifier.sol'
  line: 1902
  has: '(bool success, bytes memory result) = address(0x08).staticcall(input);'
  says: 'the withdrawal verifier ends in a BN254 pairing check'
  for:
  - what
  - evidence-2
- id: 'controller'
  call: '0xd64ef1417eb047ed0b54736a5a41f01178c391c6'
  fn: 'upgradeController()(address)'
  is: '0xcd12496c9821075fd807c3488f3e0020715ded27'
  says: 'the admin is the pool''s upgrade controller'
  for:
  - notes
- id: controller-admin
  call: '0xcd12496c9821075fd807c3488f3e0020715ded27'
  fn: 'admin()(address)'
  is: '0xb2b1a7b415dbdf38308ba8206b0aed433ed0706f'
  says: the controller authorizes this Safe as its admin
  for: [justification, action, notes]
- id: controller-rule
  source: '0xcd12496c9821075fd807c3488f3e0020715ded27'
  file: project/contracts/upgrade/AdminUpgradeController.sol
  lines: [33, 35]
  has: 'return caller == admin;'
  says: the stored admin alone satisfies the controller's authorization check
  for: [justification, action, notes]
- id: admin-authorized
  call: '0xcd12496c9821075fd807c3488f3e0020715ded27'
  fn: 'canUpgrade(address,address)(bool)'
  args: ['0xb2b1a7b415dbdf38308ba8206b0aed433ed0706f', '0x0000000000000000000000000000000000000000']
  is: true
  says: the Safe passes the same authorization query used for pool administration
  for: [justification, action, notes]
- id: admin-threshold
  call: '0xb2b1a7b415dbdf38308ba8206b0aed433ed0706f'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: the admin Safe requires two signatures
  for: [justification, notes]
- id: admin-owners
  call: '0xb2b1a7b415dbdf38308ba8206b0aed433ed0706f'
  fn: 'getOwners()(address[])'
  is: ['0x51429d3a233579e7a46e3848e331dd0fd34674e0', '0x7b7e20a81edca925b8110200da13e52debc45cf3', '0x5fac594f0777fd0dc25b8234fbc2f1cf50b1c641']
  says: the admin Safe has three owners
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Nullmask.sol:1223-1252 gates payouts on the stored Honk verifier's BN254 pairing; setVerifiers and the pinned controller checks establish admin replacement."
  claims: "5e25336d7d041795fe77ebd8bbd02a2dacb47297e84e9b0e44a0948f1a0d592f"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setVerifiers (Nullmask.sol:967) is callable by the 2-of-3 admin Safe and replaces the BN254 verifiers: a setting naming a verifier kind, MEDIUM; value.usd $39,614 = 18.76 ETH + 12,673 USDT at feeds."
  claims: "27a55133333813f88cc5799ed254732f41b9bdad5efe14fb883b5ae7e6ac93d8"
related: []
---

## What happens

This shielded pool holds ETH and USDT and pays a withdrawal once the verifier whose address it keeps in storage accepts a Honk proof over BN254. A quantum computer that recovers the setup secret forges a withdrawal of every deposit. The pool's admin can repoint the verifier.

## Evidence

- The [pool](https://etherscan.io/address/0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b#code) pays a withdrawal when the verifier stored in shieldedWithdrawalVerifier accepts the proof.
- The stored [withdrawal verifier](https://etherscan.io/address/0x8ef11508ee2bdb615af89a10e9f8b020c9c28d2d#code) ends in a call to the BN254 pairing precompile.

## Reviewer notes

### Mechanism

shieldedWithdrawal (Nullmask.sol line 1223) builds the public inputs, calls _verifyProof with the stored shieldedWithdrawalVerifier (line 1236), which reverts unless IVerifier(verifier).verify returns true (line 1449), then pays the recipient (_payWithdrawal). The verifier is a generated Honk verifier over BN254 whose final step calls precompile 0x08 (ShieldedWithdrawalVerifier.sol line 1902). setVerifiers (line 967) lets the admin (the upgrade controller's authorised caller) replace all three verifiers, so the fix is a new verifier plus one setting.

### Checks

- eth_getCode at block 26,588,000: 934 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd64ef1417eb047ed0b54736a5a41f01178c391c6: verified, name NullmaskProxy
- Sourcify/Blockscout for 0x8b5e7c7399a1b4c15d2ae9ee3cfff40a2468797b: verified, name Nullmask
- value at block 26,588,000: 18.76 ETH + 1 priced token = $39,614
- Found from XATU traces: the proxy's implementation calls 0x8ef11508, a BN254 verifier of the curve census (#307), in 17,299 transactions from block 25,890,000; the proxy does not hold the verifier address in its code.
- The controller's admin is the 2-of-3 Safe 0xb2b1a7b415dbdf38308ba8206b0aed433ed0706f; canUpgrade(admin, zero) returns true. Nullmask's _isAdmin uses that query (715-716), so one operator controls verifier replacement. No deployed compatible post-quantum verifier is asserted.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.
- 2026-12-09: confirmed the controller's 2-of-3 admin and its authorization at the pinned block; retained LOW for one operator's setting change.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
