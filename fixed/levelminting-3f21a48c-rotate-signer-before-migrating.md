---
id: levelminting-3f21a48c-rotate-signer-before-migrating
format: 2
title: lvlUSD mint and redeem orders stop for signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a benefactor or the signer it named moves to real code; a benefactor can name another
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  name: LevelMinting
  code: verified
  code_url: https://etherscan.io/address/0x3f21a48cef6a2012330f2cec8896295e46e2df7f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe9af0428143e4509df4379bd10c4850b223f2ecb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each benefactor name, with setDelegatedSigner, a signer without real code before moving its account
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  file: src/LevelMinting.sol
  lines:
  - 384
  - 391
  has: delegatedSigner[signer][order.benefactor])
  says: verifyOrder recovers the signer with ECDSA and accepts only the benefactor or a signer the benefactor named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile and no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: setdel
  source: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  file: src/LevelMinting.sol
  lines:
  - 249
  - 250
  has: delegatedSigner[_delegateTo][msg.sender] = true;
  says: any account names a signer for its own orders by calling setDelegatedSigner
  for:
  - action
  - evidence-2
  - justification
- id: mint
  source: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  file: src/LevelMinting.sol
  lines:
  - 165
  - 169
  has: verifyOrder(order, signature);
  says: mint is restricted to MINTER_ROLE and checks the order signature
  for:
  - evidence-2
  - what
- id: redeem
  source: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  file: src/LevelMinting.sol
  lines:
  - 204
  - 208
  has: verifyOrder(order, signature);
  says: redeem is restricted to REDEEMER_ROLE and checks the order signature
  for:
  - evidence-2
  - what
- id: symbol
  call: '0xbd286df841ccfc66e41cd5b97ad59573738caf4a'
  fn: symbol()(string)
  is: lvlUSD
  says: the token this contract mints is lvlUSD
  for:
  - evidence-3
  - what
- id: lvl
  call: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  fn: lvlusd()(address)
  is: '0xbd286df841ccfc66e41cd5b97ad59573738caf4a'
  says: this contract mints the token at 0xbd28...af4a
  for:
  - notes
- id: minter
  call: '0xbd286df841ccfc66e41cd5b97ad59573738caf4a'
  fn: minter()(address)
  is: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  says: lvlUSD names this contract its minter
  for:
  - evidence-3
  - what
- id: supply
  call: '0xbd286df841ccfc66e41cd5b97ad59573738caf4a'
  fn: totalSupply()(uint256)
  is: '0'
  says: lvlUSD has no supply
  for:
  - evidence-3
  - what
- id: maxmint
  call: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  fn: maxMintPerBlock()(uint256)
  is: '100000000000000000000000'
  says: minting is not disabled
  for:
  - notes
- id: maxredeem
  call: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  fn: maxRedeemPerBlock()(uint256)
  is: '100000000000000000000000'
  says: redeeming is not disabled
  for:
  - notes
- id: admin
  call: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9af0428143e4509df4379bd10c4850b223f2ecb'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE, which grants the minter and redeemer roles
  for:
  - notes
- id: ownercode
  code: '0xe9af0428143e4509df4379bd10c4850b223f2ecb'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: usdtok
  call: '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  fn: isSupportedAsset(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is a supported asset
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  is: '0'
  says: the contract holds no USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f21a48cef6a2012330f2cec8896295e46e2df7f'
  is: '0'
  says: the contract holds no ETH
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
- who: r-3f21a48c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (minter and redeemer role holders not established): LevelMinting orders
    need the benefactor''s or its delegated signer''s ECDSA signature; the benefactor can setDelegatedSigner. LOW
    -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f4972d5be1c76680728c6d98a928e983623a9c3525b09a3a8d2e63b8bbe22120"
related: []
---

## What happens

This contract mints and redeems lvlUSD for orders that a minter or redeemer role submits and that the benefactor, or a signer it named, signs with ECDSA. Such a signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. lvlUSD has no supply.

## Evidence

- [verifyOrder](https://etherscan.io/address/0x3f21a48cef6a2012330f2cec8896295e46e2df7f#code) recovers the order's signer with ECDSA and accepts only the benefactor or a signer the benefactor named.
- [setDelegatedSigner](https://etherscan.io/address/0x3f21a48cef6a2012330f2cec8896295e46e2df7f#code) lets an account name a signer for its own orders; mint and redeem both check the order with verifyOrder.
- [lvlUSD](https://etherscan.io/address/0xbd286df841ccfc66e41cd5b97ad59573738caf4a#readContract) names this contract its minter and has a total supply of zero.

## Reviewer notes

### Mechanism

mint (lines 157-190, onlyRole(MINTER_ROLE), belowMaxMintPerBlock) and redeem (lines 197-226, onlyRole(REDEEMER_ROLE), belowMaxRedeemPerBlock) call verifyOrder (lines 379-397). verifyOrder hashes the order with EIP-712 and recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover and reverts on a zero result; it then requires the signer to be order.benefactor or delegatedSigner[signer][benefactor], a mapping each account writes for itself with setDelegatedSigner and removeDelegatedSigner (lines 249-258). Under EIP-8151 a signer with real code recovers nothing, so its orders revert with InvalidSignature. A benefactor that migrates can still call setDelegatedSigner from its account to name a key without real code, if its new code can make calls. Mint pulls the benefactor's collateral to custodians and mints lvlUSD; redeem burns the benefactor's lvlUSD and pays collateral from this contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verifyOrder has none (lines 379-397); ECDSA.recover calls ecrecover only (ECDSA.sol line 139).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; nothing fails with nobody migrating.
- Ruled out: a signature checked later (PQ-15): the order is checked in the same call that uses it.
- Ruled out: a path closed for good: maxMintPerBlock and maxRedeemPerBlock are 1e23, not zero; the owner 0xe9af...2ecb is an account without code that holds DEFAULT_ADMIN_ROLE and can grant the minter and redeemer roles.
- Ruled out: a direct path without a signature: mint and redeem both require verifyOrder; the role holders cannot act for a benefactor without its or its named signer's signature.
- Ruled out: PQ-16: the recovered address may also be a stored signer that the benefactor replaces with setDelegatedSigner, so a stored replaceable key decides it (PQ-17).
- Ruled out: holdings: the contract holds no ETH and no USDT, its one supported asset; other tokens it may have received were not listed (no transfer table), so the card does not say it holds nothing.

### Questions

- Who holds MINTER_ROLE and REDEEMER_ROLE at block 26,438,999? RoleGranted logs of this address after its first 2,000 blocks (deployed at block 20,290,495) were not read; the card does not say the roles are held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
