---
id: minimacrowdsale-a751be8f-fixed-signer
format: 2
title: Minima sale stops if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; no function replaces it and buyers cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  name: MinimaCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8ce4f863a62be8a23d94d8ddac96cafdfa3317e3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code while this sale runs, or move buyers to a new sale with another
  signer first.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  file: contracts/MinimaCrowdsale.sol
  line: 169
  has: address signatureSigner = ECDSA.recover(digest, signature);
  says: purchaseTokens recovers the voucher's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  file: contracts/MinimaCrowdsale.sol
  line: 171
  has: require(signatureSigner == _signer
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  file: contracts/MinimaCrowdsale.sol
  line: 100
  has: _signer = signer;
  says: the signer is written in the constructor, the only write to it in the contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  file: contracts/MinimaCrowdsale.sol
  line: 182
  has: IERC20(_purchaseToken).safeTransferFrom(msg.sender, address(this), usdtAmount);
  says: the buyer who sends the purchase pays the USDT
  for:
  - justification
  - what
- id: ozzero
  source: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover answer makes ECDSA.recover revert
  for:
  - what
- id: signer
  call: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  fn: signer()(address)
  is: '0x8ce4f863a62be8a23d94d8ddac96cafdfa3317e3'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  fn: owner()(address)
  is: '0x8ce4f863a62be8a23d94d8ddac96cafdfa3317e3'
  says: the owner is the same address as the signer
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0x8ce4f863a62be8a23d94d8ddac96cafdfa3317e3'
  is: empty
  says: the signer's account has no code at the block, so it still signs
  for:
  - action
- id: ownernonce
  nonce: '0x8ce4f863a62be8a23d94d8ddac96cafdfa3317e3'
  is: 156
  says: the signer and owner key has sent 156 transactions, so it is live
  for:
  - notes
- id: paused
  call: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  fn: paused()(bool)
  is: false
  says: the sale is not paused
  for:
  - evidence-2
- id: raised
  call: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  fn: usdtRaised()(uint256)
  is: 2276692890000
  says: 2,276,692.89 USDT raised
  for:
  - evidence-2
- id: cap
  call: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  fn: usdtCap()(uint256)
  is: 15900000000000
  says: the cap is 15,900,000 USDT, not reached
  for:
  - evidence-2
- id: usdt
  call: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  fn: purchaseToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: buyers pay in USDT
  for:
  - evidence-2
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  is: 0
  says: the sale holds no USDT
  for:
  - notes
- id: tokenbal
  call: '0x669c01caf0edcad7c2b8dc771474ad937a7ca4af'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  is: 0
  says: the sale holds none of the token it sells
  for:
  - notes
- id: withdraw
  source: '0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c'
  file: contracts/MinimaCrowdsale.sol
  line: 216
  has: function withdrawTokens(address _tokenContract, uint256 _amount) external onlyOwner {
  says: the owner can move any ERC-20 out to the wallet
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a751be8f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MinimaCrowdsale''s purchaseTokens recovers each purchase voucher with ECDSA and requires it to equal
    _signer, which only the constructor sets; if that account takes real code every purchase reverts. The sale is
    open at the block (not paused, under its USDT cap). PQ-17, INFORMATIONAL, liveness, unfixed: third-party: buyers
    send purchaseTokens with the signer''s voucher and lose, and they cannot make a fixed key vouch (PQ-17''s owner
    rulings #3442 and #3437; under the 15:00 interim the signer is not the one who loses). The refuter agreed with
    no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MinimaCrowdsale.sol:169-171 requires _signer, written only at line 100; line 182 has the buyer send and pay; paused false and cap unmet settle the sale as live"
  claims: "b34c614c9efcd44e9d21a595d43b1542913a918a5607dad5873797883cce4714"
related: []
---

## What happens

This sale takes a buyer's USDT only against a voucher its signer signs with ECDSA; the signer is set at deployment and no function replaces it. If that account takes real code, every purchase reverts; buyers send them and cannot make it vouch. An EIP-7702 delegation keeps working.

## Evidence

- [purchaseTokens](https://etherscan.io/address/0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c#code) recovers the voucher with ECDSA and requires the stored signer, which only the constructor sets.
- The [sale](https://etherscan.io/address/0xa751be8f281fdaceb11b9ae60c45f76f03e04c6c#readContract) is not paused and has raised 2,276,692.89 of its 15,900,000 USDT cap; its signer is its owner.

## Reviewer notes

### Mechanism

purchaseTokens (MinimaCrowdsale.sol, lines 165-186) checks the cap, that the beneficiary has not bought before, and a non-zero amount (lines 188-201). It hashes Purchase(beneficiary, usdtAmount) under an EIP-712 domain, recovers the signer with OpenZeppelin ECDSA.recover (line 169), which reverts when ecrecover returns zero (ECDSA.sol lines 157-160), and requires the result to equal _signer (line 171). It then records the purchase and pulls usdtAmount of USDT from msg.sender (line 182). _signer is written only in the constructor (line 100); the contract has no setter for it, and Ownable's transferOwnership changes the owner, not the signer. Under EIP-8151 a signer account with real code makes ecrecover return nothing, so every purchase reverts until a new sale is deployed. The buyer sends the purchase, and the signer's vouch exists only where the signer's own code ran first in that transaction, so the buyer cannot make it vouch. The owner can pause the sale and withdraw any ERC-20 the contract holds to the wallet (lines 115-121, 216-220).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: purchaseTokens has none (lines 165-186).
- Ruled out: a purchase path without the signature: purchaseTokens is the only function that records a purchase or takes USDT.
- Ruled out: a signer setter: the whole MinimaCrowdsale.sol writes _signer only in the constructor (line 100).
- Ruled out: the path being closed: at block 26,438,999 the sale is not paused, 2,276,692.89 of 15,900,000 USDT is raised, and the signer (the owner, 0x8ce4f863a62be8a23d94d8ddac96cafdfa3317e3) is an account without code with nonce 156.
- Ruled out: locked funds: purchases take USDT only when they succeed, the contract holds 0 USDT and 0 of the sold token at the block, and the owner's withdrawTokens moves any ERC-20 out. Other tokens it may hold were not listed (no transfer logs read), so the card does not say it holds nothing.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas, so no gas amount is fixed in the code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
