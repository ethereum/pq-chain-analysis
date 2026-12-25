---
id: nafter-c1db9e63-signed-shortcut-lost
format: 2
title: Nafter creators whose accounts take real code lose signed lazy minting
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a creator with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  name: Nafter
  code: verified
  code_url: https://etherscan.io/address/0x2752915cd243781b8e4f47173da4a50704016cde#code
  proxy_of: '0x2752915cd243781b8e4f47173da4a50704016cde'
  copies: 1
  upgradeable: 'yes'
  admin: '0x17b10fa933b7cea390a3df5e4aa88de887fd41e0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell creators to mint and list with addNewTokenAndSetThePriceWithId before moving their accounts to real
  code.
evidence_level: source
checks:
- id: verify-recover
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: Nafter.sol
  line: 602
  has: ECDSAUpgradeable.recover(
  says: verify recovers the signer from the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: verify-compare
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: Nafter.sol
  line: 616
  has: ) == _creator,
  says: the recovered address must equal the creator named in the call
  for:
  - evidence-1
  - justification
  - what
- id: verify-revert
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: Nafter.sol
  line: 617
  has: '"Invalid signature"'
  says: a different signer reverts the call
  for:
  - what
- id: hash
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: Nafter.sol
  lines:
  - 733
  - 752
  has: _hashTypedDataV4(
  says: the signed digest is EIP-712 typed data over the token fields
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2752915cd243781b8e4f47173da4a50704016cde'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode has no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x2752915cd243781b8e4f47173da4a50704016cde'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: ecdsa-zero
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: ECDSAUpgradeable.sol
  lines:
  - 170
  - 173
  has: if (signer == address(0)) {
  says: an empty ecrecover result is rejected as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: ECDSAUpgradeable.sol
  lines:
  - 23
  - 24
  has: 'revert("ECDSA: invalid signature");'
  says: 'the invalid-signature path reverts with ECDSA: invalid signature'
  for:
  - what
- id: direct-mint
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: Nafter.sol
  lines:
  - 478
  - 502
  has: function addNewTokenAndSetThePriceWithId(
  says: addNewTokenAndSetThePriceWithId is public and takes no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-putonsale
  source: '0x2752915cd243781b8e4f47173da4a50704016cde'
  file: Nafter.sol
  line: 499
  has: _putOnSale(msg.sender, _priceType, _price, _startTime, _endTime, tokenId, _paymentMode);
  says: the caller's token is put on sale by the direct mint
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-call-ok
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: addNewTokenAndSetThePriceWithId(uint256,bool,uint256,uint8,uint8,uint256,uint256,uint256,uint8)()
  args:
  - 10
  - true
  - 0
  - 0
  - 5
  - 0
  - 0
  - 999994
  - 0
  from: '0x000000000000000000000000000000000000beef'
  is: []
  says: a code-less caller mints and lists token 999994 directly
  for:
  - evidence-3
  - what
- id: verify-ok
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: verify(address,uint256,bool,uint256,uint8,uint8,uint256,uint256,uint256,uint8,bytes)()
  args:
  - '0x7e90e6BEeaE57eEBF30BeAF76760455799242c3C'
  - 10
  - true
  - 0
  - 0
  - 5
  - 0
  - 0
  - 999995
  - 0
  - '0xaaf3da893f74e58c630109dd1fb30c5876d3925c8891bc6736d47364e05ea14e7b7c7f552ad36dcebe2016e1e00e9c75e088b37aa1d0b0ae8eb8331199dc53fc1c'
  from: '0x000000000000000000000000000000000000beef'
  is: []
  says: a valid EOA voucher passes verify for an unused token id
  for:
  - notes
- id: verify-bad
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: verify(address,uint256,bool,uint256,uint8,uint8,uint256,uint256,uint256,uint8,bytes)()
  args:
  - '0x7e90e6BEeaE57eEBF30BeAF76760455799242c3C'
  - 10
  - true
  - 0
  - 0
  - 5
  - 0
  - 0
  - 999994
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers nothing reverts verify
  for:
  - what
- id: mkt-nafter
  call: '0xe4019ee7b66ff089aa6c64a8c45b9a5590f827b5'
  fn: nafter()(address)
  is: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  says: the marketplace's nafter variable is this contract
  for:
  - evidence-2
  - what
- id: minter-role
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xe4019ee7b66ff089aa6c64a8c45b9a5590f827b5'
  is: true
  says: the marketplace holds MINTER_ROLE on this contract
  for:
  - evidence-2
- id: mkt-sel
  selector: '0x4267db12fdee465e6b35e004c5d06bd7b49b3e20'
  fn: verify(address,uint256,bool,uint256,uint8,uint8,uint256,uint256,uint256,uint8,bytes)
  says: the marketplace implementation holds the selector of verify
  for:
  - evidence-2
  - what
- id: mkt-ok
  call: '0xe4019ee7b66ff089aa6c64a8c45b9a5590f827b5'
  fn: lazyMintingBuy(uint256,bool,uint256,uint8,uint256,uint8,bytes,address)()
  args:
  - 10
  - true
  - 0
  - 5
  - 999995
  - 0
  - '0xaaf3da893f74e58c630109dd1fb30c5876d3925c8891bc6736d47364e05ea14e7b7c7f552ad36dcebe2016e1e00e9c75e088b37aa1d0b0ae8eb8331199dc53fc1c'
  - '0x7e90e6BEeaE57eEBF30BeAF76760455799242c3C'
  from: '0x000000000000000000000000000000000000beef'
  is: []
  says: a valid voucher mints through lazyMintingBuy
  for:
  - evidence-2
  - what
- id: mkt-bad
  call: '0xe4019ee7b66ff089aa6c64a8c45b9a5590f827b5'
  fn: lazyMintingBuy(uint256,bool,uint256,uint8,uint256,uint8,bytes,address)()
  args:
  - 10
  - true
  - 0
  - 5
  - 999994
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  - '0x7e90e6BEeaE57eEBF30BeAF76760455799242c3C'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSA: invalid signature'
  says: lazyMintingBuy with a signature that recovers nothing reverts
  for:
  - evidence-2
  - what
- id: mkt-bid-bad
  call: '0xe4019ee7b66ff089aa6c64a8c45b9a5590f827b5'
  fn: lazyMintingBid(uint256,uint256,uint8,uint8,uint256,uint256,uint256,uint8,bytes,address,uint256)()
  args:
  - 10
  - 0
  - 2
  - 5
  - 0
  - 0
  - 999993
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  - '0x7e90e6BEeaE57eEBF30BeAF76760455799242c3C'
  - 0
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSA: invalid signature'
  says: lazyMintingBid also reaches the same ECDSA check
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: impl-slot
  storage: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002752915cd243781b8e4f47173da4a50704016cde'
  says: the proxy's EIP-1967 implementation is 0x2752915c
  for:
  - notes
- id: admin-slot
  storage: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000017b10fa933b7cea390a3df5e4aa88de887fd41e0'
  says: the proxy's EIP-1967 admin is 0x17b10fa9
  for:
  - notes
- id: admin-owner
  call: '0x17b10fa933b7cea390a3df5e4aa88de887fd41e0'
  fn: owner()(address)
  is: '0xFD69eEDDbDBd0BaB427ea290eD206F1e1bB746F9'
  says: the ProxyAdmin is owned by the Nafter owner
  for:
  - notes
- id: owner
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: owner()(address)
  is: '0xFD69eEDDbDBd0BaB427ea290eD206F1e1bB746F9'
  says: the contract owner is 0xFD69eEDD
  for:
  - notes
- id: token-count
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: getTokenIdsLength()(uint256)
  is: 27
  says: 27 token ids exist at the block
  for:
  - notes
- id: avail
  call: '0xc1db9e63c7c4a1c8fc8c65ae31afb5df6cd655b1'
  fn: tokenIdsAvailable(uint256)(bool)
  args:
  - 999999
  is: false
  says: token id 999999 is unused and available
  for:
  - notes
- id: mkt-src-buy
  source: '0x4267db12fdee465e6b35e004c5d06bd7b49b3e20'
  file: NafterMarketAuction.sol
  lines:
  - 659
  - 681
  has: nafter.verify(
  says: lazyMintingBuy calls nafter.verify before any call to the creator
  for:
  - justification
  - what
- id: mkt-src-bid
  source: '0x4267db12fdee465e6b35e004c5d06bd7b49b3e20'
  file: NafterMarketAuction.sol
  lines:
  - 590
  - 618
  has: nafter.verify(
  says: lazyMintingBid calls nafter.verify before any call to the creator
  for:
  - justification
  - what
- id: mkt-buy-payable
  source: '0x4267db12fdee465e6b35e004c5d06bd7b49b3e20'
  file: NafterMarketAuction.sol
  lines:
  - 659
  - 669
  has: ) external payable {
  says: lazyMintingBuy is open to any caller, so the buyer sends it
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns the address for real code only where the signer's own code has run first to
    vouch
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c1db9e63, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is marked Fixed by vouch, but the card has no unfixed; the buyer sends lazyMintingBuy/Bid
    and the marketplace calls nafter.verify (NafterMarketAuction.sol 669, 606) before any call to the creator''s
    account, so the signer''s code cannot run first to vouch; the card should state unfixed: no-vouch (not third-party:
    the creator, the signer, loses the signed path) and say in What happens why a vouch does not help. (the card
    was edited after this answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nafter proxy (verified implementation 0x2752915c, upgradeable via ProxyAdmin 0x17b10fa9 owned by
    0xFD69eEDD): verify (Nafter.sol 587-619) recovers the EIP-712 digest over the token fields with ECDSAUpgradeable.recover
    (line 602) and requires it to equal _creator (line 616); an empty recovery reverts ECDSA: invalid signature.
    The marketplace 0xe4019ee7 (implementation 0x4267db12) has MINTER_ROLE and calls nafter.verify in lazyMintingBuy
    and lazyMintingBid before any call to the creator''s account. A creator whose account takes real code loses
    the signed lazy-minting path; the buyer sends the call and the marketplace checks verify first, so the creator''s
    code cannot run first to vouch (unfixed: no-vouch). Direct mint and list through addNewTokenAndSetThePriceWithId
    (lines 478-502) stay open; an EIP-7702 delegation still recovers; no ERC-1271 selector. PQ-19 INFORMATIONAL,
    impact liveness, confirmed (source). 27 token ids exist, the proxy is initialized and in use. Refuter objected
    that the PQ-19 card lacked unfixed: reader agreed, added unfixed: no-vouch and the vouch sentence to What happens,
    justification, mechanism and ruled_out with the refuter''s source checks (NafterMarketAuction.sol 659-681, 590-618),
    resubmitted ACCEPTED; card checked and accepted.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: verify recovers the EIP-712 digest and compares it with _creator, the marketplace calls verify in lazyMintingBuy/Bid before any creator call, and the direct mint/list stays open."
  claims: "6f4e59543b6a83d8610e45307579461ae53dbda6f23578668c27f17f695efc62"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the purchase when the creator's signature fails, so it calls the creator's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the purchase if the creator's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "d90b468934a571e2eada88b0af1f4a293621b75b29f5257a764be2e2a967e103"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify-recover and verify-compare show the buyer redeems the creator's voucher and loses the purchase when the signature fails: covered"
  claims: "d90b468934a571e2eada88b0af1f4a293621b75b29f5257a764be2e2a967e103"
related: []
---

## What happens

Creators sign a voucher that the marketplace checks with ECDSA when a buyer redeems it. Creators can also mint and list directly. The buyer sends the call and loses the purchase if that signature fails, so it can call the creator's wallet first, which vouches.

## Evidence

- Nafter's [verify](https://etherscan.io/address/0x2752915cd243781b8e4f47173da4a50704016cde#code) recovers the EIP-712 digest with ECDSA, requires the signer to equal the creator named in the call, and never asks the account for an ERC-1271 signature.
- The [marketplace](https://etherscan.io/address/0xe4019ee7b66ff089aa6c64a8c45b9a5590f827b5#code) calls verify in lazyMintingBuy and lazyMintingBid: a valid voucher mints, while a signature that recovers nothing reverts.
- The creator can still mint and list directly with [addNewTokenAndSetThePriceWithId](https://etherscan.io/address/0x2752915cd243781b8e4f47173da4a50704016cde#code), with no signature.

## Reviewer notes

### Mechanism

Nafter's verify (Nafter.sol lines 587-619) requires the token id to be unused and calls ECDSAUpgradeable.recover on _hash(...), an EIP-712 digest over the token fields (lines 721-753), then requires the recovered address to equal the _creator argument (line 616); a different signer reverts "Invalid signature" and an empty recovery reverts "ECDSA: invalid signature" (ECDSAUpgradeable lines 23-24, 170-173). The marketplace 0xe4019ee7 (implementation 0x4267db12) has nafter() = this proxy and MINTER_ROLE on it; lazyMintingBuy and lazyMintingBid call verify, then addNewTokenAndSetThePriceWithIdAndMinter to mint to the creator. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so verify reverts and the buyer's lazy mint fails. The creator can mint and list without a signature through the public addNewTokenAndSetThePriceWithId (lines 478-502), which uses msg.sender as creator and minter and calls _putOnSale. No ERC-1271 path exists in the implementation. The proxy runs the verified implementation 0x2752915c; its EIP-1967 admin is the ProxyAdmin 0x17b10fa9, owned by 0xFD69eEDD, which could upgrade it. The buyer sends the call and loses the purchase when the creator's signature fails, so it can call the creator's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation bytecode; verify only recovers ECDSA.
- Ruled out: Direct path missing: addNewTokenAndSetThePriceWithId is public and succeeds from a code-less caller in a simulated read.
- Ruled out: Copies: the dossier lists no copies; this row's address is the proxy in use. Other addresses are not judged here.
- Ruled out: Marketplace source: the marketplace is a separate contract (proxy 0xe4019ee7, implementation 0x4267db12); the signature check runs in this contract's verify.
- Ruled out: Test keys with EIP-7702 delegations were not used as code-less creators; the simulated creator account has no code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
