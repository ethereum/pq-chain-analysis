---
id: artdubaialexischristodoulou-4721dfe6-fixed-signer
format: 2
title: Art Dubai NFT mints stop if the fixed mint signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed, so mints then stop for good.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  name: ArtDubaiAlexisChristodoulou
  code: verified
  code_url: https://etherscan.io/address/0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e#code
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
- id: ecdsa
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/ArtDubai.sol
  line: 295
  has: isTrustedSigner = i_signerAddress == ECDSA.recover(hash, signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/ArtDubai.sol
  line: 63
  has: address internal immutable i_signerAddress;
  says: the signer is an immutable, fixed in the code at deployment
  for:
  - action
  - justification
  - what
- id: ctor
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/Alexis.sol
  line: 69
  has: constructor() ArtDubai(0xaca187d2a59b04b4, 0x89994365E8538F61a906c84cb15B6d415051fed0) {}
  says: the constructor sets the signer to a constant address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintgate
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/ArtDubai.sol
  lines:
  - 105
  - 106
  has: if (!_isTrustedSigner(signaturePackage.hash, signaturePackage.signature))
  says: mint reverts unless the trusted signer signed
  for:
  - evidence-1
  - what
- id: rewardgate
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/Alexis.sol
  lines:
  - 97
  - 98
  has: if (!_isTrustedSigner(signaturePackage.hash, signaturePackage.signature))
  says: mintRewardTokens reverts unless the trusted signer signed
  for:
  - evidence-1
  - what
- id: mintopen
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/ArtDubai.sol
  lines:
  - 85
  - 90
  has: ) external payable {
  says: 'mint is external and payable with no caller gate: buyers send it and pay'
  for:
  - what
- id: rewardopen
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  file: contracts/Alexis.sol
  lines:
  - 77
  - 80
  has: ) external {
  says: 'mintRewardTokens is external with no caller gate: claimers send it'
  for:
  - what
- id: signer
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: getSignatureData()(bytes8,address)
  is:
  - '0xaca187d2a59b04b4'
  - '0x89994365e8538f61a906c84cb15b6d415051fed0'
  says: the signer the contract trusts at the block
  for:
  - action
  - evidence-2
- id: signercode
  code: '0x89994365e8538f61a906c84cb15b6d415051fed0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0x89994365e8538f61a906c84cb15b6d415051fed0'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: sale2
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: getSaleConditions(uint8)(uint16,uint16,uint256)
  args:
  - 2
  is:
  - 1
  - 1
  - 2000000000000000000
  says: token 2 is on sale with a supply limit of 1
  for:
  - evidence-2
- id: supply2
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: totalSupply(uint256)(uint256)
  args:
  - 2
  is: 0
  says: token 2 has none minted
  for:
  - evidence-2
- id: sale3
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: getSaleConditions(uint8)(uint16,uint16,uint256)
  args:
  - 3
  is:
  - 1
  - 1
  - 2000000000000000000
  says: token 3 is on sale with a supply limit of 1
  for:
  - evidence-2
- id: supply3
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: totalSupply(uint256)(uint256)
  args:
  - 3
  is: 0
  says: token 3 has none minted
  for:
  - evidence-2
- id: sale4
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: getSaleConditions(uint8)(uint16,uint16,uint256)
  args:
  - 4
  is:
  - 20
  - 20
  - 200000000000000000
  says: token 4 is on sale with a supply limit of 20
  for:
  - evidence-2
- id: supply4
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: totalSupply(uint256)(uint256)
  args:
  - 4
  is: 7
  says: token 4 has 7 of 20 minted
  for:
  - evidence-2
- id: sale6
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: getSaleConditions(uint8)(uint16,uint16,uint256)
  args:
  - 6
  is:
  - 20
  - 20
  - 200000000000000000
  says: token 6 is on sale with a supply limit of 20
  for:
  - evidence-2
- id: supply6
  call: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
  fn: totalSupply(uint256)(uint256)
  args:
  - 6
  is: 11
  says: token 6 has 11 of 20 minted
  for:
  - evidence-2
- id: c-withdraw
  source: '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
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
  - '0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e'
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
- who: r-4721dfe6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the money the contract holds is sale proceeds that only the owner can withdraw (ArtDubai.sol
    120-125); buyers'' payments are refunded by the revert, so the card should say operator, not users (the card
    was edited after this answer)'
- who: reader-193, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ArtDubai (Alexis Christodoulou): mint and the reward mint accept only vouchers from one ECDSA signer
    set once at deployment with no setter; buyers and reward claimers send them; tokens 2, 3, 4 and 6 still have
    supply on sale. PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19.
    Correction by the reader on the refuter''s objection: whose is operator, not users (the ETH held is sale proceeds
    only the owner withdraws, ArtDubai.sol 120-125; a refused buyer''s payment returns with the revert), with the
    refuter''s c-withdraw and c-balance checks added.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. ArtDubai (Alexis Christodoulou): mint and the reward mint accept only vouchers from one ECDSA signer set once at deployment with no setter; buyers and reward claimers send them; tokens 2, 3, 4 and 6 still have supply on sale. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Correction by the reader on the refuter's objection: whose is operator, not users (the ETH held is sale proceeds only the owner withdraws, ArtDubai.sol 120-125; a refused buyer's payment returns with the revert), with the refuter's c-withdraw and c-balance checks added."
  claims: "402f78e1b2d81ba67bb541a82f32935f49fff951b622c74c62bc144c367d9463"
related: []
---

## What happens

This NFT collection mints only on a voucher signed by one ECDSA key fixed at deployment. Buyers and reward claimers send those vouchers themselves and cannot make the key vouch. If its account takes real code, minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [mint and mintRewardTokens](https://etherscan.io/address/0x4721dfe67fe46381e2e56eb1e0406e0989bd7b8e#code) require the ECDSA signer to equal the address set in the constructor.
- The [signer](https://etherscan.io/address/0x89994365E8538F61a906c84cb15B6d415051fed0) has no code and no sent transactions; tokens 2, 3, 4 and 6 still have supply left on sale.

## Reviewer notes

### Mechanism

mint (ArtDubai.sol 85-113) and mintRewardTokens (Alexis.sol 77-105) are external with no caller gate. Each checks the signed hash, then _isTrustedSigner (ArtDubai.sol 291-296) compares ECDSA.recover(hash, signature) with i_signerAddress, an immutable set in the constructor (Alexis.sol 69) to 0x8999...fed0. OpenZeppelin's recover reverts on a zero result, so an empty answer under EIP-8151 never matches. No function writes the signer and the contract is not a proxy. _mint is reached only through these two functions. At the block the sale conditions of tokens 2, 3, 4 and 6 leave supply unminted, and reward tokens are 7 (daytime) and 8 (nighttime).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _isTrustedSigner uses ECDSA.recover only (ArtDubai.sol 295).
- Ruled out: a setter or upgrade for the signer: i_signerAddress is immutable (line 63); the owner functions withdraw, setBaseUri, setSaleConditions and setRewardTokenIds do not touch it; the address is not a proxy.
- Ruled out: a direct mint without a signature: _mint is called only in mint (ArtDubai.sol 112) and mintRewardTokens (Alexis.sol 104).
- Ruled out: a rated issue (a voucher another party already acted on): buyers pay in the same mint call, and a failed mint reverts their payment; nothing is paid on the voucher beforehand.
- Ruled out: a closed path: the signer has nonce 0 and no code (presumed live) and tokens 2, 3, 4 and 6 have supply left; recent use of the contract is not established (no activity leads in the dossier).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
