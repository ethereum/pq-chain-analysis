---
id: credentialmanager-8d4a4a0a-rotate-signer-before-migrating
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
  address: "0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95"
  name: "CredentialManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95#code
  proxy_of: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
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
evidence_level: source
checks:
- id: submit
  source: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
  file: src/CredentialManager.sol
  lines: [660, 669]
  has: "attestationFacet,"
  says: submitNodeAttestationOnChain runs the attestation check in the attestation facet
  for: [what, evidence-1]
- id: recover
  source: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
  file: src/AttestationFacet.sol
  lines: [51, 52]
  has: "!= operator"
  says: the attestation packet's signature must recover to the operator
  for: [what, evidence-1]
- id: ecdsa
  source: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
  file: src/CredentialManagerStorage.sol
  line: 216
  has: "return ECDSA.recover(digest, uint8(signature[64]), bytes32(signature[0:32]), signatureS);"
  says: the operator signature is recovered with ECDSA
  for: [what, evidence-1]
- id: rotate
  source: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
  file: src/CredentialManager.sol
  lines: [637, 639]
  has: "isOperator[newOperator] = true;"
  says: executeRotateOperator replaces an operator
  for: [justification, action, evidence-2]
- id: schedule
  source: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
  file: src/CredentialManager.sol
  lines: [568, 581]
  has: "_requireOperatorRotation(msg.sender, newOperator, newPublicKey);"
  says: an operator schedules its own rotation by a direct call; only the new key signs
  for: [justification, action, evidence-2]
- id: delay
  source: "0x4d098c7f1e037f102815acc6d5c01b3b3db5faae"
  file: src/governance/GovernanceCore.sol
  lines: [559, 564]
  has: "if (block.timestamp < op.upperEtaSeconds) revert NotReady(op.upperEtaSeconds);"
  says: a scheduled operation executes without council signatures once its upper delay has passed
  for: [action, evidence-2]
- id: facet
  call: "0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95"
  fn: attestationFacet()(address)
  is: "0xCA69126D76a5ABBc5519195F0DD4Dce4D4E47e03"
  says: the attestation facet is 0xca69126d
  for: [what, evidence-1]
- id: facet-ecrecover
  bytecode: "0xca69126d76a5abbc5519195f0dd4dce4d4e47e03"
  has: "6020600160805f825afa"
  says: the facet calls the ecrecover precompile
  for: [what, evidence-1]
- id: facet-no-1271
  bytecode: "0xca69126d76a5abbc5519195f0dd4dce4d4e47e03"
  has: "1626ba7e"
  absent: true
  says: the facet never asks an account for an ERC-1271 signature
  for: [what, evidence-1]
- id: op1
  call: "0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95"
  fn: isOperator(address)(bool)
  args: ["0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6"]
  is: "true"
  says: 0x1473d24f is an operator
  for: [what, evidence-3]
- id: op1-code
  code: "0x1473d24f3d08f27fb6ccf5e1d70990979da75ca6"
  is: empty
  says: operator 1 has no code
  for: [what, evidence-3]
- id: op2
  call: "0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95"
  fn: isOperator(address)(bool)
  args: ["0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d"]
  is: "true"
  says: 0xde93668e is an operator
  for: [what, evidence-3]
- id: op2-code
  code: "0xde93668ef8b8d0cb1941f0a7d5f3c1b3b31f454d"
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
  note: "tools/verify_card.py, another model, from --prepare: acceptAttestation requires ECDSA.recover == operator (AttestationFacet.sol:51-52); rotation runs after its delay without council (GovernanceCore.sol:559-564)"
  claims: "b9a0ead44188920f1cfccff72aa0081222f98d72f0a45c43554ad7a738cd9343"
related:
- contract-1d5fb204-rotate-signer-before-migrating
---

## What happens

This credential manager takes a node's attestation only if the packet is signed by a registered operator, recovered with ecrecover; two operators are registered. If an operator's account takes real code, its attestations are refused until it is rotated to another key.

## Evidence

- [submitNodeAttestationOnChain](https://etherscan.io/address/0x4d098c7f1e037f102815acc6d5c01b3b3db5faae#code) recovers the operator's signature with ECDSA in its attestation facet and compares it with the operator.
- [scheduleRotateOperator and executeRotateOperator](https://etherscan.io/address/0x4d098c7f1e037f102815acc6d5c01b3b3db5faae#code) replace an operator after a delay, without its old key's signature.
- [Both operators](https://etherscan.io/address/0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95#readProxyContract) are accounts without code.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of CredentialManager 0x4d098c7f. submitNodeAttestationOnChain (line 660) delegatecalls the attestation facet's acceptAttestation (AttestationFacet lines 39-63), which recovers the packet signature with ECDSA.recover (CredentialManagerStorage line 216) and requires it to equal the claimed operator, then isOperator. Under EIP-8151 an operator with real code is not recovered and its attestations revert. An operator schedules its own rotation (scheduleRotateOperator, line 568, signed by the new key) and the council executes it (executeRotateOperator, lines 619-645); with no council signatures it executes once the rotation's upper delay has passed, and council approval (Solady's code-first checker) shortens it to the lower delay (GovernanceCore lines 559-564).

### Checks

- Header facts at block 26,590,000; row 410 of the post-snapshot proxy rows (#524), alone in its family.
- OperatorAdded logs at creation name the two operators, and no OperatorRemoved or OperatorRotated follows to the block. Each has no code and a nonce above 200.
- The facet 0xca69126d has no ERC-1271 selector; its ecrecover is the staticcall to precompile 1.
- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x4d098c7f1e037f102815acc6d5c01b3b3db5faae
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x4d098c7f1e037f102815acc6d5c01b3b3db5faae can upgrade: _authorizeUpgrade in TPlusUUPSUpgradeable does not always revert
- Sourcify/Blockscout for 0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95: not verified
- Sourcify/Blockscout for 0x4d098c7f1e037f102815acc6d5c01b3b3db5faae: verified, name CredentialManager
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation and its facet (task #561).
- 2026-12-10: second reading (#1449): the rotation needs no council vote, only its delay; justification, action and evidence corrected.
