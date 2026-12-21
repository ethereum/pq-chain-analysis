---
id: bridge-5abcf7be-rotate-signer-before-migrating
format: 2
title: 'Bridge: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The bridge holds no CON. If anyone deposits some, a signer with real code breaks claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x53da4af6c30487ddb30d3259aebf522af08d464c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 652
  has: address signedBy = _msgForSign.recover(_signature);
  says: claimTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 653
  has: require(trustedSigner[signedBy] == true, "Signature check failed");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 680
  has: function setTrustedSigner
  says: setTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance-gate
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  line: 650
  has: require(_amount <= IERC20(CON_IERC20).balanceOf(address(this)), "Insufficient balance");
  says: A claim requires the bridge's own balance to cover the amount before the signature is even recovered
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: pay-token
  call: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  fn: CON_IERC20()(address)
  is: '0x4dd672e77c795844fe3a464ef8ef0faae617c8fb'
  says: The bridge pays out the CON token at 0x4dd672e77c795844fe3a464ef8ef0faae617c8fb
  for:
  - evidence-3
  - notes
- id: no-inventory
  call: '0x4dd672e77c795844fe3a464ef8ef0faae617c8fb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  is: 0
  says: The bridge holds none of CON at the block, so any _amount > 0 fails the balance gate
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: con-supply
  call: '0x4dd672e77c795844fe3a464ef8ef0faae617c8fb'
  fn: totalSupply()(uint256)
  is: 5000000000000000000000000000
  says: 5e27 units of CON exist, held outside the bridge
  for:
  - evidence-3
  - notes
- id: deposit-open
  source: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  file: Bridge.sol
  lines: [589, 609]
  has: token.safeTransferFrom(msg.sender, address(this), _amount);
  says: depositTokens has no owner gate and pulls CON from any caller who approved it into the bridge
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e'
  fn: owner()(address)
  is: '0x53da4af6c30487ddb30d3259aebf522af08d464c'
  says: The owner who can call setTrustedSigner or setConTokenAddress is 0x53da4af6c30487ddb30d3259aebf522af08d464c
  for:
  - evidence-2
  - notes
- id: owner-eoa
  code: '0x53da4af6c30487ddb30d3259aebf522af08d464c'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x53da4af6c30487ddb30d3259aebf522af08d464c'
  is: 8
  says: The owner has sent 8 transactions, so it is a key that has acted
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimTokens recovers via ECDSA (Bridge.sol:652) and requires trustedSigner[signedBy] (653); setTrustedSigner (680) is onlyOwner, and the owner is a live key; no 1271 selectors in code"
  claims: "c4c52303abd114c0e59c1bf8d2f3fbf4b4651d9f49ab06334519abf762218f47"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokens balance gate (line 650) fails with 0 CON held; open depositTokens refills it; recover checks trustedSigner (line 653), no 1271; setTrustedSigner rotates"
  claims: "a45fdf08be49f3003ae02c86510bc86a547a98b6d945aa2abe4964d78e4b98f9"
related: []
---

## What happens

claimTokens is shut: the bridge holds no CON, so a positive claim reverts at the balance check before the signature even runs. Anyone can depositTokens CON to refill it; then a signer with real code breaks claims. EIP-7702 delegations still work. setTrustedSigner replaces a signer.

## Evidence

- [claimTokens](https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code) requires the balance held before recovering the signature, and ends by transferring the claimed amount.
- [depositTokens](https://etherscan.io/address/0x5abcf7be3b0ac44d12000ef677048e09f3dceb7e#code) has no owner gate and lets anyone refill the bridge; setTrustedSigner replaces a signer, owner-only.
- The bridge holds none of the 5e27 units of [CON](https://etherscan.io/address/0x4Dd672e77c795844fe3A464eF8eF0FAAe617C8fB) at the block.

## Reviewer notes

### Mechanism

claimTokens (Bridge.sol, line 641) recovers a signer on line 652 and tests it on line 653 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (Bridge.sol, line 680) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimTokens (Bridge.sol, line 641) requires the bridge's own CON balance cover `_amount` (line 650) before recover() even runs (line 652), and the bridge holds 0 CON at the block, so any _amount > 0 reverts "Insufficient balance"; _amount == 0 passes but the `if(_amount>0)` guard (line 668) skips the transfer, so nothing moves. The path is not closed for good: depositTokens (line 589) has no owner gate and pulls CON from any approving caller, and owner 0x53da…464c (no code, nonce 8) can call setTrustedSigner or setConTokenAddress.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the bridge holds no CON, so claims revert at the balance gate, and that any approving holder's deposit reopens them; migration notice and rating stand.
