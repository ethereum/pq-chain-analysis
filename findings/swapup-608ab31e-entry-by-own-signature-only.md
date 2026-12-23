---
id: swapup-608ab31e-entry-by-own-signature-only
format: 2
title: SwapUp users can no longer offer NFT swaps once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an initiator moves to real code; the acceptor sends the swap, so the initiator cannot
  vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  name: SwapUp
  code: verified
  code_url: https://etherscan.io/address/0x608ab31e043b78e69a818ce47a145ca40419c362#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users to complete their signed swap offers before their account takes real code; later they can still
  accept offers.
evidence_level: source
checks:
- id: recover
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: address signer = ECDSA.recover(digest, signature);
  says: swap recovers the signer of the offer with ECDSA
  line: 1092
  for:
  - evidence-1
  - what
- id: match
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: 'require(signer == addrInit,"swap: invalid signature");'
  says: the recovered signer must equal the initiator given in the call
  line: 1093
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: require(addrAccept == msg.sender, "caller is not acceptor!");
  says: the caller must be the acceptor given in the call, so the acceptor sends the swap
  line: 1080
  for:
  - action
  - evidence-2
  - justification
  - what
- id: precompile
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls ecrecover, with no fixed gas and no ERC-1271 path
  line: 875
  for:
  - evidence-1
- id: empty
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, which reverts
  lines:
  - 876
  - 877
  for:
  - what
- id: give
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: transfer(initNfts, addrInit, addrAccept, initLength);
  says: the initiator's NFTs go to the acceptor
  line: 1096
  for:
  - evidence-3
  - what
- id: take
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: transfer(acceptNfts, addrAccept, addrInit, acceptLength);
  says: the acceptor's NFTs go to the initiator
  line: 1097
  for:
  - evidence-3
  - what
- id: wallet721
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: IERC721(addrTkn).safeTransferFrom(sender,receiver,id);
  says: an ERC-721 moves directly from one party's account to the other's
  line: 1105
  for:
  - evidence-3
  - what
- id: wallet1155
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: IERC1155(addrTkn).safeTransferFrom(sender,receiver,id,1,"");
  says: an ERC-1155 moves directly from one party's account to the other's
  line: 1107
  for:
  - evidence-3
  - what
- id: entry
  source: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  file: SwapUp.sol
  has: function swap(
  says: swap is the contract's one external function; it has no modifier
  lines:
  - 1066
  - 1073
  for:
  - notes
- id: open
  call: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  fn: swap(bytes,bytes)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000009d9dc09298da971c9ae166cc001a778f93c0a08e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a307839643964633039323938446139373143396145313636634330303141373738463933433061303865000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a30783030303030303030303030303030303030303030303030303030303030303030303030306245454600000000000000000000000000000000000000000000'
  - '0xeb4fa81fe96412b45d226b23afc9c386dc756f8ec41f68f396d5470ae634e76c08267a4989c0fefbe8312a009002b47a7793d1185d5a8140e72668fe4a0db96d1b'
  from: '0x000000000000000000000000000000000000bEEF'
  is: []
  says: at the block, a swap with empty NFT lists, a test initiator's signature and the acceptor as caller passes
    every check
  for:
  - notes
- id: initiator-sends
  call: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  fn: swap(bytes,bytes)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000009d9dc09298da971c9ae166cc001a778f93c0a08e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a307839643964633039323938446139373143396145313636634330303141373738463933433061303865000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a30783030303030303030303030303030303030303030303030303030303030303030303030306245454600000000000000000000000000000000000000000000'
  - '0xeb4fa81fe96412b45d226b23afc9c386dc756f8ec41f68f396d5470ae634e76c08267a4989c0fefbe8312a009002b47a7793d1185d5a8140e72668fe4a0db96d1b'
  from: '0x9d9dc09298Da971C9aE166cC001A778F93C0a08e'
  reverts_with: caller is not acceptor!
  says: the same call sent by the initiator is refused
  for:
  - evidence-2
  - justification
- id: no-recovery
  call: '0x608ab31e043b78e69a818ce47a145ca40419c362'
  fn: swap(bytes,bytes)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000009d9dc09298da971c9ae166cc001a778f93c0a08e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a307839643964633039323938446139373143396145313636634330303141373738463933433061303865000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a30783030303030303030303030303030303030303030303030303030303030303030303030306245454600000000000000000000000000000000000000000000'
  - '0xeb4fa81fe96412b45d226b23afc9c386dc756f8ec41f68f396d5470ae634e76c08267a4989c0fefbe8312a009002b47a7793d1185d5a8140e72668fe4a0db96d1d'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'ECDSA: invalid signature'
  says: when ecrecover returns nothing (here for an invalid v), swap reverts
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-608ab31e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwapUp: the acceptor sends swap, which recovers the initiator''s signature and refuses the initiator
    as sender. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim). The path is live. Refuter
    agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. SwapUp: the acceptor sends swap, which recovers the initiator's signature and refuses the initiator as sender. PQ-21 INFORMATIONAL, liveness, unfixed n"
  claims: "8267e0f61b0297a88ecc6b2371d3ec6006e1e4098470e8c55a2bea150c04e9d4"
related: []
---

## What happens

SwapUp swaps NFTs between two accounts: the initiator signs an offer and the acceptor sends it. The signature must recover to the initiator. If the initiator's account takes real code, it cannot vouch in the acceptor's call and the swap reverts. Its NFTs stay in its account.

## Evidence

- [swap](https://etherscan.io/address/0x608ab31e043b78e69a818ce47a145ca40419c362#code) recovers the signer with ECDSA and reverts unless it is the initiator given in the call.
- [swap](https://etherscan.io/address/0x608ab31e043b78e69a818ce47a145ca40419c362#code) also reverts unless the caller is the acceptor given in the call, so the initiator cannot send its own offer.
- [transfer](https://etherscan.io/address/0x608ab31e043b78e69a818ce47a145ca40419c362#code) moves each NFT directly from one party's account to the other's.

## Reviewer notes

### Mechanism

swap (lines 1070-1098) is the one external function. It decodes the initiator's and the acceptor's side from the message, requires the caller to be the acceptor (line 1080), allows at most 10 NFTs (line 1082), rebuilds the text the initiator signed, hashes it with EIP-712 and recovers the signer (line 1092). The signer must equal the initiator (line 1093). It then calls safeTransferFrom for each NFT between the two accounts (lines 1096-1109). The library calls ecrecover and reverts on an empty result (lines 875-877). Under EIP-8151 an initiator with real code recovers nothing, so its offers revert; an EIP-7702 delegation still recovers. Its wallet can vouch only in a transaction that runs its code before the check, and the acceptor sends this one. The signed path is open at the block: swap has no pause or owner gate, and an empty test swap passes every check. An account with real code can still take part as the acceptor, which needs no signature of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for initiators with code: swap calls ECDSA.recover only (line 1092).
- Ruled out: a direct call that makes an offer or sends one's own: swap is the one external function, and it refuses the initiator as caller (line 1080).
- Ruled out: a direct path for the same trade (PQ-19): the migrated account can swap only as acceptor, when the other party signs the offer.
- Ruled out: a closed path: swap has no pause or owner gate, and a test call with empty NFT lists passes at the block.
- Ruled out: funds locked here: swap moves NFTs directly between the two accounts and takes none into the contract.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas (line 875).
- Ruled out: unfixed: third-party, as the row's note proposed: the initiator is the one who loses its offer, and the acceptor's NFTs do not move when the swap reverts.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
