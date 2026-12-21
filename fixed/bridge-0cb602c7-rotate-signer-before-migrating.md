---
id: bridge-0cb602c7-rotate-signer-before-migrating
format: 2
title: 'Bridge: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The bridge holds none of the token it pays out. If anyone deposits some, a signer with real code breaks claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x22093a04716634268c96823c4fb52e23c88b84c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 452
  has: address src = verifySignature(messageHash, signature);
  says: claimToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 453
  has: 'require(signer == src, "BridgeETHtoBSC: unauthorized");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 515
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-payout
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  line: 462
  has: IERC20(token).transfer(msg.sender, _amount);
  says: A claim admitted by signature ends by paying the claimed amount from the bridge's own token balance
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay-token
  call: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  fn: token()(address)
  is: '0xcaa9ed6d7502595b555113d4517668ae24038c8a'
  says: The bridge pays out token 0xcaa9ed6d7502595b555113d4517668ae24038c8a
  for:
  - evidence-3
  - notes
- id: no-inventory
  call: '0xcaa9ed6d7502595b555113d4517668ae24038c8a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  is: 0
  says: The bridge holds none of the token at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: transfer-reverts
  call: '0xcaa9ed6d7502595b555113d4517668ae24038c8a'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: A transfer of even one unit from the bridge reverts, so every positive claim reverts after the signature passes
  for:
  - what
  - justification
  - notes
- id: token-supply
  call: '0xcaa9ed6d7502595b555113d4517668ae24038c8a'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000000
  says: 10^30 units of the token exist, held outside the bridge
  for:
  - evidence-3
  - notes
- id: unpaused
  call: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  fn: pause()(bool)
  is: false
  says: The pause flag is off, so the isLocked gate passes and is not the blocker
  for:
  - notes
- id: deposit-open
  source: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  file: Bridge.sol
  lines: [435, 436]
  has: IERC20(token).transferFrom(msg.sender,address(this),amount);
  says: deposit has no owner gate and takes the token from any caller into the bridge
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e'
  fn: owner()(address)
  is: '0x22093a04716634268c96823c4fb52e23c88b84c2'
  says: The owner who can call setSigner is 0x22093a04716634268c96823c4fb52e23c88b84c2
  for:
  - evidence-2
  - notes
- id: owner-eoa
  code: '0x22093a04716634268c96823c4fb52e23c88b84c2'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x22093a04716634268c96823c4fb52e23c88b84c2'
  is: 4
  says: The owner has sent 4 transactions, so it is a key that has acted
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimToken checks an ECDSA-recovered address against the stored signer (Bridge.sol:452-453) with no 1271 path; the live EOA owner can replace it via setSigner (Bridge.sol:515)."
  claims: "1d780c7504d72451b3e66cc7f3ef64eebe677c32b09cb85e4668ff5f0316891b"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimToken recovers against stored signer (line 453); bridge holds 0 of its token so the transfer reverts; open deposit refills it; setSigner rotates"
  claims: "485152c28522848b88995a567107140ec9efdfa68e21e8464a7ea634c79e89ec"
related: []
---

## What happens

Bridge's signed claimToken is shut: the bridge holds none of the token it pays out, so the payout reverts after the signature passes. Anyone holding the token can refill it with deposit; then a signer with real code breaks claims. EIP-7702 delegations still work. setSigner replaces the signer.

## Evidence

- [claimToken](https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code) recovers the signature with ECDSA against the stored signer and ends by paying the claimed amount from the bridge's balance.
- [deposit](https://etherscan.io/address/0x0cb602c7cf75cf60a2d48ffbbc9d837906f2194e#code) lets anyone refill the bridge and reopen claims; setSigner replaces the signer, and only the owner (an account without code) can call it.
- The bridge holds none of the 10^30 units of its payout [token](https://etherscan.io/address/0xcaa9ed6d7502595b555113d4517668ae24038c8a) at the block.

## Reviewer notes

### Mechanism

claimToken (Bridge.sol, line 442) recovers a signer on line 452 and tests it on line 453 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Bridge.sol, line 515) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimToken (Bridge.sol, line 442) ends in IERC20(token).transfer of the claimed amount (lines 459 and 462), and the bridge holds 0 of token 0xcaa9…8c8a at the block; a transfer of 1 unit from the bridge reverts with "transfer amount exceeds balance". The pause flag is off. The path is not closed for good: deposit (line 435) has no owner gate and pulls the token from any caller, and owner 0x2209…84c2 (no code, nonce 4) can call setSigner.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the bridge holds none of its payout token and that any holder's deposit reopens claims; migration notice and rating stand.
