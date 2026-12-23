---
id: officialwinowineclub-05151146-rotate-signer-before-migrating
format: 2
title: WINO Wine Club mint refuses passes if its authorizer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the authorizer's account moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x051511467cc574636033b474fb4c111819c81169'
  name: OfficialWINOWineClub
  code: verified
  code_url: https://etherscan.io/address/0x051511467cc574636033b474fb4c111819c81169#code
  copies: 2
  family: 7c669a3759e6f17e7b4fa533a6497665
  upgradeable: 'no'
  admin: '0xaef4d46fb7b345559d2a4519956b38da98bdb4e0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the authorizer with setAuthorizerAddress before the authorizer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x051511467cc574636033b474fb4c111819c81169'
  file: contracts/StandardMintV2/OfficialWINOWineClub.sol
  lines:
  - 76
  - 79
  has: ECDSA.recover(message, signature_) == authorizerAddress
  says: qualifiedMint requires the ECDSA-recovered signer to equal the stored authorizer
  for:
  - evidence-1
  - justification
  - what
- id: nofallback
  source: '0x051511467cc574636033b474fb4c111819c81169'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses ecrecover alone, with no ERC-1271 fallback
  for:
  - what
- id: setter
  source: '0x051511467cc574636033b474fb4c111819c81169'
  file: contracts/StandardMintV2/OfficialWINOWineClub.sol
  lines:
  - 123
  - 124
  has: function setAuthorizerAddress(address address_) external onlyOwner {
  says: the owner can replace the authorizer key
  for:
  - action
  - evidence-1
  - justification
- id: saleflag
  source: '0x051511467cc574636033b474fb4c111819c81169'
  file: contracts/StandardMintV2/OfficialWINOWineClub.sol
  lines:
  - 109
  - 110
  has: function setSaleIsActive(bool saleIsActive_) external onlyOwner {
  says: only the owner switches the sale on or off
  for:
  - evidence-2
  - what
- id: sale
  call: '0x051511467cc574636033b474fb4c111819c81169'
  fn: saleIsActive()(bool)
  is: false
  says: the sale is not active at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x051511467cc574636033b474fb4c111819c81169'
  fn: owner()(address)
  is: '0xaef4d46fb7b345559d2a4519956b38da98bdb4e0'
  says: the owner who can replace the authorizer and reopen the sale
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xaef4d46fb7b345559d2a4519956b38da98bdb4e0'
  min: 271
  says: the owner is a live account that has sent transactions
  for:
  - what
- id: auth
  call: '0x051511467cc574636033b474fb4c111819c81169'
  fn: authorizer()(address)
  is: '0xbc4f5e36d95e3b01860d54da21d1bdcf62be1f65'
  says: the stored authorizer key at the block
  for:
  - notes
- id: authcode
  code: '0xbc4f5e36d95e3b01860d54da21d1bdcf62be1f65'
  is: empty
  says: the authorizer has no code yet, so its signatures still recover
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r46-05151146, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OfficialWINO Wine Club: qualifiedMint needs the stored authorizer''s ECDSA signature; the live
    owner can replace it and turn the sale on. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: qualifiedMint compares ecrecover with the authorizer; setAuthorizerAddress and setSaleIsActive owner-only; owner EOA nonce 271"
  claims: "41537a0c793ac0ac8f818ec2f54175ec3088835b04d3a6e6e34f28328d91d583"
related: []
---

## What happens

This NFT contract mints a pass to a caller only with a signature from one stored authorizer key, recovered with ECDSA. If that key's account moves to real code, signed mints fail; an EIP-7702 delegation keeps working. The sale is closed at this date; the owner, a live account, can reopen it.

## Evidence

- [qualifiedMint](https://etherscan.io/address/0x051511467cc574636033b474fb4c111819c81169#code) requires the recovered signer to equal the stored authorizer; the owner can replace it.
- [The contract](https://etherscan.io/address/0x051511467cc574636033b474fb4c111819c81169#readContract) reports its sale as not active, and the owner can switch it on.

## Reviewer notes

### Mechanism

qualifiedMint (lines 58-85) requires saleIsActive, hashes the caller and a nonce, and requires ECDSA.recover of the signature to equal authorizerAddress (lines 76-79). OpenZeppelin ECDSA.recover calls ecrecover only (ECDSA.sol line 157), so under EIP-8151 an authorizer whose account has real code recovers nothing and every signed mint reverts with Bad signature. setAuthorizerAddress (lines 123-125) is onlyOwner; owner() is an EOA with nonce 271 at the block. setSaleIsActive (lines 109-111) is onlyOwner; saleIsActive is false at the block. The authorizer 0xbc4f5e36... has no code and nonce 0 at the block. ownerMint lets the owner mint to anyone without a signature, but the caller has no direct path of its own.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for an authorizer with code: qualifiedMint compares only ECDSA.recover's result, and OpenZeppelin ECDSA.recover uses ecrecover alone.
- Ruled out: a key-only direct call by the authorizer doing the same act: none, so this is not a lost shortcut; ownerMint is the owner's own path, not the authorizer's.
- Ruled out: path closed for good: the sale is off, but setSaleIsActive is onlyOwner and the owner is a live EOA (nonce 271).
- Ruled out: unused implementation: the address is not a proxy implementation; it holds its own state (totalSupply 200, an owner and an authorizer set).
- Ruled out: a gas fault: ECDSA.recover forwards all gas to the precompile; nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
