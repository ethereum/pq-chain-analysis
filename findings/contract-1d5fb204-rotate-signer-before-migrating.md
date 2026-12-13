---
id: contract-1d5fb204-rotate-signer-before-migrating
format: 2
title: Node attestations stop if an operator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator key takes real code; each operator can rotate to a key without code first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  name: "CredentialManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfe2019395024437a274c710b6a7a9b8fd0a3922a#code
  proxy_of: "0xfe2019395024437a274c710b6a7a9b8fd0a3922a"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate each operator to a key that stays without code, with scheduleRotateOperator then executeRotateOperator, before it migrates.
evidence_level: bytecode
checks:
- id: submit-sel
  selector: "0xfe2019395024437a274c710b6a7a9b8fd0a3922a"
  fn: submitNodeAttestationOnChain(bytes,bytes,uint32,uint256,bytes)
  says: the implementation has submitNodeAttestationOnChain
  for: [what, evidence-1]
- id: rotate-sel
  selector: "0xfe2019395024437a274c710b6a7a9b8fd0a3922a"
  fn: executeRotateOperator(bytes32,address,address,bytes,address[],bytes[])
  says: the implementation has executeRotateOperator
  for: [justification, action, evidence-2]
- id: schedule-sel
  selector: "0xfe2019395024437a274c710b6a7a9b8fd0a3922a"
  fn: scheduleRotateOperator(address,bytes,bytes)
  says: the implementation has scheduleRotateOperator
  for: [justification, action, evidence-2]
- id: facet
  call: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  fn: attestationFacet()(address)
  is: "0x7f7A5430B82ACc328253C32b8e7eB3445B143F3F"
  says: the attestation facet is 0x7f7a5430
  for: [what, evidence-1]
- id: facet-ecrecover
  bytecode: "0x7f7a5430b82acc328253c32b8e7eb3445b143f3f"
  has: "6020600160805f825afa"
  says: the facet calls the ecrecover precompile
  for: [what, evidence-1]
- id: facet-no-1271
  bytecode: "0x7f7a5430b82acc328253c32b8e7eb3445b143f3f"
  has: "1626ba7e"
  absent: true
  says: the facet never asks an account for an ERC-1271 signature
  for: [what, evidence-1]
- id: op1
  call: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  fn: isOperator(address)(bool)
  args: ["0x4c10d2c523aeaa69a8ff618dbd552891ca6f3dbc"]
  is: "true"
  says: 0x4c10d2c5 is an operator
  for: [what, evidence-3]
- id: op1-code
  code: "0x4c10d2c523aeaa69a8ff618dbd552891ca6f3dbc"
  is: empty
  says: operator 1 has no code
  for: [what, evidence-3]
- id: op2
  call: "0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77"
  fn: isOperator(address)(bool)
  args: ["0x6615368eea41971985e52677fd1126a4a5512157"]
  is: "true"
  says: 0x6615368e is an operator
  for: [what, evidence-3]
- id: op2-code
  code: "0x6615368eea41971985e52677fd1126a4a5512157"
  is: empty
  says: operator 2 has no code
  for: [what, evidence-3]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the facet calls ecrecover with no ERC-1271 path; both operators have no code; schedule and execute rotation selectors are in the implementation"
  claims: "66dffc97ecac73e2f4d1f9f4d425936b64afda2f69d92f5035a645bb5f209d0d"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the attestation facet's ecrecover-only recovery, the two code-less operators and the schedule/execute rotation selectors are checked at the block"
  claims: "e25ccc911ebb3a8b858b65a40d92cbbddfbef62adbc63984b04b4bb3cbb5d16d"
related:
- credentialmanager-8d4a4a0a-rotate-signer-before-migrating
---

## What happens

This credential manager takes a node's attestation only if the packet is signed by a registered operator, recovered with ecrecover; two operators are registered. If an operator's account takes real code, its attestations are refused until it is rotated to another key.

## Evidence

- [submitNodeAttestationOnChain](https://etherscan.io/address/0xfe2019395024437a274c710b6a7a9b8fd0a3922a#code) recovers the operator's signature with ECDSA in its attestation facet and compares it with the operator.
- [The implementation](https://etherscan.io/address/0xfe2019395024437a274c710b6a7a9b8fd0a3922a#code) has scheduleRotateOperator and executeRotateOperator, which replace an operator.
- [Both operators](https://etherscan.io/address/0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77#readProxyContract) are accounts without code.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of 0xfe201939; its runtime matches the verified CredentialManager 0x4d098c7f except for 20-byte immutables and the domain separator (both runtimes are 22,801 bytes; ten 20-byte runs and one 32-byte run differ). submitNodeAttestationOnChain (line 660) delegatecalls the attestation facet's acceptAttestation (AttestationFacet lines 39-63), which recovers the packet signature with ECDSA.recover (CredentialManagerStorage line 216) and requires it to equal the claimed operator, then isOperator. Under EIP-8151 an operator with real code is not recovered and its attestations revert. An operator schedules its own rotation (scheduleRotateOperator, line 568, signed by the new key) and the council executes it (executeRotateOperator, lines 619-645); with no council signatures it executes once the rotation's upper delay has passed, and council approval (Solady's code-first checker) shortens it to the lower delay (GovernanceCore lines 559-564).

### Checks

- Header facts at block 26,590,000; row 409 of the post-snapshot proxy rows (#524), alone in its family.
- OperatorAdded logs at creation name the two operators, and no OperatorRemoved or OperatorRotated follows to the block. Each has no code and a nonce above 200.
- The facet 0x7f7a5430 has no ERC-1271 selector; its ecrecover is the staticcall to precompile 1.
- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xfe2019395024437a274c710b6a7a9b8fd0a3922a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x1d5fb20464cb4265f78058bf9559e8d2e7cb0f77: not verified
- Sourcify/Blockscout for 0xfe2019395024437a274c710b6a7a9b8fd0a3922a: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode, matched against the verified CredentialManager 0x4d098c7f, and its facet (task #561).
- 2026-12-10: second reading (#1449): the rotation needs no council vote, only its delay; justification, action and evidence corrected.
