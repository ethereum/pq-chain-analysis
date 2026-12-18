---
id: contract-7b1822ab-rotate-signer-before-migrating
format: 2
title: NFT pool refuses rarity data if its signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the allowed signer moves to real code; the factory owner can allow a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  code: bytecode
  code_url: https://etherscan.io/address/0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3#code
  copies: 2
  family: c7c8f7dfc57df2d7034c28f5280186ad
  upgradeable: 'no'
value:
  usd: 22
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Allow a new rarity signer with setSignerAllowed before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the pool calls the recovery precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  bytecode: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  has: 7f000000000000000000000000dc40e0a69dfb94b9b9f6f1b393740926528de96690911690635f38d2da
  says: the recovered address is passed to signerAllowed(address) on the factory 0xdc40e0a6
  for:
  - evidence-1
  - what
- id: verr
  bytecode: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  has: 5665726966696564204e465420726172697479206572726f72
  says: the pool reverts with 'Verified NFT rarity error' when the factory does not allow the signer
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  has: 1626ba7e
  absent: true
  says: the pool never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: factory
  call: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  fn: factory()(address)
  is: '0xdc40e0a69dfb94b9b9f6f1b393740926528de966'
  says: the pool's factory is 0xdc40e0a6
  for:
  - what
- id: allowed-s
  call: '0xdc40e0a69dfb94b9b9f6f1b393740926528de966'
  fn: signerAllowed(address)(bool)
  args:
  - '0x9743e12003f02e5cba390e255d20814867377e90'
  is: true
  says: the signer recovered in the pool's past calls is allowed at the block
  for:
  - action
- id: signer-eoa
  code: '0x9743e12003f02e5cba390e255d20814867377e90'
  is: empty
  says: the allowed signer has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0x9743e12003f02e5cba390e255d20814867377e90'
  is: 0
  says: the allowed signer has a nonce of 0
  for:
  - action
- id: setter-owner
  call: '0xdc40e0a69dfb94b9b9f6f1b393740926528de966'
  data: '0xe62b77430000000000000000000000009743e12003f02e5cba390e255d20814867377e900000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d4e0c930a9f6599cd4f39b8796d27d0355e6b42'
  is: 0x
  says: setSignerAllowed(address,bool) succeeds when the factory owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-other
  call: '0xdc40e0a69dfb94b9b9f6f1b393740926528de966'
  data: '0xe62b77430000000000000000000000009743e12003f02e5cba390e255d20814867377e900000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else calling setSignerAllowed is refused
  for:
  - action
  - evidence-2
- id: owner
  call: '0xdc40e0a69dfb94b9b9f6f1b393740926528de966'
  fn: owner()(address)
  is: '0x4d4e0c930a9f6599cd4f39b8796d27d0355e6b42'
  says: the factory's owner
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x4d4e0c930a9f6599cd4f39b8796d27d0355e6b42'
  is: empty
  says: the factory owner has no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x4d4e0c930a9f6599cd4f39b8796d27d0355e6b42'
  is: 29
  says: the factory owner has a nonce of 29
  for:
  - evidence-2
  - justification
- id: lps
  call: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  fn: getAllLiquidityProviders()(address[])
  is:
  - '0xc9185a23aabff417141165b8a0d95f7768e43d50'
  - '0xf1859dab68be44ad3a58e0dda7178cad609f1016'
  - '0xbba1a637bc69b040664183e4ac2d36ebc7ee5024'
  says: three liquidity providers, none of them the factory owner
  for:
  - whose
- id: supply
  call: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  fn: totalSupply()(uint256)
  is: 5770959526300471
  says: liquidity tokens are outstanding
  for:
  - whose
- id: fee
  call: '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  fn: protocolFeeAmount()(uint256)
  is: 1649296265896490
  says: part of the ETH held is a protocol fee owed to the operator
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  is: 12104474577503882
  says: the pool holds about 0.0121 ETH
  for:
  - whose
- id: nft
  call: '0x224dc4df2a55c6c64b7223845895a703e542c258'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3'
  is: 1
  says: the pool holds one NFT of its collection
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b1822ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT pool rarity signer allowed by its factory; the factory owner can allow a new key; PQ-17 INFORMATIONAL,
    candidate on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pool rarity check recovers the ECDSA signer with all gas and requires factory signerAllowed, with no ERC-1271; the live factory owner can allow a new key. PQ-17 INFORMATIONAL; the liquidity-exit question keeps it a candidate on bytecode."
  claims: "15ea7eefb0e0c9cf48482848782b8db027d3e14379d18affea6b27c79b14e1b1"
related: []
---

## What happens

This NFT pool accepts NFT rarity data only with an ECDSA signature from a key its factory allows. If that key's account moves to real code, the check fails until the factory owner allows a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [pool's code](https://etherscan.io/address/0x7b1822aba8accb5cd5efc34cab9e3bbe965447e3#code) recovers the signer with ECDSA and reverts unless the factory's signerAllowed returns true.
- The [factory](https://etherscan.io/address/0xdc40e0a69dfb94b9b9f6f1b393740926528de966#code) lets only its owner, an account with a nonce of 29, change allowed signers.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. A shared routine at 0x271e checks a rarity struct: a rarity-function field equal to the immutable 1, the NFT address equal to the immutable 0x224dc4df (MeltedFacesReshape), an expiry not before block.timestamp ('NFT rarity expired'), matching lengths, then 0x3469 hashes the struct, recovers the signer through 0x368c, an ECDSA routine with OpenZeppelin 4.x revert strings ('ECDSA: invalid signature 's' value') that ends in a STATICCALL to precompile 1 with all remaining gas, and calls signerAllowed(address) on the immutable factory 0xdc40e0a6; false reverts with 'Verified NFT rarity error'. The routine is called from four places, inside the bodies of selectors 0x0d217d3b, 0x1e1d4b0e, 0xcc27ebf5 and 0xfa4668c4. The factory's setSignerAllowed(address,bool) is onlyOwner: an eth_call from the owner 0x4d4e0c93 succeeds, from another address it reverts with 'Ownable: caller is not the owner'. The signer recovered in the pool's past transactions, 0x9743e120, is allowed at the block, has no code and a nonce of 0. Signatures carry an expiry and are used in the call that submits them, so no party holds one to be checked later.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the pool's code, and the ECDSA routine is OpenZeppelin 4.x style recovery only.
- Ruled out: a signature checked later on chain after another party acted on it: each rarity signature carries an expiry checked against block.timestamp and is used in the same call.
- Ruled out: a direct path for the key holder (PQ-19, step 3): the signer only attests rarity data that other accounts submit; it has no act of its own that a direct call could do instead.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS, all remaining gas.
- Ruled out: unverified code that Sourcify or Blockscout has: neither has source for the pool or the factory at the time of review.
- Ruled out: a dead key or owner: the factory owner is an account with no code and a nonce of 29, and setSignerAllowed from it succeeds at the block.

### Questions

- Do the pool's liquidity exits (selector 0x97edac77 and the four signed functions) let liquidity providers withdraw NFTs and ETH without a rarity signature? Read from bytecode only, the signed routine is not reached from 0x97edac77, but what that function pays out is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
