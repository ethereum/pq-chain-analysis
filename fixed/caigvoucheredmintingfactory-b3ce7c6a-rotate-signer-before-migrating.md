---
id: caigvoucheredmintingfactory-b3ce7c6a-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed redeems are shut: the NFT they mint is paused. If its pauser unpauses it, a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  name: CAIGVoucheredMintingFactory
  code: verified
  code_url: https://etherscan.io/address/0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  file: contracts/CAIGVoucheredMintingFactory.sol
  line: 101
  has: address signer = verify(_voucher);
  says: redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  file: contracts/CAIGVoucheredMintingFactory.sol
  line: 104
  has: require(hasRole(VOUCHER_SIGNER_ROLE, signer), "Voucher invalid or not authorized");
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xef84fc6cad71e81423b56a1f8fce50ae13d7f961'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-call
  source: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  file: contracts/CAIGVoucheredMintingFactory.sol
  line: 111
  has: caig.mint(_to, tokenType, tokenIndex);
  says: redeem ends by minting on the NFT contract, so it reverts when that mint reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: nft
  call: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  fn: nftAddress()(address)
  is: '0x40db51f56eede0f2aaccd03bebe5432db4392950'
  says: The NFT contract the factory mints on
  for:
  - evidence-1
  - evidence-3
  - notes
- id: pause-condition
  source: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  file: contracts/ChampionsAscensionImperialGallery.sol
  line: 120
  has: whenNotPaused
  says: The NFT refuses every mint and transfer while paused
  for:
  - what
  - evidence-1
  - notes
- id: nft-paused
  call: '0x40db51f56eede0f2aaccd03bebe5432db4392950'
  fn: paused()(bool)
  is: true
  says: The NFT contract is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: mint-reverts
  call: '0x40db51f56eede0f2aaccd03bebe5432db4392950'
  fn: mint(address,uint128,uint128)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 999999
  from: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  reverts_with: 'Pausable: paused'
  says: A mint sent by the factory reverts at the block because the NFT is paused
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: unpause-setter
  source: '0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c'
  file: contracts/ChampionsAscensionImperialGallery.sol
  line: 104
  has: function unpause() public onlyRole(PAUSER_ROLE) {
  says: A holder of the NFT's pauser role can unpause it
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: pauser
  call: '0x40db51f56eede0f2aaccd03bebe5432db4392950'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0xef84fc6cad71e81423b56a1f8fce50ae13d7f961'
  is: true
  says: The deployer holds the NFT's pauser role
  for:
  - evidence-2
  - notes
- id: pauser-live
  nonce: '0xef84fc6cad71e81423b56a1f8fce50ae13d7f961'
  min: 1
  says: The pauser's account has sent transactions, so it can act
  for:
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT paused, factory mint reverts 'Pausable: paused' (past onlyRole MINTER, so the factory holds it); live pauser can unpause (line 104); grantRole present"
  claims: "e6c46000ce417a5c3a9c83ec58cfe9371cbca921752022e09d9511fa026de37d"
related: []
---

## What happens

This contract checks an ECDSA signature of a holder of its signing role in redeem, then mints on its NFT, but the NFT is paused, so every redeem reverts. Its pauser can unpause it; then a signer with real code breaks redeems. EIP-7702 delegations still work. grantRole changes who may sign.

## Evidence

- [redeem](https://etherscan.io/address/0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c#code) recovers the signature with ECDSA, accepts only a holder of its signing role, then mints on the NFT, which refuses mints while paused.
- [unpause](https://etherscan.io/address/0xb3ce7c6abf0801de81437cb94c1c8c84ea54346c#code) reopens the NFT; its pauser [0xef84…f961](https://etherscan.io/address/0xef84fc6cad71e81423b56a1f8fce50ae13d7f961), an account without code that has sent transactions, can call it.
- At the block the [NFT](https://etherscan.io/address/0x40db51f56eede0f2aaccd03bebe5432db4392950) is paused, and a mint the factory sends reverts "Pausable: paused".

## Reviewer notes

### Mechanism

redeem (contracts/CAIGVoucheredMintingFactory.sol, line 98) recovers a signer on line 101 and tests it on line 104 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: redeem (CAIGVoucheredMintingFactory.sol:111) mints on nftAddress() 0x40db51f56eede0f2aaccd03bebe5432db4392950, whose _beforeTokenTransfer is whenNotPaused (ChampionsAscensionImperialGallery.sol:120); the NFT is paused at the block and a mint sent from the factory reverts "Pausable: paused", so every redeem reverts. The pauser 0xef84fc6cad71e81423b56a1f8fce50ae13d7f961 (also the latest signer on record), an account without code that has sent transactions, can unpause (line 104). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the NFT paused under the factory's signed redeem and how its pauser can unpause it; migration notice and rating stand.
