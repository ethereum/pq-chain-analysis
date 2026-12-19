---
id: roadstodreams-ccdf1373-rotate-signer-before-migrating
format: 2
title: 'RoadsToDreams: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The mint window ended in January 2023. If the owner sets a new one, a signer with real code breaks mints."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  name: RoadsToDreams
  code: verified
  code_url: https://etherscan.io/address/0xccdf1373040d9ca4b5be1392d1945c1dae4a862c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd44fbb29dcb78b560bf66544921dd22a9f650339'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 233
impact: liveness
action: Replace the signer with setAllowlistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  file: contracts/RoadsToDreams.sol
  line: 107
  has: require(recoverSigner(msg.sender, signature) == _allowListSigner, "M7");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  file: contracts/RoadsToDreams.sol
  line: 91
  has: function setAllowlistSigner
  says: setAllowlistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x911000ace25007f516f0132243bcd5c4d49ff648'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  file: contracts/TimeLock.sol
  line: 32
  has: require(block.timestamp <= _end, "T1");
  says: onlyMintRunning, which gates mint's signature check, needs the timestamp at or before _end
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-end
  call: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  fn: endTimestamp()(uint256)
  is: '1674644400'
  says: _end is 2023-01-25, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  file: contracts/RoadsToDreams.sol
  line: 86
  has: function setMintTimeLockData(uint256 start, uint256 end) public onlyOwner {
  says: The owner can set a new mint window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xccdf1373040d9ca4b5be1392d1945c1dae4a862c'
  fn: owner()(address)
  is: '0xd44fbb29dcb78b560bf66544921dd22a9f650339'
  says: The owner is an account without code that can reopen the mint window and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xd44fbb29dcb78b560bf66544921dd22a9f650339'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xd44fbb29dcb78b560bf66544921dd22a9f650339'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: mint requires recoverSigner==_allowListSigner (RoadsToDreams.sol:107) inside a window that ended 2023-01-25; owner EOA can reset window and signer"
  claims: "29b586f2bf04a126b97a61544ebe05c0089ded61d8f6a6f405b24024b7eace48"
related: []
---

## What happens

RoadsToDreams's signed mint is closed: the mint window ended 2023-01-25. The owner can set a new window; mint then needs the stored allowlist signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xccdf1373040d9ca4b5be1392d1945c1dae4a862c#code) runs only while the mint window is open and recovers the signature with ECDSA against the stored allowlist signer.
- [setAllowlistSigner and setMintTimeLockData](https://etherscan.io/address/0xccdf1373040d9ca4b5be1392d1945c1dae4a862c#code) replace the signer and set a new window; only the owner can call them.
- The window ended 2023-01-25; the owner is [0xd44f…0339](https://etherscan.io/address/0xd44fbb29dcb78b560bf66544921dd22a9f650339), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/RoadsToDreams.sol, line 101) recovers a signer on line 107 and tests it on line 107 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setAllowlistSigner (contracts/RoadsToDreams.sol, line 91) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: endTimestamp() is 1674644400 (2023-01-25), and onlyMintRunning (TimeLock.sol, line 32) requires the timestamp at or before it. The owner, an account without code that has sent transactions, can set a new window with setMintTimeLockData (RoadsToDreams.sol, line 86); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the expired mint window and the owner's way to reopen it; migration notice and rating stand.
