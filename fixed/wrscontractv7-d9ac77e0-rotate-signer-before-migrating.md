---
id: wrscontractv7-d9ac77e0-rotate-signer-before-migrating
format: 2
title: 'WRSContractV7: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused and the whitelist window is over. If the owner reopens it, a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  name: WRSContractV7
  code: verified
  code_url: https://etherscan.io/address/0xd9ac77e030dd515b02aa7d33a6e6461576f92d98#code
  copies: 1
  upgradeable: 'no'
  admin: '0x000460248dc0cff1181072efea1da24cd6afd628'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: contracts/ContractV7.sol
  line: 172
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: isMessageValid recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: contracts/ContractV7.sol
  line: 176
  has: if (_owner == signer) {
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  fn: owner()(address)
  is: '0x000460248dc0cff1181072efea1da24cd6afd628'
  says: Its owner is 0x000460248dc0cff1181072efea1da24cd6afd628 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x000460248dc0cff1181072efea1da24cd6afd628'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-guard
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: 'contracts/ContractV7.sol'
  line: 68
  has: 'function whitelistMint(uint256 _quantity, bytes memory _signature) external payable whenNotPaused nonReentrant {'
  says: 'whitelistMint runs only while the contract is not paused'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pause-require
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: '@openzeppelin/contracts/security/Pausable.sol'
  line: 52
  has: 'require(!paused(), "Pausable: paused");'
  says: 'whenNotPaused reverts while paused'
  for:
  - what
  - notes
- id: paused
  call: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  fn: 'paused()(bool)'
  is: 'true'
  says: 'The contract is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-guard
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: 'contracts/ContractV7.sol'
  line: 71
  has: 'require(block.timestamp <= WHITELIST_END_TIME, "Whitelist sale has ended");'
  says: 'whitelistMint also needs the whitelist window open'
  for:
  - what
  - evidence-1
  - notes
- id: end-time
  call: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  fn: 'WHITELIST_END_TIME()(uint256)'
  is: 1651615200
  says: 'The window ended at 1651615200, before the block'
  for:
  - what
  - notes
- id: unpause
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: 'contracts/ContractV7.sol'
  lines:
  - 116
  - 117
  has: 'function unpause() external onlyOwner { _unpause();'
  says: 'The owner can unpause'
  for:
  - what
  - evidence-2
  - notes
- id: window-setter
  source: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  file: 'contracts/ContractV7.sol'
  lines:
  - 126
  - 128
  has: 'function setWhitelistStartTime(uint _time) external whenNotPaused onlyOwner{ WHITELIST_START_TIME=_time; WHITELIST_END_TIME = WHITELIST_START_TIME + 360 minutes;'
  says: 'The owner can open a new six-hour window'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd9ac77e030dd515b02aa7d33a6e6461576f92d98'
  fn: 'owner()(address)'
  is: '0x000460248dc0cff1181072efea1da24cd6afd628'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - notes
  - evidence-3
- id: owner-code
  code: '0x000460248dc0cff1181072efea1da24cd6afd628'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - notes
  - evidence-3
- id: owner-nonce
  nonce: '0x000460248dc0cff1181072efea1da24cd6afd628'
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
  note: "tools/verify_card.py, another model, from --prepare: paused and window ended; owner EOA can unpause and setWhitelistStartTime; signature is the owner's, replaced via transferOwnership; no 1271"
  claims: "f99a01d071315b51fb30b135dd61b67bafdf71a025e635754f7d1cd14f0d9593"
related: []
---

## What happens

WRSContractV7's whitelist mint is dormant: the contract is paused and its window has ended. The owner can unpause and set a new window; then whitelist mints need a signature from the owner's own key and fail if that account takes real code. EIP-7702 delegations still work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xd9ac77e030dd515b02aa7d33a6e6461576f92d98#code) runs only while not paused and inside the whitelist window, then checks a signature from the owner's key.
- [unpause and setWhitelistStartTime](https://etherscan.io/address/0xd9ac77e030dd515b02aa7d33a6e6461576f92d98#code) lift the pause and open a new six-hour window; only the owner can call them, and transferOwnership changes the key.
- The contract is paused; the owner is [0x0004…d628](https://etherscan.io/address/0x000460248dc0cff1181072efea1da24cd6afd628), an account without code.

## Reviewer notes

### Mechanism

isMessageValid (contracts/ContractV7.sol, line 164) recovers a signer on line 172 and tests it on line 176 against its owner (owner() returns 0x000460248dc0cff1181072efea1da24cd6afd628). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true (whitelistMint, line 68, is whenNotPaused) and WHITELIST_END_TIME (line 71) is past. The owner, an account without code that has sent transactions, can call unpause (line 116) and setWhitelistStartTime (line 126); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause and the ended whitelist window, and the owner's unpause and setWhitelistStartTime that reopen them; migration notice and rating stand.
