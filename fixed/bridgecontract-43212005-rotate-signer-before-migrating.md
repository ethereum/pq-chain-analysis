---
id: bridgecontract-43212005-rotate-signer-before-migrating
format: 2
title: 'BridgeContract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The bridge holds no ETH. If anyone swapEth's some in, a signer with real code breaks withdrawals.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43212005a9ed2dab40b7901662965fb282664091'
  name: BridgeContract
  code: verified
  code_url: https://etherscan.io/address/0x43212005a9ed2dab40b7901662965fb282664091#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea7d9225f74bf8206ac8d9ad358b7cc2c716ee89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addVerifier so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x43212005a9ed2dab40b7901662965fb282664091'
  file: BridgeContract.sol
  line: 829
  has: address signer = ECDSA.recover(hash, signature);
  says: withdrawEth recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x43212005a9ed2dab40b7901662965fb282664091'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x43212005a9ed2dab40b7901662965fb282664091'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x43212005a9ed2dab40b7901662965fb282664091'
  file: BridgeContract.sol
  line: 831
  has: require(isVerifier[signer], 'Invalid signature');
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x43212005a9ed2dab40b7901662965fb282664091'
  file: BridgeContract.sol
  line: 755
  has: function addVerifier
  says: addVerifier changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth-payout
  source: '0x43212005a9ed2dab40b7901662965fb282664091'
  file: BridgeContract.sol
  line: 835
  has: recipient.transfer(amount);
  says: A withdrawal admitted by signature ends by paying the amount in ETH held by the bridge
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: unpaused
  call: '0x43212005a9ed2dab40b7901662965fb282664091'
  fn: paused()(bool)
  is: false
  says: The pause flag is off, so whenNotPaused passes and is not the blocker
  for:
  - notes
- id: no-inventory
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43212005a9ed2dab40b7901662965fb282664091'
  is: 0
  says: The bridge holds 0 ETH at the block, so any positive withdrawal reverts at the transfer
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: swap-open
  source: '0x43212005a9ed2dab40b7901662965fb282664091'
  file: BridgeContract.sol
  lines: [807, 808]
  has: function swapEth(address recipient) external payable nonReentrant whenNotPaused {
  says: swapEth is public, has no owner gate and no cap, and takes ETH from any caller into the bridge
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x43212005a9ed2dab40b7901662965fb282664091'
  fn: owner()(address)
  is: '0xea7d9225f74bf8206ac8d9ad358b7cc2c716ee89'
  says: The owner who can call addVerifier is 0xea7d9225f74bf8206ac8d9ad358b7cc2c716ee89
  for:
  - evidence-2
  - notes
- id: owner-eoa
  code: '0xea7d9225f74bf8206ac8d9ad358b7cc2c716ee89'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xea7d9225f74bf8206ac8d9ad358b7cc2c716ee89'
  is: 174
  says: The owner has sent 174 transactions, so it is a key that has acted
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdrawEth recovers via ECDSA (line 829) and requires isVerifier (line 831), no 1271 selector in code; owner-only addVerifier (line 755) is live: owner is a codeless account with nonce 174"
  claims: "3dd06d4c884dfb780ffe78327b2b05568d0606fca2f4f09016648414dcf2ba5a"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawEth checks isVerifier (line 831) after ECDSA recover; the bridge holds 0 ETH so transfer reverts; public swapEth (unpaused) refills it; addVerifier rotates"
  claims: "95818bbb6b1afaf5d85b4fe069c927f10bb48182ae6214db4f3fe055f5477a1f"
related: []
---

## What happens

withdrawEth is shut: the bridge holds no ETH, so any positive payout reverts at the transfer after the signature passes. swapEth is public and whenNotPaused, so anyone can refill it; then a signer with real code breaks withdrawals. EIP-7702 delegations still work. addVerifier replaces a signer.

## Evidence

- [withdrawEth](https://etherscan.io/address/0x43212005a9ed2dab40b7901662965fb282664091#code) recovers the signature against the verifier list and ends by transferring the amount in ETH.
- [swapEth](https://etherscan.io/address/0x43212005a9ed2dab40b7901662965fb282664091#code) is public, whenNotPaused, uncapped, and refills the bridge; addVerifier replaces a signer, owner-only.
- The [bridge](https://etherscan.io/address/0x43212005a9ed2dab40b7901662965fb282664091) holds 0 ETH at the block.

## Reviewer notes

### Mechanism

withdrawEth (BridgeContract.sol, line 816) recovers a signer on line 829 and tests it on line 831 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addVerifier (BridgeContract.sol, line 755) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: withdrawEth (BridgeContract.sol, line 816) ends in recipient.transfer(amount) (line 835), and the bridge holds 0 ETH at the block, so any positive amount reverts; whenNotPaused passes (paused()=false). The path is not closed for good: swapEth (line 807) is public, whenNotPaused, uncapped, and takes ETH from any caller, and owner 0xea7d…ee89 (no code, nonce 174) can call addVerifier.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the bridge holds 0 ETH, so withdrawals revert at the transfer, and that any caller's swapEth reopens them; migration notice and rating stand.
