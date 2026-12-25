---
id: versaillesheroesctrl-09f63709-entry-by-own-signature-only
format: 2
title: Hero sellers lose sales if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  name: VersaillesHeroesCtrl
  code: verified
  code_url: https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4931018ca898f2c990323c56c543cb661a08a238'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish their sales before their account takes real code; the buyer sends buyHero.
evidence_level: source
checks:
- id: buyhero
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 288
  - 294
  has: function buyHero(uint256 _tokenId, address _paymentToken, uint256 _price, uint256 _fee,address _seller,
  says: buyHero is the external sale entry point
  for:
  - evidence-1
  - what
- id: buy
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: VersaillesHeroesCtrl.sol
  line: 256
  has: checkSigner(hash, _rsv, _seller);
  says: buy checks the seller's signature with checkSigner
  for:
  - evidence-1
  - what
- id: check
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 102
  - 106
  has: address signerTemp = _hash.toEthSignedMessageHash().recover(_rsv);
  says: checkSigner recovers the signer with ECDSA
  for:
  - evidence-2
- id: rec
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - what
- id: cmp
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: VersaillesHeroesCtrl.sol
  line: 106
  has: require(signerTemp == _signer, "signer not match");
  says: the recovered signer must equal the named seller
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: neq
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: VersaillesHeroesCtrl.sol
  line: 253
  has: require(_seller != msg.sender, "buy self" );
  says: the seller must differ from the buyer who calls
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nft
  source: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  file: VersaillesHeroesCtrl.sol
  line: 271
  has: NFT(_nftToken).transferFrom(_seller, msg.sender, _tokenId);
  says: buy transfers the NFT from the seller to the buyer
  for:
  - evidence-3
  - what
- id: paused
  call: '0x09f637097c211fe86988ce2b35a0dff9ce9847f5'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-09f63709, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: VersaillesHeroesCtrl, verified source: sellers sign listings; buyHero checks _seller with checkSigner
    (ecrecover) and requires _seller != msg.sender; the buyer sends and the NFT stays in the seller''s wallet. PQ-21
    INFORMATIONAL, impact liveness, unfixed no-vouch: the buyer sends buyHero, so a seller whose account takes real
    code cannot vouch and the sale fails. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyHero recovers the seller with ecrecover and requires _seller != msg.sender; the buyer sends; checks pass."
  claims: "1f4a8366d06a29bf78c722fbb5df72f7e6f9e2c8609af2570b7e4da82793a3ad"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the purchase when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the purchase if the seller's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "b518d214c39052e27a33b0f75869eba6b246290abf5e116aedfd31b5fc08f942"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: check and cmp show the buyer sends buyHero and loses the purchase when the seller's signature fails, so it calls that wallet first: covered"
  claims: "b518d214c39052e27a33b0f75869eba6b246290abf5e116aedfd31b5fc08f942"
related: []
---

## What happens

Sellers sign listings that a buyer fills through buyHero, which must recover the seller with ECDSA. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [buyHero](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) calls buy, which checks the seller's signature through checkSigner and rejects a seller who is the caller.
- [checkSigner](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) recovers the signer with ECDSA and requires it to equal the named seller.
- [buy](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) transfers the NFT from the seller to the buyer; the contract is not paused at the block.

## Reviewer notes

### Mechanism

buyHero is external nonReentrant whenNotPaused and calls buy. buy requires the expiration to be at or after the block timestamp, a fee between zero and the price, and _seller != msg.sender; it hashes the order, calls checkSigner(hash, rsv, _seller) which records hashHistory[hash] and requires _hash.toEthSignedMessageHash().recover(rsv) == _seller (ECDSA.recover calls ecrecover), pays fundAddress and _seller, and transfers the NFT from _seller to msg.sender. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches. At the block the contract is not paused and signer is 0xE3a0a514114B2955b747Cc521E406E2c0414aF22.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: checkSigner calls ECDSA.recover, which calls ecrecover directly.
- Ruled out: A direct sale by the seller: none; buyHero requires the seller's signature and rejects _seller == msg.sender.
- Ruled out: The NFT stays in the seller's wallet and moves only when buy passes.
- Ruled out: State at the block: paused is false and signer is set; an unexpired listing is open to a buyer.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
