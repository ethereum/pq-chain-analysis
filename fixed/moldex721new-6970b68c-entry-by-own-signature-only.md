---
id: moldex721new-6970b68c-entry-by-own-signature-only
format: 2
title: Moldex users can no longer trade once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  name: Moldex721New
  code: verified
  code_url: https://etherscan.io/address/0x135ebd79d9ba4ca5118f91169069f8447caa21e4#code
  proxy_of: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9ab71354d6e449d17cd290f7bb326ce4fb33c791'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Upgrade trade to ask signers with real code through ERC-1271, or tell users to finish trades before they
  migrate.
evidence_level: source
checks:
- id: gate
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  lines:
  - 92
  - 99
  has: external onlyAdmin
  says: trade can be sent by the owner or an admin
  for:
  - evidence-2
  - justification
  - what
- id: admin
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  line: 49
  has: if(msg.sender != owner && !admins[msg.sender]) revert();
  says: onlyAdmin refuses a caller that is neither the owner nor an admin
  for:
  - evidence-2
  - justification
  - what
- id: seller
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  line: 137
  has: v[0], rs[0], rs[1]) == tradeAddresses[2]);
  says: the first recovered address must equal the NFT owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: receiver
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  line: 138
  has: v[1], rs[2], rs[3]) == tradeAddresses[3]);
  says: the second recovered address must equal the receiver, who pays the tokens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  line: 142
  has: transferFrom(tradeAddresses[3], tradeAddresses[2], tradeAmount)
  says: the tokens go from the receiver's wallet to the NFT owner's
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nft
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  line: 145
  has: ERC721(tradeAddresses[0]).transferFrom(tradeAddresses[2], tradeAddresses[3], tradeValues[0]);
  says: the NFT goes from its owner's wallet to the receiver's
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: open
  call: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  fn: trade(uint256[2],address[4],uint8[2],bytes32[4])(bool)
  args:
  - - 0
    - 0
  - - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0x4a26938759ebbf1139bf264459cb69b7ab5e0eb9'
    - '0xe5123c98133068ddcd9286738f1f7fb331927e8e'
  - - 28
    - 28
  - - '0xc401fd5107f444cb440429ada183718ea1b399f62a473de985eb6778d47cd5a4'
    - '0x04f71e925c5ba5b9d1ed817343e867707ce65aaa01900ac4a63539670d57af97'
    - '0x734380c8c16942a46f088ec964b33cb23d20921d2eff13b49a003c73d5901720'
    - '0x5892379be567dc7dc6a730cc81a2b4c5cae80c822478159d114c283a01d7a83e'
  from: '0x3f50f35e6d3a1de2f8d7ebbce56e7da8ae4ccf31'
  is: false
  says: a zero-amount trade sent by the owner with two test signatures passes (the function sets no return value,
    so false)
  for:
  - what
- id: stranger
  call: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  fn: trade(uint256[2],address[4],uint8[2],bytes32[4])(bool)
  args:
  - - 0
    - 0
  - - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
    - '0x4a26938759ebbf1139bf264459cb69b7ab5e0eb9'
    - '0xe5123c98133068ddcd9286738f1f7fb331927e8e'
  - - 28
    - 28
  - - '0xc401fd5107f444cb440429ada183718ea1b399f62a473de985eb6778d47cd5a4'
    - '0x04f71e925c5ba5b9d1ed817343e867707ce65aaa01900ac4a63539670d57af97'
    - '0x734380c8c16942a46f088ec964b33cb23d20921d2eff13b49a003c73d5901720'
    - '0x5892379be567dc7dc6a730cc81a2b4c5cae80c822478159d114c283a01d7a83e'
  from: '0x4a26938759ebbf1139bf264459cb69b7ab5e0eb9'
  reverts: true
  says: the same trade sent by the signing user itself reverts
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  fn: owner()(address)
  args: []
  is: '0x3f50f35e6d3a1de2f8d7ebbce56e7da8ae4ccf31'
  says: the owner of the exchange at the block
  for:
  - notes
- id: ownercode
  code: '0x3f50f35e6d3a1de2f8d7ebbce56e7da8ae4ccf31'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: upgrade
  source: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  file: OwnedUpgradeabilityProxy.sol
  lines:
  - 72
  - 74
  has: function upgradeTo(address implementation) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - action
  - upgradeable
- id: powner
  call: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  fn: proxyOwner()(address)
  args: []
  is: '0x9ab71354d6e449d17cd290f7bb326ce4fb33c791'
  says: the proxy owner at the block
  for:
  - action
  - admin
  - upgradeable
- id: pownercode
  code: '0x9ab71354d6e449d17cd290f7bb326ce4fb33c791'
  is: empty
  says: the proxy owner is an account without code, not a zero address
  for:
  - action
  - upgradeable
- id: fee
  source: '0x135ebd79d9ba4ca5118f91169069f8447caa21e4'
  file: Moldex721New.sol
  line: 143
  has: transferFrom(tradeAddresses[3], feeAccount,feeAmount)
  says: a trade sends 5% of the tokens to feeAccount, the owner
  for:
  - evidence-3
  - justification

