---
id: erc1155azuki-b2e2af80-rotate-signer-before-migrating
format: 2
title: Voucher redemptions stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner can transfer ownership before moving its account to real code; nothing breaks until then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  name: ERC1155Azuki
  code: verified
  code_url: https://etherscan.io/address/0xb2e2af80192e0715a7c31d4b86394e3943d13888#code
  copies: 4
  family: 2dd2aadf63bda58753bfa25e63c26c4f
  upgradeable: 'no'
  admin: '0x7fb58409553b4c16f669b1d82fc307b835fff0e8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: redeem-verify
  source: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  file: ERC1155Azuki.sol
  line: 2236
  has: verify(id, nftPostId, qty, price, collectionId, chainId, author, salt, address(this), signature, owner());
  says: redeem checks the voucher against owner() as the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  file: ERC1155Azuki.sol
  line: 2292
  has: address recoveredSigner = ECDSA.recover(digest, signature);
  says: verify recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-owner
  source: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  file: ERC1155Azuki.sol
  line: 2293
  has: 'require(recoveredSigner == signer, "Azuki: wrong signature");'
  says: the recovered signer must equal the expected signer, owner()
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  file: ERC1155Azuki.sol
  line: 230
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  file: ERC1155Azuki.sol
  lines:
  - 1696
  - 1698
  has: 'function transferOwnership(address newOwner) public virtual onlyOwner { require(newOwner != address(0),
    "Ownable: new owner is the zero address"); _setOwner(newOwner);'
  says: transferOwnership installs a new owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  file: ERC1155Azuki.sol
  line: 1677
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: transferOwnership's modifier requires the caller to be the current owner
  for:
  - evidence-2
- id: owner
  call: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  fn: owner()(address)
  is: '0x7fb58409553b4c16f669b1d82fc307b835fff0e8'
  says: the owner at the block is 0x7fb5...f0e8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x7fb58409553b4c16f669b1d82fc307b835fff0e8'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x7fb58409553b4c16f669b1d82fc307b835fff0e8'
  is: 3
  says: the owner account has sent three transactions, so the key is live
  for:
  - notes
- id: rotate-call
  call: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x7fb58409553b4c16f669b1d82fc307b835fff0e8'
  says: the current owner can call transferOwnership at the block
  is: 0x
  for:
  - action
  - evidence-2
  - justification
- id: rotate-denied
  call: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller is rejected by the owner check
  for:
  - evidence-2
- id: no-1271
  selector: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 signature check selector in the deployed code
  for:
  - what
- id: no-1271-legacy
  selector: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy isValidSignature selector in the deployed code
  for:
  - notes
- id: redeem-selector
  selector: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  fn: redeem(uint256,uint256,uint256,uint256,uint256,uint256,uint256,address,uint256,bytes,uint256)
  says: redeem is present in the deployed code
  for:
  - what
- id: gas-forward
  bytecode: '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ecrecover precompile call forwards GAS, not a fixed amount
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb2e2af80192e0715a7c31d4b86394e3943d13888'
  is: 0
  says: the contract holds no ETH at the block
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
- who: r-b2e2af80, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): ERC1155Azuki''s lazy-mint redeem recovers the
    voucher signer with ECDSA and requires it to equal owner(); transferOwnership (owner-gated) can move the key.
    At block 26,438,999 owner() is a code-less live EOA (nonce 3), the signed path is live (an empty-signature call
    reaches ECDSA.recover) and no ERC-1271 selector is in the code; the precompile call forwards gas. An owner account
    taking real code stops recovering until ownership moves, a 7702 delegation keeps working. Refuter agreed; no
    correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: redeem recovers ECDSA against owner(), transferOwnership onlyOwner can rotate; owner code-less live EOA; signed path live; no ERC-1271."
  claims: "9796d4a5aed6bac247d54c5221c3d7416a4cc33d69b554ed453c7d57370b5f05"
related: []
---

## What happens

Users mint NFTs here by redeeming owner-signed vouchers; the code recovers the signer with ECDSA and requires it to equal owner(). The owner has no code today; if its account takes real code, redeem rejects its vouchers until ownership moves to a new key. An EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xb2e2af80192e0715a7c31d4b86394e3943d13888#code) recovers the voucher signer with ECDSA and requires it to equal owner().
- transferOwnership requires the current owner and sets a new owner; the [owner](https://etherscan.io/address/0x7fb58409553b4c16f669b1d82fc307b835fff0e8) has no code at the block.

## Reviewer notes

### Mechanism

redeem (ERC1155Azuki.sol, lines 2221-2265) hashes the voucher and calls verify (line 2236) with owner() as the expected signer. verify (lines 2271-2294) computes the EIP-712 digest, recovers the signer with ECDSA.recover (line 2292) and requires recoveredSigner == signer (line 2293). ECDSA.tryRecover calls ecrecover (line 230) and returns InvalidSignature when the recovered address is zero, so recover reverts. No ERC-1271 interface is present. transferOwnership (lines 1696-1699) sets _owner for the caller that passes onlyOwner (line 1677), so the owner key holder replaces the signer by transferring ownership. At block 26,438,999 owner() is 0x7fb58409553b4c16f669b1d82fc307b835fff0e8, an account with no code and nonce 3, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: the deployed code has no isValidSignature selector (0x1626ba7e or legacy 0x20c13b0b) and the source recovers with ECDSA.recover at line 2292.
- Ruled out: a direct-call twin of the voucher redemption: verify is internal and its one call in the source is redeem (line 2236); mint and autoMint need MINTER_ROLE and take no voucher or payment, so they are not the same act.
- Ruled out: a PQ-15 re-check later on chain: the voucher signature is checked in the same redeem call that mints, not after another party has acted on it.
- Ruled out: the owner key being unset or already a contract: owner() is 0x7fb58409553b4c16f669b1d82fc307b835fff0e8 with no code and nonce 3 at the block.
- Ruled out: a fixed gas amount: the precompile call at bytecode offset 0x40a8 forwards GAS (60019060a0016020604051602081039080840390855afa), not a constant.
- Ruled out: another recovery site: ECDSA.recover is called once in the source (line 2292).
- Ruled out: this address not being in use: it is its own deployment with its own owner and admin (not a proxy or implementation); the study row counts 4 addresses running this code, each its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
