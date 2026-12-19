---
id: troversegalaxybucksmanager-5ebccd68-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claims revert at the block (no mint right). The owner can restore it; then a signer with real code breaks claims.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  name: TroverseGalaxyBucksManager
  code: verified
  code_url: https://etherscan.io/address/0x5ebccd6841147db6484fb5d14018761464ce9154#code
  copies: 1
  admin: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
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
  source: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  file: contracts/TroverseGalaxyBucksManager.sol
  line: 80
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: verifyOwnerSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  file: contracts/TroverseGalaxyBucksManager.sol
  line: 72
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-mint
  source: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  file: contracts/TroverseGalaxyBucksManager.sol
  line: 60
  has: yieldToken.mint(_msgSender(), _amount);
  says: claim pays by minting on the yield token
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: yield-token
  call: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  fn: yieldToken()(address)
  is: '0x1940a7b039ab210689aafb332c5f07b523d81f36'
  says: the yield token at the block
  for:
  - what
  - evidence-1
  - notes
- id: mint-guard
  source: '0x1940a7b039ab210689aafb332c5f07b523d81f36'
  file: contracts/TroverseGalaxyBucks.sol
  line: 46
  has: require(operators[_msgSender()], "The caller is not an operator");
  says: the token's mint (onlyOperator) reverts unless the caller is an operator
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-only-operator
  source: '0x1940a7b039ab210689aafb332c5f07b523d81f36'
  file: contracts/TroverseGalaxyBucks.sol
  line: 71
  has: function mint(address _to, uint256 _amount) external onlyOperator {
  says: mint carries the operator guard
  for:
  - what
  - evidence-1
  - notes
- id: operator-now
  call: '0x1940a7b039ab210689aafb332c5f07b523d81f36'
  fn: operators(address)(bool)
  args:
  - '0x5ebccd6841147db6484fb5d14018761464ce9154'
  is: false
  says: this contract is not an operator of the token at the block, so every claim reverts
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: operator-setter
  source: '0x1940a7b039ab210689aafb332c5f07b523d81f36'
  file: contracts/TroverseGalaxyBucks.sol
  line: 50
  has: function updateOperatorState(address _operator, bool _state) external onlyOwner {
  says: the token's owner can make any address an operator
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: token-owner
  call: '0x1940a7b039ab210689aafb332c5f07b523d81f36'
  fn: owner()(address)
  is: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
  says: the token's owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  fn: owner()(address)
  is: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
  says: the same account owns this contract
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
  is: contract
  says: the owner is a contract
  for:
  - evidence-3
  - notes
- id: owner-threshold
  call: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 of its owners
  for:
  - evidence-3
  - notes
- id: owner-live
  call: '0xe1d29d8970d8333d22f59775d22af22200d6ba13'
  fn: nonce()(uint256)
  is: 85
  says: the Safe has executed 85 transactions, so it can act
  for:
  - what
  - action
  - notes
- id: token-setter
  source: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  file: contracts/TroverseGalaxyBucksManager.sol
  line: 42
  has: function setYieldToken(address _yieldToken) external onlyOwner {
  says: this contract's owner can point it at another token
  for:
  - notes
- id: claim-flag
  call: '0x5ebccd6841147db6484fb5d14018761464ce9154'
  fn: claimEnabled()(bool)
  is: true
  says: claiming is enabled at the block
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyOwnerSignature (line 80) compares the ECDSA-recovered address with the stored signer and has no ERC-1271 selector; the owner (a live contract) can call setSigner (line 72) to replace it."
  claims: "42f279999ea925d26e12277db7f3269ec4759e81b79229449e30c2e848c3a724"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (line 56) needs ECDSA recover == stored signer (line 80), no 1271 selector; setSigner (72) and token updateOperatorState (50) are onlyOwner; operators(this)=false, both owned by Safe"
  claims: "4d31705ed43a6a14ca5fd47fb9877059f3d97d4fb164d7b33e18942f125eda56"
related: []
---

## What happens

This contract checks the stored signer's ECDSA signature on claims, but claims are shut at the block: they mint on a token that no longer lets this contract mint. The owner of both, a Safe, can make it a minter again. Before the signer's account moves to real code, replace the signer.

## Evidence

- [claim](https://etherscan.io/address/0x5ebccd6841147db6484fb5d14018761464ce9154#code) recovers the signature with ECDSA against the stored signer, then mints on the token, whose mint accepts only its operators.
- [updateOperatorState](https://etherscan.io/address/0x1940a7b039ab210689aafb332c5f07b523d81f36#code) on the token and setSigner here restore the mint right and replace the signer; only the owner can call them.
- This contract is not an operator of the token at the block. Both are owned by [0xe1d2…ba13](https://etherscan.io/address/0xe1d29d8970d8333d22f59775d22af22200d6ba13), a Safe.

## Reviewer notes

### Mechanism

verifyOwnerSignature (contracts/TroverseGalaxyBucksManager.sol, line 79) recovers a signer on line 80 and tests it on line 80 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TroverseGalaxyBucksManager.sol, line 72) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimEnabled() is true, but claim mints through yieldToken() 0x1940…1f36 (line 60), whose mint requires operators[caller] (token lines 46, 71), and operators(this contract) is false at the block. The token's owner, the same Safe that owns this contract (2 signatures, nonce 85), can set it with updateOperatorState (token line 50), and this contract's owner can also point it at another token with setYieldToken. The path is not closed for good. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that this contract has lost its right to mint on the token and that the token's owner, a Safe, can restore it; migration notice and rating stand.
