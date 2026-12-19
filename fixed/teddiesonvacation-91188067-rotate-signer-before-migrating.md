---
id: teddiesonvacation-91188067-rotate-signer-before-migrating
format: 2
title: Teddies mint vouchers stop working if their signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key's account takes real code; the owner, a live account, can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91188067914ff53235d9845690878ff9e87134ee'
  name: TeddiesOnVacation
  code: verified
  code_url: https://etherscan.io/address/0x91188067914ff53235d9845690878ff9e87134ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd42bd96b117dd6bd63280620ea981bf967a7ad2b'
value:
  usd: 298
  whose: operator
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Replace the voucher key with setAllowancesSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/SignedAllowance.sol
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the ECDSA-recovered address must equal the signer
  for:
  - evidence-1
  - justification
  - what
- id: checksig
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/TeddiesOnVacation.sol
  line: 183
  has: signatureId = validateSignature(msg.sender,
  says: the voucher is checked against the stored allowances signer
  for:
  - what
- id: allowlist
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/TeddiesOnVacation.sol
  lines:
  - 271
  - 278
  has: _checkSignature(_count, _nonce, _signature);
  says: the allowlist mint requires a voucher
  for:
  - what
- id: holder
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/TeddiesOnVacation.sol
  lines:
  - 237
  - 244
  has: _checkSignature(_count, _nonce, _signature);
  says: the CryptoTeddies-holder mint requires a voucher
  for:
  - what
- id: signer
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: allowancesSigner()(address)
  is: '0x47d6f870b98b440ba54b047f1a27021dbf25ad0c'
  says: the stored voucher key
  for:
  - what
- id: signercode
  code: '0x47d6f870b98b440ba54b047f1a27021dbf25ad0c'
  is: empty
  says: the voucher key's account has no code today
  for:
  - what
- id: setter
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/TeddiesOnVacation.sol
  lines:
  - 516
  - 518
  has: function setAllowancesSigner(address _newSigner) external onlyOwner {
  says: the owner can replace the voucher key
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: owner()(address)
  is: '0xd42bd96b117dd6bd63280620ea981bf967a7ad2b'
  says: the owner who can replace the key and the caps
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0xd42bd96b117dd6bd63280620ea981bf967a7ad2b'
  min: 1000
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: withdraw
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/TeddiesOnVacation.sol
  lines:
  - 552
  - 553
  has: '(bool success,) = msg.sender.call{value : address(this).balance}('''');'
  says: the ETH held is mint proceeds the owner withdraws
  for:
  - whose
- id: s1
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: seasonNFTsMinted(uint64)(uint256)
  args:
  - 1
  is: 1222
  says: season 1 has 1,222 mints
  for:
  - what
- id: s2
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: seasonNFTsMinted(uint64)(uint256)
  args:
  - 2
  is: 1222
  says: season 2 has 1,222 mints
  for:
  - what
- id: s3
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: seasonNFTsMinted(uint64)(uint256)
  args:
  - 3
  is: 1222
  says: season 3 has 1,222 mints
  for:
  - what
- id: s4
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: seasonNFTsMinted(uint64)(uint256)
  args:
  - 4
  is: 366
  says: season 4 has 366 mints
  for:
  - what
- id: cap
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: MAX_SUPPLY_PER_SEASON()(uint256)
  is: 1222
  says: the cap of seasons 1 to 3 is 1,222
  for:
  - what
- id: caplast
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: MAX_SUPPLY_LAST_SEASON()(uint256)
  is: 366
  says: the cap of season 4 is 366
  for:
  - what
- id: capset
  source: '0x91188067914ff53235d9845690878ff9e87134ee'
  file: contracts/TeddiesOnVacation.sol
  lines:
  - 493
  - 498
  has: function setMaxSupplyLastSeason(uint256 _max) public whenUnsealed onlyOwner {
  says: the owner can raise the caps while the contract is unsealed
  for:
  - what
- id: sealed
  call: '0x91188067914ff53235d9845690878ff9e87134ee'
  fn: isContractSealed()(bool)
  is: false
  says: the contract is not sealed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-91188067, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Teddies on Vacation: allowlist and holder mints need a voucher from one stored ECDSA key, which
    the owner (a live key) replaces with setAllowancesSigner; sold out but not sealed: INFORMATIONAL under PQ-17
    (was LOW); whose operator. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vouchers recovered by ECDSA must equal allowancesSigner 0x47d6\u2026ad0c (no code), SignedAllowance.sol:86; onlyOwner setAllowancesSigner (516-518), live owner; caps raisable, unsealed"
  claims: "ffbdd8c65b5c86a7d264a01a4f203c67bfe737530d089785e9c177e1a6917488"
related: []
---

## What happens

Allowlist and CryptoTeddies-holder mints need a voucher signed by one stored key, checked with ECDSA. If that key's account takes real code, vouchers fail; an EIP-7702 delegation keeps working. At the block every season is sold out; the owner can raise the caps.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x91188067914ff53235d9845690878ff9e87134ee#code) requires the ECDSA-recovered address to equal the stored allowances signer; the owner replaces it with setAllowancesSigner.

## Reviewer notes

### Mechanism

mintAllowList and mintCryptoTeddiesHolder (TeddiesOnVacation.sol, lines 237-297) call _checkSignature (lines 177-196), which calls validateSignature with msg.sender and the nonce. _validateSignature (SignedAllowance.sol, lines 76-92) builds keccak256(account, nonce, this) as an eth-signed message, recovers it with OpenZeppelin ECDSA and requires the result to equal _allowancesSigner, read at the block as 0x47d6f870b98b440ba54b047f1a27021dbf25ad0c (no code, nonce 0: an off-chain signing key). setAllowancesSigner (lines 516-518) is onlyOwner; the owner 0xd42bd96b117dd6bd63280620ea981bf967a7ad2b has sent 1,103 transactions and holds an EIP-7702 delegation, so it can call it. At the block seasons 1-3 hold 1,222 mints each (the per-season cap) and season 4 holds 366 (the last-season cap), so every mint reverts with SeasonSupplyReached; the contract is not sealed, so the owner can raise the caps with setMaxSupplyPerSeason or setMaxSupplyLastSeason and reopen the signed mints. mintPublic and mintSeason need no voucher, at the full mint price and up to 8 per address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature has none (SignedAllowance.sol, lines 76-92).
- Ruled out: path closed for good: the caps are reached, but the contract is unsealed and the live owner can raise them (lines 493-498).
- Ruled out: a direct path: mintPublic needs no voucher but charges the full price with an 8-per-address cap; the discounted CryptoTeddies-holder mint has no voucher-free path.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas; recent transactions to this address are approvals and calls that recover nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
