---
id: hificollateral-b8a6f4d5-signed-shortcut-lost
format: 2
title: RCC1 token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  name: HifiCollateral
  code: verified
  code_url: https://etherscan.io/address/0xb8a6f4d5402e437e3a784113a762488cabcd72c4#code
  copies: 3
  family: 4e08c9fdda10d2babb28eedd9254b613
  upgradeable: 'no'
  admin: '0xfe9b25dadea53e63c93c1c497df8f1e3af33c03a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell RCC1 holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: name-line
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: ConstructionCollateral.sol
  line: 13
  has: ERC20("Residential Construction Collateral 1", "RCC1")
  says: the token is named Residential Construction Collateral 1, symbol RCC1
  for:
  - what
- id: oz-version
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: ConstructionCollateral.sol
  line: 8
  has: import "@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol";
  says: permit comes from OpenZeppelin 5.0.2 ERC20Permit
  for:
  - notes
- id: recover
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover-gas
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: '@openzeppelin/contracts@5.0.2/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity's ecrecover with all remaining gas
  for:
  - notes
- id: approve
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: '@openzeppelin/contracts@5.0.2/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  file: ConstructionCollateral.sol
  lines:
  - 18
  - 20
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: only the owner can mint
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: code-self
  code: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  is: contract
  says: the token's code is in place at the block
  for:
  - notes
- id: owner
  call: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  fn: owner()(address)
  is: '0xfe9b25dadea53e63c93c1c497df8f1e3af33c03a'
  says: the owner, who alone can mint, at the block
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0xfe9b25dadea53e63c93c1c497df8f1e3af33c03a'
  is: contract
  says: the owner is a contract
  for:
  - what
- id: supply
  call: '0xb8a6f4d5402e437e3a784113a762488cabcd72c4'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8a6f4d5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): RCC1 token holders whose accounts take
    real code lose permit. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the holder via ECDSA.recover with no ERC-1271 branch (ERC20Permit.sol:61-66), approve sets it directly (ERC20.sol:132-136); supply 0 and owner contract read at the block"
  claims: "25daecf37919475356a5b5de8d4e915220c534b0ada66930cbb189968e6c4b65"
related: []
---

## What happens

The RCC1 token sets an allowance by approve, or by permit when an ECDSA signature recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. No tokens exist at the block; its owner, a contract, can mint.

## Evidence

- [permit](https://etherscan.io/address/0xb8a6f4d5402e437e3a784113a762488cabcd72c4#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0xb8a6f4d5402e437e3a784113a762488cabcd72c4#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0xb8a6f4d5402e437e3a784113a762488cabcd72c4#readContract) has a supply of zero at the block, and its owner can mint.

## Reviewer notes

### Mechanism

HifiCollateral inherits OpenZeppelin 5.0.2 ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol lines 44-67) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), reverts unless the signer equals the owner argument, and sets that owner's allowance. No ERC-1271 branch. approve (ERC20.sol lines 132-136) sets the caller's own allowance with no signature. The only guards are the per-signature deadline and the holder's nonce; no pause or flag exists, so the path is live at the block. At the block totalSupply is 0 and owner() is 0xfe9b...c03a, a contract, which can mint (ConstructionCollateral.sol lines 18-20).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 44-67) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas (ECDSA.sol line 142), no fixed gas amount.
- Ruled out: implementation code unused on its own: not a proxy; the constructor sets the owner at this address and there is no initializer.
- Ruled out: a second signed path: the source has no other recovery than permit; mint is owner-only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
