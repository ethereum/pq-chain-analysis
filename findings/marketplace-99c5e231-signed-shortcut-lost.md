---
id: marketplace-99c5e231-signed-shortcut-lost
format: 2
title: Uninitialized Marketplace anyone can set up keeps a signed offer path
status: confirmed
severity: INFORMATIONAL
justification: Only a buyer's signed offer stops when its account takes real code; a direct buy call still buys.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  name: Marketplace
  code: verified
  code_url: https://etherscan.io/address/0x99c5e231717899c7db41f5121d9047c29c82e2b7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell buyers whose accounts will take real code to buy directly; the marketplace itself needs no change.
evidence_level: source
checks:
- id: slot0-zero
  storage: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  slot: '0x0'
  is: '0x0'
  says: 'Initializable''s _initialized flag is zero: initialize has never run and the initializers are not locked'
  for:
  - what
- id: asset-zero
  call: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  fn: getAssetCollection()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the asset collection is unset
  for:
  - what
- id: fee-zero
  call: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  fn: getFeeManager()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the fee manager is unset
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: code
  code: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  is: contract
  bytes: 15054
  says: the address holds the 15,054-byte Marketplace code
  for:
  - what
- id: eip1967-zero
  storage: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the address is not itself a proxy: its EIP-1967 implementation slot is zero'
  for:
  - notes
- id: init-guard-source
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 84
  - 90
  has: (isTopLevelCall && _initialized < 1)
  says: the initializer modifier accepts a call while _initialized is below 1
  for:
  - what
- id: init-flag-set
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 90
  has: _initialized = 1;
  says: the initializer modifier sets the flag to 1 when initialize runs
  for:
  - notes
- id: init-source
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  lines:
  - 70
  - 85
  has: ) external initializer {
  says: initialize is external, guarded only by the initializer modifier, with no caller check
  for:
  - evidence-2
  - what
- id: init-sets
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  line: 80
  has: _assetCollection = IBaseAsset(assetCollection_);
  says: initialize sets the asset collection
  for:
  - what
- id: init-admin
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  line: 84
  has: _grantRole(DEFAULT_ADMIN_ROLE, _msgSender());
  says: initialize grants the caller the admin role
  for:
  - what
- id: init-open-guard
  call: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  data: '0x485cc95500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x63aaf066'
  says: initialize from an arbitrary account gets past the initializer guard and reverts on its argument
  for:
  - evidence-2
  - what
- id: init-open-succeeds
  call: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  data: '0x485cc955000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x6004357fffffffff00000000000000000000000000000000000000000000000000000000141560005260206000f3'
  is: 0x
  says: with interface-answering contracts, initialize from an arbitrary account succeeds
  for:
  - evidence-2
  - what
- id: offer-recovers
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  line: 195
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: offer recovers the offeror's ECDSA signature with the precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-compares
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  line: 196
  has: if (signer != offeror)
  says: offer requires the recovered address to equal offeror, else it reverts InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: offer-buyoffer
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  lines:
  - 460
  - 464
  has: fractionToBuy > _assetCollection.subBalanceOf(owner, mainId, subId)
  says: after the signature check, the offer path reads the asset collection balance, which reverts while the asset
    collection is unset
  for:
  - notes
- id: buy-direct
  source: '0x99c5e231717899c7db41f5121d9047c29c82e2b7'
  file: contracts/Marketplace/Marketplace.sol
  lines:
  - 216
  - 223
  has: _buy(mainId, subId, fractionToBuy, owner);
  says: buy lets a buyer act by a direct call without any signature
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-99c5e231, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the contract is not locked - Initializable slot 0 is 0 (not 255), there is no constructor
    or _disableInitializers, and initialize is external with no caller check; an arbitrary account can initialize
    it with interface-supporting contracts (eth_call of initialize succeeds), set the asset collection and fee manager
    and become admin, making the signed offer path reachable. Keep the row as a dormant PQ-19 notice that states
    it is uninitialized and anyone may call initialize, not a removal. (the card was edited after this answer)'
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Marketplace at this address is uninitialized (initializer flag zero, asset collection and
    fee manager unset) but not locked: initialize is external with only the initializer modifier and no constructor
    or _disableInitializers, so anyone can set the asset collection and become admin. Its offer path recovers the
    offeror''s ECDSA signature and requires it to equal the offeror, with no ERC-1271 path, while buy buys listed
    fractions by a direct call; a buyer whose account takes real code loses the signed offer and keeps buy: dormant
    migration notice, PQ-19, INFORMATIONAL (the study''s LOW is replaced). The first author drafted a removal; its
    refuter objected that the contract is not locked, and the objection holds, so I rewrote the draft as a finding
    on the refuter''s checks (initialize succeeds from an arbitrary account), review.submit accepted it, and the
    objection is resolved. The fix is a notice: buy directly once the account takes real code.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the Marketplace is uninitialized and not locked (initialize is external with only the initializer modifier, and an arbitrary account's call succeeds), offer recovers with ECDSA and requires the offeror, and buy is direct."
  claims: "4a38fc213d7cb201576e43db25088623f37f6c98f958c6dad8d298e493f51039"
related: []
---

## What happens

This Marketplace is uninitialized: the initializer flag is zero, its asset collection and fee manager unset. Anyone can call initialize to set the asset collection and become admin. offer recovers the offeror's ECDSA signature and requires it to equal the offeror; buy is direct.

## Evidence

- [offer](https://etherscan.io/address/0x99c5e231717899c7db41f5121d9047c29c82e2b7#code) recovers the offeror's ECDSA signature and requires it to equal the offeror; the code never asks the offeror's account.
- [initialize](https://etherscan.io/address/0x99c5e231717899c7db41f5121d9047c29c82e2b7#code) is external with only the initializer modifier; an arbitrary account gets past the guard and sets the asset collection.
- [buy](https://etherscan.io/address/0x99c5e231717899c7db41f5121d9047c29c82e2b7#code) buys by a direct call with no signature.

## Reviewer notes

### Mechanism

The Marketplace at this address is uninitialized: storage slot 0 (Initializable _initialized) is 0, getAssetCollection() and getFeeManager() return address(0), and it holds no ETH. initialize (Marketplace.sol lines 70-85) is external and guarded only by the initializer modifier; with contracts that answer its interface checks, a call from an arbitrary account succeeds, sets _assetCollection (line 80) and grants the caller DEFAULT_ADMIN_ROLE (line 84). offer (lines 156-206) takes the seller as msg.sender and the offeror's ECDSA signature, recovers the signer (line 195) and requires it to equal offeror (line 196); after the check it calls _buyOffer, which reads the asset collection balance (line 461). buy (lines 216-223) calls _buy for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for an offeror whose account has real code, so that buyer's signed offer is refused; a direct buy call stays open. The contract is not a proxy (its EIP-1967 implementation slot is zero) and its own code is 15,054 bytes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: offer compares ECDSA.recover's answer with offeror directly and the code has no isValidSignature branch.
- Ruled out: a locked initializer: slot 0 is 0, not 255, and there is no constructor or _disableInitializers in the contract.
- Ruled out: a fixed gas amount on the recovery: the source calls the ecrecover builtin, which gets all remaining gas.
- Ruled out: a signature another party holds and the contract checks later: offer recovers and uses the signature in the same call.
- Ruled out: an unused implementation behind a proxy: the address is not a proxy and no proxy is listed for its code; it can be set up at its own address by anyone.
- Ruled out: a direct path that is missing: buy and batchBuy buy listed fractions for msg.sender with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
