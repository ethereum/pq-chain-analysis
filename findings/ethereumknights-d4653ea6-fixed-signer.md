---
id: ethereumknights-d4653ea6-fixed-signer
format: 2
title: Ethereum Knights presale mints fail if reopened after its keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Fails only if the presale reopens and the keys have real code; the keys are fixed and minters cannot
  make them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  name: EthereumKnights
  code: verified
  code_url: https://etherscan.io/address/0xd4653ea628e9a60841afbf228c478b43857f9c1a#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Run any new presale before either signing key's account takes real code; the public mint needs no signature.
evidence_level: source
checks:
- id: pre
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  lines:
  - 1581
  - 1587
  has: address signer = verifySignature(address(msg.sender),_v,_r,_s);
  says: the minter sends the presale mint; the signature is over its address
  for:
  - evidence-1
  - what
- id: open
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  line: 1582
  has: require(presaleOpen,'Presale not open!');
  says: the presale must be switched on
  for:
  - justification
  - what
- id: compare
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  line: 1589
  has: require(signer == T1signerAddress || signer == T2signerAddress,'Not eligible for presale');
  says: the recovered signer must be one of the two keys
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  lines:
  - 1641
  - 1645
  has: address signer = ECDSA.recover(hash,_v,_r,_s);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: k1
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  line: 1462
  has: address T1signerAddress = 0x8F58d3a39253e86159835Ee960046c0dA5C37d6f;
  says: the first key is fixed in the code
  for:
  - justification
  - what
- id: k2
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  line: 1463
  has: address T2signerAddress = 0x7c65F6c3be1433802C4E203EE6D4F0e2D916F875;
  says: the second key is fixed in the code
  for:
  - justification
  - what
- id: name
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  line: 1472
  has: constructor() ERC721("EthereumKnights","EK")
  says: the collection is EthereumKnights
  for:
  - what
- id: pay
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  line: 1585
  has: require(msg.value >= (presalePrice * amount),'Invalid Price Given');
  says: the minter pays
  for:
  - whose
- id: public
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  lines:
  - 1566
  - 1578
  has: require(saleOpen, 'Sale not open');
  says: the public mint takes no signature
  for:
  - action
- id: flip
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  lines:
  - 1498
  - 1500
  has: presaleOpen = !presaleOpen;
  says: the owner switches the presale
  for:
  - action
  - what
- id: wd
  source: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  file: EthereumKnights.sol
  lines:
  - 1625
  - 1628
  has: payable(msg.sender).transfer(balance);
  says: the owner takes the proceeds out
  for:
  - whose
- id: state
  call: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  fn: presaleState()(bool)
  is: false
  says: the presale is off
  for:
  - what
- id: sale
  call: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  fn: saleState()(bool)
  is: true
  says: the public sale is on
  for:
  - notes
- id: sup
  call: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  fn: totalSupply()(uint256)
  is: 57
  says: 57 tokens exist
  for:
  - evidence-2
  - what
- id: max
  call: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  fn: maxSupply()(uint256)
  is: 8888
  says: the cap is 8,888
  for:
  - evidence-2
- id: owner
  storage: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  slot: '0x14'
  is: '0x58b6fc6b777a35ea50f0bfb218e5ef8cec1a7578'
  says: the owner
  for:
  - notes
- id: flipcall
  call: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  data: '0xf81227d4'
  from: '0x58b6fc6b777a35ea50f0bfb218e5ef8cec1a7578'
  is: 0x
  says: the owner's call that switches the presale succeeds
  for:
  - what
- id: k1now
  storage: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  slot: '0x11'
  is: '0x8f58d3a39253e86159835ee960046c0da5c37d6f'
  says: the first key at the block
  for:
  - notes
- id: k2now
  storage: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  slot: '0x12'
  is: '0x7c65f6c3be1433802c4e203ee6d4f0e2d916f875'
  says: the second key at the block
  for:
  - notes
- id: k1code
  code: '0x8f58d3a39253e86159835ee960046c0da5c37d6f'
  is: empty
  says: the first key has no code
  for:
  - notes
- id: k2code
  code: '0x7c65f6c3be1433802c4e203ee6d4f0e2d916f875'
  is: empty
  says: the second key has no code
  for:
  - notes
- id: used
  tx: '0x23877af274c45abd5ed1bbfb72667b15d65062bc5a2ab40e427656e82dcf58e2'
  to: '0xd4653ea628e9a60841afbf228c478b43857f9c1a'
  ok: true
  says: a presale mint of January 2022 went through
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
- who: r-d4653ea6, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter agreed"
  claims: "6936d820219300af39bff61b67f0f13844abf036680b086c72d865aadd6c3a46"
related: []
---

## What happens

Ethereum Knights sells presale NFTs to callers who submit a signature of one of two keys fixed in the code. The presale is dormant: it is switched off, but the owner can switch it on. If a key has real code then, mints with its signatures fail, and minters cannot make it vouch.

## Evidence

- [mintPresale](https://etherscan.io/address/0xd4653ea628e9a60841afbf228c478b43857f9c1a#code) reverts unless the signature over the caller recovers to one of the two signer addresses.
- [A presale mint](https://etherscan.io/tx/0x23877af274c45abd5ed1bbfb72667b15d65062bc5a2ab40e427656e82dcf58e2) went through in January 2022; 57 of 8,888 tokens exist.

## Reviewer notes

### Mechanism

mintPresale (EthereumKnights.sol lines 1581-1613) needs presaleOpen, recovers the signer of the caller's address with OpenZeppelin's ECDSA (1641-1645) and requires T1signerAddress or T2signerAddress (1589). Each key marks a tier: up to 5 or up to 10 tokens for a wallet. Both are set in their declarations (1462-1463) and written by no function. An empty recovery reverts in the library. The minter is the caller, so a key's holder cannot send the mint for it, and the minter cannot make the key vouch: third-party. If only one key moves, only its tier stops.

State: dormant. presaleState is false. The owner, an account without code that has sent 521 transactions, can switch it with flipPresaleState (1498-1500), which succeeds from it at the block. The public mint (1566-1578) is on and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the keys: neither variable is written after its declaration; not a proxy.
- Ruled out: closed for good: the switch is the owner's and 8,831 tokens are left.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that uses it.
- Ruled out: a fixed gas amount: the recovery forwards all gas.
- Ruled out: locked funds: withdraw is the owner's and needs no signature; the balance is 0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
