---
id: randomdexupgradeable-bc846a51-rotate-signer-before-migrating
format: 2
title: RandomDEX swaps stop if its signer moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc846a5105984535b74041ef541dd133b71c5251'
  name: RandomDEXUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e#code
  proxy_of: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  copies: 2
  family: 32d886c08f2a5b252df843f4712da078
  upgradeable: 'yes'
  admin: '0x1bdefec74461c38270850884835abd8affe0d9c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with updateTrustedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: entry
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 321
  has: function swapETHForRandomTokens(
  says: the swap entry takes the token list, nonce, deadline and signature
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 342
  has: bool isValid = verifyTokenListSignature(tokens, minAmountsOut, msg.sender, nonce, deadline, signature);
  says: the swap checks the caller's signature over the token list before swapping
  for:
  - evidence-1
  - what
- id: gate
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 345
  has: if (!isValid) revert InvalidSignature();
  says: the swap reverts unless the signature check returns true
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 567
  has: address signer = ECDSAUpgradeable.recover(hash, signature);
  says: verifyTokenListSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 570
  has: if (signer != trustedSigner) {
  says: the recovered signer must equal the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers through the ecrecover precompile, with no fixed gas amount
  for:
  - evidence-1
  - what
- id: setter
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 469
  has: function updateTrustedSigner(address newSigner) external onlyOwner {
  says: only the owner can call updateTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-writes
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 476
  has: trustedSigner = newSigner;
  says: updateTrustedSigner stores the new trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 296
  has: trustedSigner = _trustedSigner;
  says: initialize sets the trusted signer in the proxy's storage
  for:
  - notes
- id: deadline
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 542
  has: if (block.timestamp > deadline) {
  says: the deadline is a call argument compared with the block time
  for:
  - what
- id: nonce-check
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 547
  has: if (nonce != userNonces[user]) {
  says: the nonce is a call argument compared with the user's stored nonce
  for:
  - what
- id: min-guard
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 332
  has: if (ethAmount < minSwapAmount) revert ValueTooSmall(ethAmount, minSwapAmount);
  says: the swap requires msg.value of at least minSwapAmount
  for:
  - what
- id: ctor
  source: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  file: contracts/RandomDEXUpgradeable.sol
  line: 258
  has: _disableInitializers();
  says: the implementation constructor disables its own initializers
  for:
  - notes
- id: no-1271
  bytecode: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - justification
  - what
- id: signer
  call: '0xbc846a5105984535b74041ef541dd133b71c5251'
  fn: trustedSigner()(address)
  is: '0xc1c6bac73ce0016cf67d4f4e511253ac353a7904'
  says: the stored trusted signer at the block is 0xc1c6bac7…7904
  for:
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc1c6bac73ce0016cf67d4f4e511253ac353a7904'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-nonce
  nonce: '0xc1c6bac73ce0016cf67d4f4e511253ac353a7904'
  is: 12
  says: the signer account has sent 12 transactions
  for:
  - evidence-3
  - what
- id: owner
  call: '0xbc846a5105984535b74041ef541dd133b71c5251'
  fn: owner()(address)
  is: '0x5eee3bbe01f2f765305df7a8647eb4d06a38f703'
  says: the owner that can call updateTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x5eee3bbe01f2f765305df7a8647eb4d06a38f703'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x5eee3bbe01f2f765305df7a8647eb4d06a38f703'
  is: 183
  says: the owner account has sent 183 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: treasury
  call: '0xbc846a5105984535b74041ef541dd133b71c5251'
  fn: treasuryWallet()(address)
  is: '0x5eee3bbe01f2f765305df7a8647eb4d06a38f703'
  says: the treasury wallet is set to the owner's address
  for:
  - notes
- id: min-swap
  call: '0xbc846a5105984535b74041ef541dd133b71c5251'
  fn: minSwapAmount()(uint256)
  is: 10000000000000
  says: the minimum swap amount is set at the block
  for:
  - evidence-3
  - what
- id: min-tokens
  call: '0xbc846a5105984535b74041ef541dd133b71c5251'
  fn: minTokens()(uint256)
  is: 1
  says: the minimum number of tokens per swap is 1
  for:
  - evidence-3
  - what
- id: max-tokens
  call: '0xbc846a5105984535b74041ef541dd133b71c5251'
  fn: maxTokens()(uint256)
  is: 10
  says: the maximum number of tokens per swap is 10
  for:
  - evidence-3
  - what
- id: impl-slot
  storage: '0xbc846a5105984535b74041ef541dd133b71c5251'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  says: the proxy's implementation slot names RandomDEXUpgradeable
  for:
  - evidence-1
  - what
- id: admin-slot
  storage: '0xbc846a5105984535b74041ef541dd133b71c5251'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001bdefec74461c38270850884835abd8affe0d9c1'
  says: the proxy's admin slot holds the ProxyAdmin contract
  for:
  - evidence-2
  - what
- id: impl-owner
  call: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() on the implementation alone reads zero
  for:
  - notes
- id: impl-signer
  call: '0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e'
  fn: trustedSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: trustedSigner() on the implementation alone reads zero
  for:
  - notes
- id: proxy-code
  code: '0xbc846a5105984535b74041ef541dd133b71c5251'
  is: contract
  bytes: 1167
  says: the proxy is a deployed contract at the block
  for:
  - notes
- id: admin-owner
  call: '0x1bdefec74461c38270850884835abd8affe0d9c1'
  fn: owner()(address)
  is: '0xb3bb9c6db830a99eacbac9b969b1cfbf44ba4b9f'
  says: the ProxyAdmin's owner is 0xb3bb…4b9f
  for:
  - evidence-2
  - what
- id: admin-owner-code
  code: '0xb3bb9c6db830a99eacbac9b969b1cfbf44ba4b9f'
  is: empty
  says: the ProxyAdmin owner has no code at the block
  for:
  - evidence-2
  - what
- id: admin-owner-nonce
  nonce: '0xb3bb9c6db830a99eacbac9b969b1cfbf44ba4b9f'
  is: 24
  says: the ProxyAdmin owner has sent 24 transactions
  for:
  - evidence-2
  - what
- id: upgrade-selector
  selector: '0x1bdefec74461c38270850884835abd8affe0d9c1'
  fn: upgradeAndCall(address,address,bytes)
  says: the proxy admin has the upgradeAndCall function
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bc846a51, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): swaps require an ECDSA signature recovered
    to the stored trusted signer, which the owner can replace with updateTrustedSigner (onlyOwner) before that signer''s
    account takes real code; no ERC-1271 fallback. At block 26,438,999 the proxy is initialized and in use (owner
    and signer are live EOAs, nonces 183 and 12, settings set), value /bin/bash with whose empty. Fix: replace the
    signer before that account takes real code. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swapETHForRandomTokens recovers with ECDSA and requires trustedSigner; updateTrustedSigner onlyOwner; signer and owner code-less; no ERC-1271; path open"
  claims: "2dc1652023d45a0aa17e86b649fc27e5f3c48e9926e02228a212b8787b9d0ae0"
related: []
---

## What happens

This proxy accepts a swap only if an ECDSA signature recovers to its stored signer. If that signer's account takes real code, recovery returns nothing and swaps revert until the signer is replaced or the proxy upgraded. An EIP-7702 delegation still works; the path is open at the block.

## Evidence

- [swapETHForRandomTokens](https://etherscan.io/address/0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e#code) recovers the signer with ECDSA and reverts unless it is the stored trusted signer.
- The [owner](https://etherscan.io/address/0x5eee3bbe01f2f765305df7a8647eb4d06a38f703), an account without code, can replace the signer with [updateTrustedSigner](https://etherscan.io/address/0xccc03e8c7c3ef4b60663fabf6fdc0077da76852e#code); a proxy admin can upgrade the proxy.
- The stored [signer](https://etherscan.io/address/0xc1c6bac73ce0016cf67d4f4e511253ac353a7904) is an account without code; the minimum swap amount and token bounds are set.

## Reviewer notes

### Mechanism

swapETHForRandomTokens (RandomDEXUpgradeable.sol line 321) calls verifyTokenListSignature (line 342) and reverts with InvalidSignature when it returns false (line 345). verifyTokenListSignature hashes the token list, minimum outputs, user, nonce and deadline under EIP-712 and recovers the signer with OpenZeppelin ECDSAUpgradeable.recover (line 567), which calls ecrecover (ECDSAUpgradeable.sol line 139). It returns true only when the recovered address equals the stored trustedSigner (line 570). trustedSigner is set in initialize (line 296) and written only by updateTrustedSigner (line 476), which is onlyOwner (line 469). At the block signer 0xc1C6…7904 and owner 0x5eee…f703 have no code (nonces 12 and 183), minSwapAmount is 10^13 wei, minTokens 1 and maxTokens 10. The proxy admin is the ProxyAdmin 0x1bdef…d9c1, owned by an account without code (nonce 24), with upgradeAndCall. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so swaps revert until the signer is replaced or the proxy upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-test path: neither isValidSignature selector is in the bytecode, and no function that recovers tests the signer's code.
- Ruled out: An unset or contract signer: trustedSigner() is 0xc1c6…7904, no code, nonce 12.
- Ruled out: A setter nobody can call: updateTrustedSigner is onlyOwner and owner() is 0x5eee…f703, an account without code (nonce 183).
- Ruled out: A path closed for good: swapETHForRandomTokens has no pause or stored closed flag; its settings are set and the deadline and nonce are call arguments (a new user's nonce starts at zero). The row records 0 calls in the 90 days to the block, so the contract is idle, but its keys and settings are set and the path is live.
- Ruled out: A signature rechecked later: verifyTokenListSignature runs inside the swap call; nothing stores the signature.
- Ruled out: A direct path without the signature: the other external functions are views or onlyOwner settings; none swaps or sends ETH.
- Ruled out: A fixed gas amount or sender gas-limit failure: ecrecover has no gas argument (ECDSAUpgradeable.sol line 139), and the dossier has no replay for this address.
- Ruled out: An unused implementation: owner() and trustedSigner() on the implementation alone are zero (its constructor disables initializers), while the proxy is initialized and in use. The row counts 2 addresses running this code; sibling proxy 0x43adb454…cd02 shares the owner and signer but runs a different implementation (VERSION 1.1.1).
- Ruled out: Project: the source and chain name no team, so no project is set. Value: the tool reads 0 USD held, so whose is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
