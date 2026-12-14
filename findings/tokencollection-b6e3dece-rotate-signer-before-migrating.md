---
id: tokencollection-b6e3dece-rotate-signer-before-migrating
format: 2
title: NFT redemptions stop if the collection owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can transfer ownership to a signing key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6e3dece6f6731d1d8c44daea8ad5903959d7f56'
  name: TokenCollection
  code: verified
  code_url: https://etherscan.io/address/0x8e513991f53b423c01107cfaec8da4b5a91df2cb#code
  proxy_of: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  copies: 194
  family: 59d12741b310fd3156a5f248bb6512d1
  upgradeable: 'no'
  admin: '0x9103ccae97659f4d959a4b478957566ffa4427d3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that can sign before the owner's account takes real code; an EIP-7702 delegation
  is fine.
evidence_level: source
checks:
- id: recover
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  lines:
  - 67
  - 72
  has: .recover(signature) == owner(),
  says: the signature over the redeemable id and nonce must recover to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 102
  - 106
  has: (address recovered, RecoverError error) = tryRecover(hash, signature); _throwError(error);
  says: the ECDSA library's recover reverts on a failed recovery
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector, plain or shifted
  for:
  - evidence-1
  - what
- id: erc721
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  lines:
  - 12
  - 15
  has: ERC721URIStorageUpgradeable,
  says: the contract is an ERC-721 NFT collection
  for:
  - what
- id: mintto
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  line: 219
  has: _mint(_msgSender(), redeemable.tokenURI);
  says: a redeem mints tokens to the buyer
  for:
  - what
- id: redeem1
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  lines:
  - 140
  - 144
  has: public payable onlyRedeemable(redeemableId, numberOfTokens, signature) {
  says: the buyer's paid redeem runs the signature check
  for:
  - what
- id: redeem2
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  lines:
  - 151
  - 156
  has: public payable onlyRedeemable(redeemableId, numberOfTokens, signature) {
  says: the allow-listed redeem runs the same signature check
  for:
  - what
- id: active
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  line: 52
  has: 'require(redeemable.active, "Not valid: 1");'
  says: a redeem needs an active redeemable
  for:
  - what
- id: create
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  lines:
  - 92
  - 98
  has: ) public onlyOwner {
  says: only the owner creates redeemables
  for:
  - evidence-2
  - what
- id: ownermint
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/TokenCollection.sol
  line: 88
  has: function mint(address to, string memory uri) public onlyOwner {
  says: the free mint is the owner's alone
  for:
  - notes
- id: transfer
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 67
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner replaces itself by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw0
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/BaseCollection.sol
  line: 44
  has: function withdraw() external {
  says: withdraw has no access check
  for:
  - notes
- id: withdraw
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: contracts/BaseCollection.sol
  lines:
  - 44
  - 51
  has: AddressUpgradeable.sendValue(payable(_treasury), balance.sub(fees));
  says: withdraw sends the ETH to the fee receiver and the treasury, with no signature
  for:
  - notes
- id: owner
  call: '0xb6e3dece6f6731d1d8c44daea8ad5903959d7f56'
  fn: owner()(address)
  is: '0x9103ccae97659f4d959a4b478957566ffa4427d3'
  says: the owner whose signature redeems need, and who can rotate or create redeemables
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x9103ccae97659f4d959a4b478957566ffa4427d3'
  is: empty
  says: the owner is an account without code, so it can sign today
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x9103ccae97659f4d959a4b478957566ffa4427d3'
  says: the owner key has sent 121 transactions
  is: 121
  for:
  - evidence-2
- id: count
  call: '0xb6e3dece6f6731d1d8c44daea8ad5903959d7f56'
  fn: totalRedeemables()(uint256)
  is: 0
  says: no redeemable has been created at this address
  for:
  - evidence-2
  - what
- id: whose
  source: '0x8e513991f53b423c01107cfaec8da4b5a91df2cb'
  file: TokenCollection.sol
  lines:
  - 219
  - 219
  has: _mint(_msgSender(), redeemable.tokenURI);
  says: the redeem mints to the buyer who paid, so the sale is the buyers'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6e3dece, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TokenCollection clone: redeem accepts only a signature recovering to owner(), a key with no code
    and 121 transactions, who can transfer ownership; no ERC-1271 selector in the implementation: PQ-17 INFORMATIONAL.
    Dormant at block 26438999: totalRedeemables() is 0 and the owner can create one. whose left empty. Refuter agreed;
    card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyRedeemable (TokenCollection.sol:67-72) requires recover(signature)==owner(), no 1271 selector; transferOwnership is onlyOwner direct; totalRedeemables()=0 shows path dormant"
  claims: "77459429d1e4f0d81dcd8d3595524e95b2f2f55279a4ac278ac23e42dd3eadd6"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the redeem mints to the buyer who paid, so the sale is the buyers', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "b48fde3c5f404e93fa41362b5c0f5dc899b189f396c1ee139bff1f439c7c1870"
related: []
---

## What happens

Buyers mint from this NFT collection's redeemables with a signature that recovers to its owner. If the owner's account takes real code, every redeem fails until ownership moves; an EIP-7702 delegation keeps working. No redeemable exists yet, so the path is dormant until the owner creates one.

## Evidence

- [redeem](https://etherscan.io/address/0x8e513991f53b423c01107cfaec8da4b5a91df2cb#code) needs an ECDSA signature that recovers to owner(); the code has no ERC-1271 call.
- The [owner](https://etherscan.io/address/0x9103ccae97659f4d959a4b478957566ffa4427d3), a plain key, can transfer ownership and create redeemables; none exists at the block.

## Reviewer notes

### Mechanism

Both redeem functions (TokenCollection.sol lines 140-169) run the onlyRedeemable modifier (lines 46-74). It requires an active redeemable (line 52) and that the ECDSA signature over redeemableId plus the redeemable's nonce recovers to owner() (lines 67-72); the ECDSA library's recover reverts on a failed recovery (lines 102-106). _redeem mints to the buyer (line 219). The owner is replaced by transferOwnership (OwnableUpgradeable line 67, onlyOwner), a direct call that needs no signature, so an owner with real code can still rotate. createRedeemable (lines 92-98) is onlyOwner. Sales ETH leaves through withdraw (BaseCollection lines 44-51), which has no access check and no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 194 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the implementation's code has no ERC-1271 selector, in either form.
- Ruled out: a direct twin for buyers: mint (line 88) is onlyOwner, a free owner mint, a different act from a buyer's paid redeem.
- Ruled out: the sales ETH depending on the signature: withdraw (BaseCollection lines 44-51) sends it to the fee receiver and the treasury without one.
- Ruled out: not in use here: the address is a clone of the implementation, initialized with an owner (owner read), and is the address buyers call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the redeem line that mints to the buyer (task #2225).
