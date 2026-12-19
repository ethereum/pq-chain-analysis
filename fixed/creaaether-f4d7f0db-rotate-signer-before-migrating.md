---
id: creaaether-f4d7f0db-rotate-signer-before-migrating
format: 2
title: 'CreaAether: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist mint is off. If reopened, an owner with real code breaks those mints; ownership can move first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  name: CreaAether
  code: verified
  code_url: https://etherscan.io/address/0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7'
value:
  usd: 21
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  file: contracts/CreaAether.sol
  line: 311
  has: address signer = messagehash.toEthSignedMessageHash().recover(
  says: isAllowListMinted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  file: contracts/CreaAether.sol
  line: 315
  has: return signer == owner();
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  fn: owner()(address)
  is: '0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7'
  says: Its owner is 0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: allowlist-condition
  source: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  file: contracts/CreaAether.sol
  line: 149
  has: require(isAllowListMint, "AllowList mint is not active");
  says: allowListMint, the caller of isAllowListMinted, runs only while the allowlist mint is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: allowlist-closed
  call: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  fn: isAllowListMintActive()(bool)
  is: false
  says: The allowlist mint is off at the block
  for:
  - what
  - evidence-3
  - notes
- id: allowlist-setter
  source: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  file: contracts/CreaAether.sol
  line: 112
  has: function setMintState(bool _claimPass, bool _mintPass, bool allowList, bool publicList) external onlyOwner {
  says: The owner can turn the allowlist mint back on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7'
  fn: owner()(address)
  is: '0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7'
  says: The owner can reopen the signed sale and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7'
  is: empty
  says: The owner is an account a key controls, without code
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7'
  min: 136
  says: The owner has sent transactions
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: allowListMint needs isAllowListMint (line 149), off; signature must be the owner's (line 315); owner EOA can setMintState and transferOwnership"
  claims: "24244ec4869318564af569cf2cf89b90eab20e24e19522f8760fd501f4987fed"
related: []
---

## What happens

CreaAether's allowlist mint, its only signed function, is off. The owner can turn it on; then allowlist mints need the owner's ECDSA signature, and fail if the owner's account takes real code. EIP-7702 delegations still work. Ownership can move to another key first.

## Evidence

- [allowListMint](https://etherscan.io/address/0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7#code) runs only while the allowlist mint is on and checks an ECDSA signature against the owner.
- [setMintState and transferOwnership](https://etherscan.io/address/0xf4d7f0db8e02cc45b90f5b0aab32e94efc6562f7#code) turn the allowlist mint on and change the signer; only the owner can call them.
- The allowlist mint is off; the owner is [0xa777…6ce7](https://etherscan.io/address/0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7), an account without code.

## Reviewer notes

### Mechanism

isAllowListMinted (contracts/CreaAether.sol, line 306) recovers a signer on line 311 and tests it on line 315 against its owner (owner() returns 0xa777e80b7a1ace2de8b8794879bd7890d4e06ce7). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isAllowListMintActive() is false and allowListMint (line 149) needs it. The owner, an account without code that has sent 136 transactions, can turn it on with setMintState (line 112); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the allowlist mint that is off and the owner's way to turn it on; migration notice and rating stand.
