---
id: safetoken-3353a63d-signed-shortcut-lost
format: 2
title: MAT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  name: SafeToken
  code: verified
  code_url: https://etherscan.io/address/0x3353a63d3cf3c017eb3f257bc5aeee6738904b04#code
  copies: 17
  family: ef63c3811f740658e1518ea2c59fbb91
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 64
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the token has a supply of 1,000,000 MAT at this address
  for:
  - what
- id: symbol
  call: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: symbol()(string)
  is: MAT
  says: the token's symbol is MAT
  for:
  - what
- id: name
  call: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: name()(string)
  is: MyAwesomeToken
  says: the token's name is MyAwesomeToken
  for:
  - what
- id: holder-bal
  call: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcce060d5f1334a6c28cbb27d350995c1dc25bcc4'
  is: 1000000000000000000000000
  says: one account holds the whole supply
  for:
  - notes
- id: holder-code
  code: '0xcce060d5f1334a6c28cbb27d350995c1dc25bcc4'
  is: empty
  says: the holder has no code
  for:
  - notes
- id: holder-nonce
  call: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: nonces(address)(uint256)
  args:
  - '0xcce060d5f1334a6c28cbb27d350995c1dc25bcc4'
  is: 0
  says: the holder's permit nonce is 0
  for:
  - notes
- id: mint
  logs: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 23466589
  to: 23466589
  count: 1
  has: cce060d5f1334a6c28cbb27d350995c1dc25bcc4
  says: the whole supply was minted to the holder at creation in block 23,466,589
  for:
  - notes
- id: created
  code: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  is: empty
  at: 23466588
  says: the address had no code before block 23,466,589
  for:
  - notes
- id: zero-reverts
  source: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns no address is treated as an invalid signature, so recover reverts
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-mint
  selector: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-pause
  selector: '0x3353a63d3cf3c017eb3f257bc5aeee6738904b04'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-3353a63d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SafeToken (MAT, MyAwesomeToken) at 0x3353a63d, not a proxy, verified. OpenZeppelin 5.x ERC20Permit:
    permit recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 path. A
    zero recovery makes ECDSA.recover revert, so permit fails for a holder whose account has real code. An EIP-7702
    delegation still recovers. Direct approve still works. The code has no owner, mint or pause, so nobody can change
    it. Live at block 26438999: supply 1,000,000 MAT (1e24), all held by EOA 0xcCe060D5 (no code, permit nonce 0),
    minted to it at creation in block 23466589. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish a live ECDSA-only permit and surviving direct approve, matching PQ-19; brief.md lists no duplicate."
  claims: "b584c4d2b118dc6406d12f957b2cf32794c14bf53bd0d7f34408718897b04b21"
related: []
---

## What happens

The MAT token (MyAwesomeToken) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3353a63d3cf3c017eb3f257bc5aeee6738904b04#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3353a63d3cf3c017eb3f257bc5aeee6738904b04#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, line 42) checks the deadline (line 51), builds its EIP-712 digest and recovers the signer with ECDSA on line 59; the recovered address must equal the holder (line 60) before the allowance is set. approve (ERC20, line 120) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so ECDSA.recover reverts and permit fails for that holder; a delegated account still recovers. The token has no owner, no mint after the constructor and no pause, so the permit path is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the runtime code, and the source of permit has no such branch.
- Ruled out: another signed function: no function in the source recovers a signature except permit through the ECDSA library.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000 MAT (10^24 base units), all of it held by 0xcCe060D5f1334A6C28CBB27d350995c1Dc25bcc4, an account with no code, which received it in the mint at creation in block 23,466,589; its permit nonce is 0.
- Ruled out: a guard on the signed path: permit has no check on stored state between its entry and the recovery, only the deadline and the nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
