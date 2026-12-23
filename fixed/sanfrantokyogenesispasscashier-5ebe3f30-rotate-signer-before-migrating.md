---
id: sanfrantokyogenesispasscashier-5ebe3f30-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist phases have ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  name: SanFranTokyoGenesisPassCashier
  code: verified
  code_url: https://etherscan.io/address/0x5ebe3f3038af46408de2932e867f6e20ca5a93e0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc8722902029c44e3553d303dc5f8efab6650a452'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAllowlistSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: '@klktn/allowlist.eth/contracts/EIP712Allowlisting.sol'
  line: 129
  has: address recoveredAddress = digest.recover(signature);
  says: isSignatureValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: '@klktn/allowlist.eth/contracts/EIP712Allowlisting.sol'
  line: 130
  has: if (recoveredAddress != allowlistSigningKey) return false;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: '@klktn/allowlist.eth/contracts/EIP712Allowlisting.sol'
  line: 91
  has: function setAllowlistSigningAddress
  says: setAllowlistSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: 'SalesTimestamps.sol'
  line: 50
  has: 'if (block.timestamp > phaseOneAllowlistMintEndTimeInSeconds)'
  says: 'mintPhaseOneAllowlist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  fn: 'phaseOneAllowlistMintEndTimeInSeconds()(uint256)'
  is: 1692673200
  says: 'phaseOneAllowlistMintEndTimeInSeconds at the block: mintPhaseOneAllowlist is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: 'SalesTimestamps.sol'
  lines: [20, 25]
  has: 'function setPhaseOneAllowlistMintTime('
  says: 'the owner can set new times with setPhaseOneAllowlistMintTime'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  fn: 'owner()(address)'
  is: '0xc8722902029c44e3553d303dc5f8efab6650a452'
  says: 'the owner is a Safe with a threshold of 2'
  for: [what, evidence-3, notes]
- id: shut-owner-threshold
  call: '0xc8722902029c44e3553d303dc5f8efab6650a452'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the owner is a Safe with a threshold of 2'
  for: [what, notes]
- id: shut-also-1
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: 'SalesTimestamps.sol'
  line: 61
  has: 'if (block.timestamp > phaseTwoAllowlistMintEndTimeInSeconds)'
  says: 'mintPhaseTwoAllowlist, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  fn: 'phaseTwoAllowlistMintEndTimeInSeconds()(uint256)'
  is: 1692680400
  says: 'the switch mintPhaseTwoAllowlist needs is off at the block'
  for: [what, notes]
- id: shut-also-1-setter
  source: '0x5ebe3f3038af46408de2932e867f6e20ca5a93e0'
  file: 'SalesTimestamps.sol'
  lines: [28, 33]
  has: 'function setPhaseTwoAllowlistMintTime( uint256 _startTimeInSeconds, uint256 _endTimeInSeconds ) external onlyOwner { phaseTwoAllowlistMintStartTimeInSeconds = _startTimeInSeconds; phaseTwoAllowlistMintEndTimeInSeconds = _endTimeInSeconds;'
  says: 'the owner can reopen mintPhaseTwoAllowlist'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isSignatureValid recovers with ECDSA (line 129) and compares to stored allowlistSigningKey (line 130, set in slot 1); owner setter setAllowlistSigningAddress (line 91) replaces it; no 1271 path."
  claims: "909408e97e50168e648d4326039feccaadaa99e4ba7c5aa703ad6b8e19b88bfd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPhaseOneAllowlist is shut at the block (SalesTimestamps.sol:50); the owner can reopen it with setPhaseOneAllowlistMintTime (line 20)."
  claims: "4e598a2aacbfddd2bd38e4bf1d947405215ec6c7f8c38d36c8a8b89bd7971189"
related: []
---

## What happens

SanFranTokyoGenesisPassCashier's mintPhaseOneAllowlist checks the stored signer's ECDSA signature and is shut at the block: both allowlist phases ended in August 2023. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [isSignatureValid](https://etherscan.io/address/0x5ebe3f3038af46408de2932e867f6e20ca5a93e0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAllowlistSigningAddress](https://etherscan.io/address/0x5ebe3f3038af46408de2932e867f6e20ca5a93e0#code) changes the signer; only the owner can call it.
- At the block both allowlist phases ended in August 2023; the owner can set new times with [setPhaseOneAllowlistMintTime](https://etherscan.io/address/0x5ebe3f3038af46408de2932e867f6e20ca5a93e0#code).

## Reviewer notes

### Mechanism

isSignatureValid (@klktn/allowlist.eth/contracts/EIP712Allowlisting.sol, line 97) recovers a signer on line 129 and tests it on line 130 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigningAddress (@klktn/allowlist.eth/contracts/EIP712Allowlisting.sol, line 91) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: both allowlist phases ended in August 2023, so mintPhaseOneAllowlist reverts at line 50 and mintPhaseTwoAllowlist at line 61. The owner, a Safe with a threshold of 2, can set new times with setPhaseOneAllowlistMintTime (line 20) or setPhaseTwoAllowlistMintTime; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
