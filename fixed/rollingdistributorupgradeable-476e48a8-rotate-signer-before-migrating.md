---
id: rollingdistributorupgradeable-476e48a8-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Epoch 1''s claim window (info.start + info.period) ended before the block; the owner reopens it with beginEpoch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x476e48a832c593ee17317c008870a8aa4e649610'
  name: RollingDistributorUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x636a02af989d40bb1a808faad6f846c89b28b4ba#code
  proxy_of: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  copies: 2
  family: 1ab5cde6c27295e4382af8be8660359b
  upgradeable: 'yes'
  admin: '0x8bc40c3bae5b7451dc594904ba0a5aae11a7afde'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  file: src/RollingDistributorUpgradeable.sol
  line: 98
  has: require(digest.recover(sig) == signer, "bad sig");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  file: src/RollingDistributorUpgradeable.sol
  line: 114
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x476e48a832c593ee17317c008870a8aa4e649610'
  fn: signer()(address)
  is: '0x3b408140111241e114aeb7fcbaf2025480e98939'
  says: The signer it keeps in storage is 0x3b408140111241e114aeb7fcbaf2025480e98939 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3b408140111241e114aeb7fcbaf2025480e98939'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  file: 'src/RollingDistributorUpgradeable.sol'
  line: 90
  has: 'require(block.timestamp < info.start + info.period, "epoch over");'
  says: 'claim needs block.timestamp within the current epoch''s window, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: epoch
  call: '0x476e48a832c593ee17317c008870a8aa4e649610'
  fn: 'epoch()(uint256)'
  is: 1
  says: 'The current epoch is 1 at the block'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: info
  call: '0x476e48a832c593ee17317c008870a8aa4e649610'
  fn: 'info()(uint64,uint64,uint64)'
  is:
  - '6200'
  - '1764706871'
  - '7776000'
  says: 'info() returns deviceCount 6,200, start 1,764,706,871, period 7,776,000'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: block-time
  source: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  file: 'src/RollingDistributorUpgradeable.sol'
  line: 90
  has: 'require(block.timestamp < info.start + info.period, "epoch over");'
  says: 'The block''s timestamp, 1,794,969,479, is after start + period, 1,772,482,871'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: epoch-setter
  source: '0x636a02af989d40bb1a808faad6f846c89b28b4ba'
  file: 'src/RollingDistributorUpgradeable.sol'
  line: 63
  has: 'function beginEpoch(uint64 deviceCount, uint64 period, IERC20[] calldata list)'
  says: 'The owner can start a new epoch with a fresh window'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x476e48a832c593ee17317c008870a8aa4e649610'
  fn: 'owner()(address)'
  is: '0x8bc40c3bae5b7451dc594904ba0a5aae11a7afde'
  says: 'The owner can start a new epoch'
  for:
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x8bc40c3bae5b7451dc594904ba0a5aae11a7afde'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x8bc40c3bae5b7451dc594904ba0a5aae11a7afde'
  min: 1
  says: 'The owner''s transaction count at the block'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (l.90) needs block.timestamp < start+period (1,772,482,871 < block 1,794,969,479 fails); owner (EOA) reopens via beginEpoch (l.63); l.98 checks the stored EOA signer"
  claims: "f43383ce936aa80468af44acd17c455c429ef5e2c79f8746473464f9c054d0e4"
related: []
---

## What happens

This contract's only signed function, claim, is dormant: epoch 1's window (info.start + info.period) ended before the block. The owner can start a new epoch with beginEpoch. A signer whose account later takes real code has its signature refused; EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0x636a02af989d40bb1a808faad6f846c89b28b4ba#code) needs block.timestamp within the current epoch's window, which had already ended.
- [beginEpoch](https://etherscan.io/address/0x636a02af989d40bb1a808faad6f846c89b28b4ba#code) starts a new epoch with a fresh window; only the owner can call it.
- The owner is [0x8bc4…AFde](https://etherscan.io/address/0x8bc40c3bae5b7451dc594904ba0a5aae11a7afde), an account without code.

## Reviewer notes

### Mechanism

claim (src/RollingDistributorUpgradeable.sol, line 86) recovers a signer on line 98 and tests it on line 98 against the signer it keeps in storage (signer() returns 0x3b408140111241e114aeb7fcbaf2025480e98939). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/RollingDistributorUpgradeable.sol, line 114) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: epoch() is 1 and info() returned start 1,764,706,871 and period 7,776,000; their sum, 1,772,482,871, is before the block's timestamp (1,794,969,479), so claim's `block.timestamp < info.start + info.period` check (line 90) fails. The owner, an account without code that has sent transactions, can start a new epoch with beginEpoch (line 63); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states epoch 1's window has ended and the owner's beginEpoch that opens a new one and how it reopens; migration notice and rating stand.