- id: last-trade
  tx: '0xf8850d091e22c47570fcd69c4df5cf5a55de14162309ded0c1b9b64502f70928'
  to: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  ok: true
  says: a trade sent in block 8,268,378 (August 2019), the last recovery the census lists
  for:
  - what
- id: nonce-then
  nonce: '0x582110dc6bbbbdb7b728fa0e86d80d8e6bbaca7a'
  is: 50
  at: 8268378
  says: the admin that sent that trade had sent 50 transactions by the end of that block
  for:
  - notes
- id: nonce-now
  nonce: '0x582110dc6bbbbdb7b728fa0e86d80d8e6bbaca7a'
  is: 50
  says: that admin has sent nothing since
  for:
  - what
- id: owner-nonce-then
  nonce: '0x3f50f35e6d3a1de2f8d7ebbce56e7da8ae4ccf31'
  is: 4
  at: 8268378
  says: the owner had sent 4 transactions by that block
  for:
  - notes
- id: owner-nonce-now
  nonce: '0x3f50f35e6d3a1de2f8d7ebbce56e7da8ae4ccf31'
  is: 4
  says: the owner has sent nothing since
  for:
  - what
- id: fee-account
  call: '0x6970b68c183a8abcec65a1f857c3c7a02f0e8ca9'
  fn: feeAccount()(address)
  is: '0x3f50f35e6d3a1de2f8d7ebbce56e7da8ae4ccf31'
  says: feeAccount is 0x3f50..., the owner
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6970b68c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks as if the exchange were running. It should say trading is open but dormant:
    the last trade the census lists is from August 2019, and neither the admin that sent it nor the owner has sent
    a transaction since. ''Its owner'' should also read ''the exchange''s owner'', since the NFT has an owner too.;
    evidence-3: trade does not move all the tokens between the users'' wallets; 5% goes from the receiver to the
    exchange''s fee account. Say so. (the card was edited after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Moldex721New (proxy): only the owner or an admin sends trade, which recovers both users'' signatures.
    PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). Corrections by the reader on the
    refuter''s two objections: the card says trading is open but dormant, and the evidence says 5% of the tokens
    go to a fee account.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Moldex721New (proxy): only the owner or an admin sends trade, which recovers both users' signatures. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (l"
  claims: "e77d6e540fe339b3c50d2a497cff1c8ef3614d4ddd23e15c67d9ba09bb50acb2"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner or admin sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or admin earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "72206d817d4d8d6337393441aa90acd349fa3f8867c4b853d690538e7451cec9"

related: []
---

## What happens

Moldex swaps one user's NFT for another's tokens in a call only the owner or an admin can send; open but dormant. Each recovered address must equal that user, and 5% of the tokens goes to feeAccount, the owner, so the owner or admin can call the users' wallets first.

## Evidence

- [trade](https://etherscan.io/address/0x135ebd79d9ba4ca5118f91169069f8447caa21e4#code) requires the recovered addresses to equal the NFT's owner and its receiver.
- [onlyAdmin](https://etherscan.io/address/0x135ebd79d9ba4ca5118f91169069f8447caa21e4#code) refuses a caller that is neither the owner nor an admin.
- [trade](https://etherscan.io/address/0x135ebd79d9ba4ca5118f91169069f8447caa21e4#code) moves the NFT and 95% of the tokens between the users' wallets, and 5% to a fee account.

## Reviewer notes

### Mechanism

The address is a ZeppelinOS-style proxy; its implementation is Moldex721New. trade (lines 92-147) is external onlyAdmin. It hashes the order (proxy, NFT, NFT owner, token id, payment token, amount) and then that hash with the receiver. Line 137 requires ecrecover over the first to equal tradeAddresses[2], the NFT owner; line 138 requires ecrecover over the second to equal tradeAddresses[3], the receiver who pays. Then transferFrom moves 95% of the amount to the NFT owner, 5% to feeAccount, and the NFT to the receiver. Once either user's account has real code, its recovery returns nothing and the call reverts before any transfer. An EIP-7702 delegation still recovers. The owner or admin sends the trade and its side earns the 5% fee paid to feeAccount, the owner. Path at the block: open. There is no pause; the owner is an account without code and is itself an admin; a read-only call from it with two throwaway signers and zero amounts passes, and the same call from another address reverts. The proxy owner, also an account without code, can upgrade the implementation. It is dormant: the last trade the census lists is in block 8,268,378, and neither the admin that sent it nor the owner has sent a transaction since. setAdmin emits no event, so other admins cannot be ruled out. The owner or an admin sends the call and its side earns 5% of the tokens (the feeAccount that receives 5% is the owner (checks fee-account, fee)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path or a code-size branch: trade calls ecrecover directly for both users (lines 137-138).
- Ruled out: A direct call by a user: the functions are initialize, setOwner, setAdmin, trade and getters; trade is the one that swaps, and it refuses a caller that is neither owner nor admin. The owner could make a user an admin with setAdmin, which is the owner's act.
- Ruled out: A closed path: no pause or expiry in the code, and the read-only trade from the owner passes at the block.
- Ruled out: Funds locked here: trade moves assets between users' wallets by transferFrom, and the source has no deposit function.
- Ruled out: A stored or fixed signer key: both recovered addresses are compared with users named in the call.
- Ruled out: A fixed gas amount: the source calls ecrecover with no gas figure.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
