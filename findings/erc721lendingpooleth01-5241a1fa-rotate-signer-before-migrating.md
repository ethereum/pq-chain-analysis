---
id: erc721lendingpooleth01-5241a1fa-rotate-signer-before-migrating
format: 2
title: NFT lending pool stops new loans if its valuation signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the valuation signer's account moves to real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  name: ERC721LendingPoolETH01
  code: verified
  code_url: https://etherscan.io/address/0x90dfb72736481bbacc7938d2d3673590b92647ae#code
  proxy_of: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  copies: 5
  family: 5e767c2a11b2f0586fe26e30a52b2d3a
  upgradeable: 'no'
  admin: '0x317921877e04a334da22ba4e82451879d0be5a5d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the valuation signer with setValuationSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  file: ERC721LendingPoolETH01.sol
  line: 879
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner calls the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  file: ERC721LendingPoolETH01.sol
  line: 869
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify compares the recovered address with the signer it is given
  for:
  - evidence-1
  - justification
  - what
- id: borrow-signer
  source: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  file: ERC721LendingPoolETH01.sol
  lines:
  - 1063
  - 1078
  has: _valuationSigner,
  says: borrowETH requires verify against the stored _valuationSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  file: ERC721LendingPoolETH01.sol
  lines:
  - 975
  - 977
  has: _valuationSigner = valuationSigner;
  says: setValuationSigner, onlyOwner, stores a new valuation signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  file: ERC721LendingPoolETH01.sol
  line: 644
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - action
  - evidence-2
  - justification
- id: enough
  source: '0x90dfb72736481bbacc7938d2d3673590b92647ae'
  file: ERC721LendingPoolETH01.sol
  line: 1095
  has: require(borrowedWei < address(this).balance, "not enough money");
  says: borrowETH lends only less than the pool's ETH balance
  for:
  - what
- id: signer
  call: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  fn: _valuationSigner()(address)
  is: '0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f'
  says: the stored valuation signer is 0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f
  for:
  - what
- id: signer-eoa
  code: '0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f'
  is: empty
  says: the valuation signer's account has no code
  for:
  - what
- id: owner
  call: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  fn: owner()(address)
  is: '0x317921877e04a334da22ba4e82451879d0be5a5d'
  says: the owner is 0x317921877e04a334da22ba4e82451879d0be5a5d
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  nonce: '0x317921877e04a334da22ba4e82451879d0be5a5d'
  is: 53
  says: the owner account has sent 53 transactions
  for:
  - action
- id: rotate-ok
  call: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  data: '0x4b5f01bf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x317921877e04a334da22ba4e82451879d0be5a5d'
  is: ''
  says: setValuationSigner called by the owner succeeds
  for:
  - action
  - justification
- id: paused
  call: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  is: 1467688537600
  says: the pool holds 1,467,688,537,600 wei
  for:
  - what
- id: collection
  call: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  fn: _supportedCollection()(address)
  is: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  says: the supported collection is 0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38
  for:
  - what
- id: land-name
  call: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  fn: name()(string)
  is: Sandbox's LANDs
  says: the collection's name is Sandbox's LANDs
  for:
  - what
- id: land-held
  call: '0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  is: 0
  says: the pool holds no LAND
  for:
  - what
- id: borrow-tx
  tx: '0xc7edb6b2beb1d0f99abc18a93f24c50d6ba441f54a9d5080c568c17355484143'
  to: '0x5241a1fa3ac0c73991a88b506b531b0e1536bf78'
  ok: true
  says: a transaction to this pool succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5241a1fa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): ERC721LendingPoolETH01 borrowETH needs one stored valuation key; the owner
    can replace it with setValuationSigner today. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6da055f67e043ad9b07c617f90e1b9e3134cf433bd1518c12e19940c7731ca7d"
related: []
---

## What happens

This pool lends ETH against Sandbox LAND only when one stored valuation signer signs the NFT's valuation with ECDSA. If that signer's account takes real code, new loans stop; an EIP-7702 delegation keeps working. It is dormant: it is not paused but holds almost no ETH to lend and no LAND.

## Evidence

- [borrowETH](https://etherscan.io/address/0x90dfb72736481bbacc7938d2d3673590b92647ae#code) requires the ecrecover result to equal the stored valuation signer.
- [setValuationSigner](https://etherscan.io/address/0x90dfb72736481bbacc7938d2d3673590b92647ae#code) lets the owner replace that signer; a loan used it in [this transaction](https://etherscan.io/tx/0xc7edb6b2beb1d0f99abc18a93f24c50d6ba441f54a9d5080c568c17355484143).

## Reviewer notes

### Mechanism

This address is a minimal clone of 0x90dfb72736481bbacc7938d2d3673590b92647ae (ERC721LendingPoolETH01, verified). borrowETH (lines 1063-1127) requires verify(_supportedCollection, nftID, valuation, expireAtBlock, _valuationSigner, signature) (1065-1076); verify compares recoverSigner of the eth-signed hash with the signer (869), and recoverSigner calls the ecrecover builtin (879), which forwards all gas. So the only signed path that lends is gated by one key, _valuationSigner (slot 0x97 = 0x6c42f568a9d8a42f0672c6b01021c8aec8981c5f, no code, nonce 0); the borrower also must own the NFT (1086-1089), checked by msg.sender. setValuationSigner (975-977) is onlyOwner (643-644); owner() is 0x317921877e04a334da22ba4e82451879d0be5a5d, an account with no code and nonce 53, and a call of setValuationSigner from it succeeds at the block while another caller reverts. The signer is non-zero, so a recovered zero address never matches. At the block the pool is not paused, holds 1,467,688,537,600 wei, and borrowETH requires borrowedWei below the balance (1095); it holds no LAND (the supported collection 0x5cc5b05a8a13e3fbdb0bb9fccd98d38e50f90c38). Transaction 0xc7edb6b2... (block 14,450,211) is a successful borrowETH call to this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify compares only the ecrecover result (869, 879); the contract has no isValidSignature, and no contract was found relying on one.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: the borrower-signed emergencyWithdrawLoanCollateral (1243-1266): it is onlyOwner and whenPaused, the pool is not paused, and it holds no LAND collateral, so no borrower signature is relied on now.
- Ruled out: path closed: the pool is not paused and the owner, an account with no code, can still call setValuationSigner; anyone can send ETH to it through receive, so lending can restart.
- Ruled out: other copies: four more addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
