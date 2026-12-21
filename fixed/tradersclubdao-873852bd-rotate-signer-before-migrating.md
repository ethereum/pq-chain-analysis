---
id: tradersclubdao-873852bd-rotate-signer-before-migrating
format: 2
title: 'TradersClubDAO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  name: TradersClubDAO
  code: verified
  code_url: https://etherscan.io/address/0x873852bde49ac9f1a85e1d5c000e2993e87bd94d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8082bc7ca6e11c4496994087fd50e8d65c2181c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  file: contracts/TradersClubDAO.sol
  line: 142
  has: return ECDSA.recover(hash, _signature) == owner();
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  fn: owner()(address)
  is: '0xa8082bc7ca6e11c4496994087fd50e8d65c2181c'
  says: Its owner is 0xa8082bc7ca6e11c4496994087fd50e8d65c2181c at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa8082bc7ca6e11c4496994087fd50e8d65c2181c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  file: contracts/TradersClubDAO.sol
  line: 77
  has: if (block.timestamp <= mintWhitelistStartTime || block.timestamp >= mintWhitelistEndTime) {
  says: mintWhitelistActive reverts unless the block time is strictly inside the whitelist window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-guard
  source: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  file: contracts/TradersClubDAO.sol
  lines:
  - 148
  - 152
  has: function whitelistMint( bytes calldata _signature ) external mintWhitelistActive
  says: whitelistMint, the only caller of verify that changes state, runs only inside the window
  for:
  - what
  - evidence-1
  - notes
- id: start-now
  call: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  fn: mintWhitelistStartTime()(uint256)
  is: 0
  says: the window start is 0 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-now
  call: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  fn: mintWhitelistEndTime()(uint256)
  is: 0
  says: the window end is 0 at the block, so no block time is inside the window
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  file: contracts/TradersClubDAO.sol
  lines:
  - 229
  - 238
  has: function setWhitelistMintPhase( uint256 _startTime, uint256 _endTime ) external onlyOwner setTimeCheck(_startTime, _endTime) { mintWhitelistStartTime = _startTime; mintWhitelistEndTime = _endTime;
  says: the owner can set a new whitelist window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: supply-left
  call: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  fn: totalSupply()(uint256)
  is: 102
  says: 102 tokens exist at the block, below the 5,000 cap
  for:
  - notes
- id: supply-cap
  call: '0x873852bde49ac9f1a85e1d5c000e2993e87bd94d'
  fn: maxSupply()(uint256)
  is: 5000
  says: the supply cap is 5,000
  for:
  - notes
- id: owner-live
  nonce: '0xa8082bc7ca6e11c4496994087fd50e8d65c2181c'
  min: 1
  says: the owner's account has sent transactions, so it can open a window
  for:
  - what
  - action
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (TradersClubDAO.sol:142) compares ECDSA.recover with owner(), a code-less live EOA at the block; transferOwnership can replace it and no 1271 path exists"
  claims: "2bcbda88530f36b0b760a54592672069a223b57e64810e029b885c7398924681"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (TradersClubDAO.sol:142) accepts only ECDSA.recover == owner(), a code-less live EOA; whitelistMint is window-gated (0/0 at block), owner can reopen and transferOwnership"
  claims: "f79f52c093d1f00913adb96e3c21ddde3f1c3bb07a83f3b52d6ada55c73a7312"
related: []
---

## What happens

TradersClubDAO checks its owner's ECDSA signature for whitelist mints, but mint is shut at the block: its whitelist window is unset. The owner can open one with setWhitelistMintPhase; then an owner that takes real code breaks mints. EIP-7702 delegations still work. Ownership can be moved first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x873852bde49ac9f1a85e1d5c000e2993e87bd94d#code) runs only strictly inside the whitelist window, then recovers the signature with ECDSA and accepts only the owner.
- [setWhitelistMintPhase and transferOwnership](https://etherscan.io/address/0x873852bde49ac9f1a85e1d5c000e2993e87bd94d#code) set the window and move the signing key; only the owner can call them.
- The window's start and end are both 0 at the block; the owner is [0xa808…181c](https://etherscan.io/address/0xa8082bc7ca6e11c4496994087fd50e8d65c2181c), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/TradersClubDAO.sol, line 124) recovers a signer on line 142 and tests it on line 142 against its owner (owner() returns 0xa8082bc7ca6e11c4496994087fd50e8d65c2181c). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMint carries mintWhitelistActive, which reverts unless mintWhitelistStartTime < block.timestamp < mintWhitelistEndTime (line 77), and both are 0 at the block. The owner, an account without code that has sent transactions, can set a window with setWhitelistMintPhase (line 229); 102 of 5,000 tokens exist, so supply is left; the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the unset whitelist window and the owner's way to open it; migration notice and rating stand.
