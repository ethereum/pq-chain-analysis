---
id: contract-7687da95-rotate-signer-before-migrating
format: 2
title: Signers of this contract must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer moves to real code; that signer then stops counting until the set is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  label: 'deployed by Franklin Templeton BENJI: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Replace a signer with updateSigners (self-call only, so the signer set must approve) before its account
  takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  has: 60015afa15
  says: the code calls address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: upd
  selector: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  fn: updateSigners(address[],uint256[])
  says: a function that installs a new signer set exists
  for:
  - action
  - justification
- id: signers
  call: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  fn: getSignersCount()(uint256)
  is: '11'
  says: the contract stores a set of signers
  for:
  - what
- id: replay-today
  replay: '0xe2d9d7f5eafe92047a8a543a7e1f21fd0050155295b532996e9d1b8e6ffb4cfc'
  run: today
  ok: true
  says: the real call succeeds as it ran
  for:
  - evidence-2
- id: replay-code
  replay: '0xe2d9d7f5eafe92047a8a543a7e1f21fd0050155295b532996e9d1b8e6ffb4cfc'
  run: eip8151_signer_code
  ok: false
  says: with real code at a signer the call reverts
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0xe2d9d7f5eafe92047a8a543a7e1f21fd0050155295b532996e9d1b8e6ffb4cfc'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at a signer the call succeeds
  for:
  - what
- id: update-outsider-reverts
  call: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  fn: updateSigners(address[],uint256[])
  args:
  - - '0x0000000000000000000000000000000000000001'
  - - 1
  from: '0xc295ce60641945938e2e034ca7721eb91947a58e'
  reverts_with: INVALID_CALLER
  says: a signer calling updateSigners directly is refused
  for:
  - action
- id: update-self-ok
  call: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  from: '0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf'
  says: the contract calling itself is accepted
  is: 0x
  data: '0xcd130af6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7687da95, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: updateSigners is self-call only (INVALID_CALLER from any outsider); the card should say
    the signer set approves the replacement, one signer cannot rotate alone (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter''s objection resolved: updateSigners is self-call only (an outsider is refused with INVALID_CALLER),
    so the action now says the signer set must approve the replacement; both reads are checks on the card. Re-checked
    with the node and accepted by a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored signer set (11) recovered with ecrecover, no isValidSignature (1626ba7e absent), updateSigners (cd130af6) self-call guarded; fits PQ-17 as a live signed path."
  claims: "101b72be4884bd529561d6c5b59f2caec5fa50fc8332e571aa029e5fce2fe55d"
related: []
---

## What happens

This contract runs calls approved by a weighted set of signers stored in it, and recovers each signature with ECDSA. A signer whose account moves to real code stops counting; the contract has no ERC-1271 path. An EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0x7687da958f1b8799b8b0df39d2f2d729cf3d85bf#code) recovers signatures with the ecrecover precompile and has no ERC-1271 selector.
- [A real call](https://etherscan.io/tx/0xe2d9d7f5eafe92047a8a543a7e1f21fd0050155295b532996e9d1b8e6ffb4cfc) succeeds today and reverts when a signer's account has real code.

## Reviewer notes

### Mechanism

Unverified code, read from the deployed bytecode. The entry point signedDataExecution(address,address,bytes,bytes) (0x0c32f464) splits the signature bytes into 65-byte parts and recovers each with ecrecover (STATICCALL to address 1, all gas), then runs the call. A function installing a new signer set, updateSigners(address[],uint256[]) (0xcd130af6), is present and begins with a caller == address(this) guard, so a replacement itself goes through the signed path. The signer set and thresholds are stored: getSignersInfo returns 11 signers with weights, getHighThresholdValue and getNormalThresholdValue return thresholds. The replay of a real call (sent by a listed submitter) with a signer's account given real code reverts early; with an EIP-7702 delegation it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers: neither 0x1626ba7e nor 0x20c13b0b is in the code; the only EXTCODESIZE check is on the call target.
- Ruled out: a direct-call alternative for signers: the signers only sign; no function lets a signer act by calling directly was found in the dispatcher.
- Ruled out: a fixed gas amount for ecrecover: the call passes all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
