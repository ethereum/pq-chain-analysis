---
id: artdubaijasonseife-fb01fdc7-fixed-signer
format: 2
title: Art Dubai Jason Seife mints stop if the fixed mint signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed, so mints then stop for good.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  name: ArtDubaiJasonSeife
  code: verified
  code_url: https://etherscan.io/address/0xfb01fdc74a1ce44a1e968d2784b935664f2a503f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6749e3b57b2504bee7f8e349754e4198cfad83d3'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the mint signer's account free of real code; only a new deployment can replace that key.
evidence_level: source
checks:
- id: erc1155
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/ArtDubai.sol
  line: 61
  has: abstract contract ArtDubai is ERC1155, ERC1155Supply, Ownable, DefaultOperatorFilterer {
  says: the contract is an ERC-1155 collection
  for:
  - what
- id: ecdsa
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/ArtDubai.sol
  line: 295
  has: isTrustedSigner = i_signerAddress == ECDSA.recover(hash, signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/ArtDubai.sol
  line: 63
  has: address internal immutable i_signerAddress;
  says: the signer is an immutable, fixed in the code at deployment
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/Jason.sol
  line: 27
  has: constructor() ArtDubai(0x39431b51cb437b22, 0xb3B322858B8D0b055d492e167a2440192a7Fa642) {}
  says: the constructor sets the signer to a constant address
  for:
  - action
  - evidence-1
  - what
- id: mintgate
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/ArtDubai.sol
  lines:
  - 105
  - 106
  has: if (!_isTrustedSigner(signaturePackage.hash, signaturePackage.signature))
  says: mint reverts unless the trusted signer signed
  for:
  - evidence-1
  - justification
  - what
- id: mintopen
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/ArtDubai.sol
  lines:
  - 85
  - 90
  has: ) external payable {
  says: 'mint is external and payable without a check on who calls it: buyers send it and pay'
  for:
  - what
- id: signer
  call: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  fn: getSignatureData()(bytes8,address)
  is:
  - '0x39431b51cb437b22'
  - '0xb3b322858b8d0b055d492e167a2440192a7fa642'
  says: the signer the contract trusts at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0xb3b322858b8d0b055d492e167a2440192a7fa642'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0xb3b322858b8d0b055d492e167a2440192a7fa642'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: sale1
  call: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  fn: getSaleConditions(uint8)(uint16,uint16,uint256)
  args:
  - 1
  is:
  - 1
  - 1
  - 25000000000000000000
  says: token 1 is on sale with a supply limit of 1
  for:
  - evidence-2
- id: supply1
  call: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  fn: totalSupply(uint256)(uint256)
  args:
  - 1
  is: 0
  says: token 1 has none minted
  for:
  - evidence-2
- id: sale13
  call: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  fn: getSaleConditions(uint8)(uint16,uint16,uint256)
  args:
  - 13
  is:
  - 100
  - 1
  - 0
  says: token 13 is on sale with a supply limit of 100
  for:
  - evidence-2
- id: supply13
  call: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  fn: totalSupply(uint256)(uint256)
  args:
  - 13
  is: 62
  says: token 13 has 62 of 100 minted
  for:
  - evidence-2
- id: c-withdraw
  source: '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  file: contracts/ArtDubai.sol
  lines:
  - 120
  - 125
  has: function withdraw(address payable to) external onlyOwner {
  says: only the owner withdraws the contract's ETH, to any address
  for:
  - whose
- id: c-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfb01fdc74a1ce44a1e968d2784b935664f2a503f'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb01fdc7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: ArtDubaiJasonSeife 0xfb01fdc7 (verified, not a proxy): mint (ArtDubai.sol 85-113) is external
    payable without a check on who calls it; it recovers the voucher signer with ECDSA.recover and requires the
    immutable i_signerAddress (291-296), reverting on an empty recovery. PQ-17 fixed-signer, INFORMATIONAL, impact
    liveness, unfixed: third-party: buyers submit the vouchers and cannot make the fixed signer vouch, and the signer
    loses no funds. No setter or upgrade replaces the key; tokens 1 and 13 still have supply on sale; signer 0xb3b32285...
    has no code and nonce 0. Refuter agreed with no objection; reader reworded two reviewer-note phrases (no check
    on who calls it) before the refuter answered.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer recovered by ECDSA with no ERC-1271 path or setter; tokens remain on sale; no other card."
  claims: "79c317d904f3292d10134eb837e10f77277663e37b8844838364004d189ce1f9"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable signer recovered by ECDSA with no ERC-1271 path or setter; tokens remain on sale; no other card."
  claims: "79c317d904f3292d10134eb837e10f77277663e37b8844838364004d189ce1f9"
related: []
---

## What happens

This NFT collection mints only on a voucher signed by one ECDSA key fixed at deployment. Buyers send those vouchers themselves and cannot make the key vouch. If the key's account takes real code, minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xfb01fdc74a1ce44a1e968d2784b935664f2a503f#code) requires the recovered ECDSA signer to equal the address fixed in the constructor.
- The [signer](https://etherscan.io/address/0xb3B322858B8D0b055d492e167a2440192a7Fa642) has no code and no sent transactions; tokens 1 and 13 still have supply left on sale.

## Reviewer notes

### Mechanism

mint (ArtDubai.sol 85-113) is external payable with no check on who calls it: a buyer sends a signed voucher and pays the price in ETH. It checks the signed hash, then _isTrustedSigner (ArtDubai.sol 291-296) compares ECDSA.recover(hash, signature) with i_signerAddress, an immutable set in the constructor (Jason.sol 27) to 0xb3b322858b8d0b055d492e167a2440192a7fa642. OpenZeppelin's recover reverts on a zero result, so an empty answer under EIP-8151 never matches. No function writes the signer and the contract is not a proxy. _mint is reached only through mint (ArtDubai.sol 112). At the block tokens 1 and 13 still have supply unminted on sale: 0 of 1 and 62 of 100 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: _isTrustedSigner uses ECDSA.recover only (ArtDubai.sol 295).
- Ruled out: a setter or upgrade for the signer: i_signerAddress is immutable (line 63); the owner functions withdraw, setBaseUri and setSaleConditions do not touch it; the address is not a proxy.
- Ruled out: a direct mint without a signature: _mint is called only in mint (ArtDubai.sol 112).
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover is called directly with all gas forwarded, and the dossier holds no transaction that fails on a gas limit.
- Ruled out: a rated issue (a voucher another party already acted on): buyers pay in the same mint call, and a failed mint reverts their payment; nothing is paid on the voucher beforehand.
- Ruled out: a closed path: the signer has nonce 0 and no code (presumed live) and tokens 1 and 13 have supply left; recent use of the contract is not established (no activity leads in the dossier).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
