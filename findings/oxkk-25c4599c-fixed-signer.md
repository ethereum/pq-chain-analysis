---
id: oxkk-25c4599c-fixed-signer
format: 2
title: 0xKaijuKingz free mints fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; no function replaces the key and minters cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  name: OxKK
  code: verified
  code_url: https://etherscan.io/address/0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98c7a3ddc0edca2cc370837636104c42c63f6b17'
value:
  usd: 18
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: If the signer's account takes real code, serve listed minters with the owner's Airdrop function, which needs
  no signature.
evidence_level: source
checks:
- id: key
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  line: 1178
  has: address public checksum = address(0x12284317eF8558DDaaf702d8492d8FbCcBf62f50);
  says: the signer is written in the code
  for:
  - evidence-1
  - justification
  - what
- id: nosetter
  selector: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  fn: setChecksum(address)
  absent: true
  says: the code has no setChecksum
  for:
  - evidence-1
  - justification
- id: og
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  lines:
  - 1209
  - 1218
  has: _safeMint(msg.sender, 2);
  says: the user sends the free mint with the signature and receives two tokens
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  line: 1213
  has: require(recoverSigner(hash, signature) == checksum,
  says: the recovered signer must be the fixed key; there is no other check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: public
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  lines:
  - 1201
  - 1207
  has: require(msg.value >= (PUBLIC_SALE_PRICE * _quantity)
  says: the public sale takes a payment and no signature
  for:
  - what
- id: airdrop
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  lines:
  - 1220
  - 1223
  has: function Airdrop(address _to, uint256 _quantity) external onlyOwner{
  says: the owner mints to any address without a signature
  for:
  - action
- id: cap
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  line: 1172
  has: uint256 public constant MAX_SUPPLY = 4444;
  says: the cap is a constant 4,444
  for:
  - what
- id: withdraw
  source: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  file: contracts/OxKK_flat.sol
  lines:
  - 1269
  - 1272
  has: 'payable(owner()).call{value: address(this).balance}("");'
  says: the sales' ETH goes to the owner
  for:
  - whose
- id: ogstate
  call: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  fn: OGSale()(bool)
  is: true
  says: the free sale is on
  for:
  - evidence-2
  - what
- id: pubstate
  call: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  fn: publicSale()(bool)
  is: true
  says: the public sale is on
  for:
  - what
- id: minted
  call: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  fn: total_minted()(uint256)
  is: 587
  says: 587 tokens are minted
  for:
  - what
- id: name
  call: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  fn: name()(string)
  is: 0xKaijuKingz
  says: the collection is 0xKaijuKingz
  for:
  - what
- id: signercode
  code: '0x12284317ef8558ddaaf702d8492d8fbccbf62f50'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: owner
  call: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  fn: owner()(address)
  is: '0x98c7a3ddc0edca2cc370837636104c42c63f6b17'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0x98c7a3ddc0edca2cc370837636104c42c63f6b17'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: used
  tx: '0x41599d373da8e9321ef01cc7714e423034c681b144e77ac8c42854c91439fd27'
  to: '0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a'
  ok: true
  says: a free mint of April 2022 went through
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25c4599c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: 0xKaijuKingz: free mints need a signature of a key fixed in the code, and users submit it.
    PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling). Free mints are open. Refuter
    agreed.'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: 0xKaijuKingz: free mints need a signature of a key fixed in the code, and users submit it. PQ-17 INFORMATIONAL, liveness, unfixed third-party (ow"
  claims: "1d55c17f81acb47c44ff7798555a3d7691674a24e6e6892eb8ccf03c61beb6d8"
related: []
---

## What happens

0xKaijuKingz gives listed users two free NFTs for a signature of one key fixed in the code. Free mints are open, and 587 of 4,444 tokens are minted. If the key's account takes real code, free mints revert: users send them and cannot make it vouch. The paid public sale needs no signature.

## Evidence

- [OgMint](https://etherscan.io/address/0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a#code) reverts unless the signature recovers to the address stored in checksum, which no function changes.
- [A free mint](https://etherscan.io/tx/0x41599d373da8e9321ef01cc7714e423034c681b144e77ac8c42854c91439fd27) went through in April 2022; [the free sale](https://etherscan.io/address/0x25c4599c28f2d190ae2363e9a8cd2cd7b3c6318a#readContract) is still on.

## Reviewer notes

### Mechanism

OgMint (lines 1209-1218) requires the free sale to be on, room under the cap and the sender to be an account that calls directly. recoverSigner (1192-1195) recovers the signer with OpenZeppelin ECDSA and line 1213 requires it to equal checksum. An empty recovery reverts in the library. checksum is set where it is declared (1178) and no function writes it; the address is not a proxy. The user who wants the mint sends the call and cannot make the signer's account vouch: third-party.

State: open. OGSale and publicSale are both true, and 587 of 4,444 tokens are minted. The owner, an account without code, can switch both sales (1261-1267) and mint to anyone with Airdrop (1220-1223). The last free mint found is of 11 April 2022 (a lead from XATU).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address alone is compared.
- Ruled out: a setter or upgrade for the key: checksum has no write after its declaration.
- Ruled out: covered by the public sale or Airdrop: the first costs ETH and the second is the owner's choice.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that mints, which is free.
- Ruled out: locked funds: the owner withdraws the ETH without a signature.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
