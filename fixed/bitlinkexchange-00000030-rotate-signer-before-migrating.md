---
id: bitlinkexchange-00000030-rotate-signer-before-migrating
format: 2
title: 'BitlinkExchange: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No USDC address is set. If the owner sets it, a signer with real code breaks signed swaps.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000030c71c41441da2ca78f502928b3226b965'
  name: BitlinkExchange
  code: verified
  code_url: https://etherscan.io/address/0x00000030c71c41441da2ca78f502928b3226b965#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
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
  source: '0x00000030c71c41441da2ca78f502928b3226b965'
  file: project/contracts/Exchange.sol
  line: 121
  has: hash.toEthSignedMessageHash().recover(v, r, s) == owner(),
  says: swapAndSell recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x00000030c71c41441da2ca78f502928b3226b965'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x00000030c71c41441da2ca78f502928b3226b965'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x00000030c71c41441da2ca78f502928b3226b965'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x00000030c71c41441da2ca78f502928b3226b965'
  fn: owner()(address)
  is: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  says: Its owner is 0x0000337fc3dbc479b02907f97c1638de5c9cd537 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x00000030c71c41441da2ca78f502928b3226b965'
  file: 'project/contracts/Exchange.sol'
  line: 102
  has: 'require(usdc != address(0), "USDC not set");'
  says: swapAndSell, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x00000030c71c41441da2ca78f502928b3226b965'
  fn: 'usdc()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: At the block usdc() is the zero address, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x00000030c71c41441da2ca78f502928b3226b965'
  file: 'project/contracts/Exchange.sol'
  lines:
  - 67
  - 68
  has: 'function setUSDC(address _usdc) external onlyOwner {'
  says: The owner can set it with setUSDC
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x00000030c71c41441da2ca78f502928b3226b965'
  fn: 'owner()(address)'
  is: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Exchange.sol:121 accepts swapAndSell only if the ECDSA signature recovers to owner() (0x\u2026d537, an account with no code), there is no 1271 path, and Ownable2Step transferOwnership can replace the owner."
  claims: "6205ecebed4e4d798f48ef23af7e8057dcc6c9c5d32859eae53e9eb8ed5b2088"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(usdc != address(0), \"USDC not set\");') that fails at the block ( fn: 'usdc()(address)'  is: '0x0000000000000000000000000000000000000000' ); the owner, an account without code, can reopen it ('function setUSDC(address _usdc) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "cb3a67389217996eeb31afd8cbf9c1f0d920f6c69dfd1fb653539a1f7afdd1ff"
related: []
---

## What happens

BitlinkExchange checks the signer's ECDSA signature for signed swaps, but no USDC address is set. The owner can set it; then a signer that takes real code breaks signed swaps. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [swapAndSell](https://etherscan.io/address/0x00000030c71c41441da2ca78f502928b3226b965#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setUSDC](https://etherscan.io/address/0x00000030c71c41441da2ca78f502928b3226b965#code) change the signer and set the USDC address, which is unset; only the owner can call them.
- The signer at the block is [0x0000…d537](https://etherscan.io/address/0x0000337fc3dbc479b02907f97c1638de5c9cd537), an account without code.

## Reviewer notes

### Mechanism

swapAndSell (project/contracts/Exchange.sol, line 92) recovers a signer on line 121 and tests it on line 121 against its owner (owner() returns 0x0000337fc3dbc479b02907f97c1638de5c9cd537). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: usdc() is the zero address, so swapAndSell, the signed entry, reverts at line 102. The owner, an account without code that has sent transactions, can set it with setUSDC (line 67); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
