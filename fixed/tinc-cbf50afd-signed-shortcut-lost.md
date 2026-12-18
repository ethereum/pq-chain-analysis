---
id: tinc-cbf50afd-signed-shortcut-lost
format: 2
title: TINC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  name: TINC
  code: verified
  code_url: https://etherscan.io/address/0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f#code
  copies: 2
  family: e559458137eec160eed2795b068ed113
  upgradeable: 'no'
  admin: '0x6c69936dfab460fba4931c843e248139bf2273d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders who plan to move their accounts to real code to approve spenders directly instead of signing
  permits.
evidence_level: source
checks:
- id: inherits
  source: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  file: contracts/TINC.sol
  line: 28
  has: contract TINC is ERC20Permit
  says: TINC inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  fn: totalSupply()(uint256)
  is: '0'
  says: TINC has no supply at the block
  for:
  - what
- id: owner
  call: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  fn: owner()(address)
  is: '0x6c69936dfab460fba4931c843e248139bf2273d6'
  says: the token's owner at the block
  for:
  - what
- id: keeper
  call: '0x6c69936dfab460fba4931c843e248139bf2273d6'
  fn: incentiveToken()(address)
  is: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  says: the owner is a contract that names TINC as its incentive token
  for:
  - what
- id: mint
  source: '0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f'
  file: contracts/TINC.sol
  line: 53
  has: function mint(address account, uint256 amount) external onlyOwner
  says: the owner can mint TINC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cbf50afd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TINC permit is ECDSA-only and approve does the same by direct call: INFORMATIONAL under PQ-19
    (was LOW). No supply at the block; the farm can mint. Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and requires signer == owner (ERC20Permit.sol:61-63), no ERC-1271; approve stays for msg.sender (ERC20.sol:132-135); supply 0, owner the FarmKeeper"
  claims: "de45cdfe568afa964f066ab271ef37427c59dda526ba986c25963fdecec056ff"
related: []
---

## What happens

TINC's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. TINC has no supply; its owner, a farm contract, can mint.

## Evidence

- [permit](https://etherscan.io/address/0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f#code) recovers the signer with ECDSA and reverts unless it is the holder.
- [approve](https://etherscan.io/address/0xcbf50afdef31a895cbca1b70be6ff0e0d1db008f#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

TINC inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 44-67) hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (ecrecover) and reverts unless the signer equals the holder, then sets the allowance. There is no ERC-1271 branch, so under EIP-8151 a holder whose account has real code recovers nothing and permit reverts for it. approve (ERC20.sol lines 132-136) sets the allowance for msg.sender without a signature, so the holder keeps the right. At block 26,438,999 totalSupply is 0; owner() is 0x6c69936dfab460fba4931c843e248139bf2273d6, a contract whose incentiveToken() returns this address and whose code holds the mint selector; mint is onlyOwner (TINC.sol line 53).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit compares the recovered address with the holder only (ERC20Permit.sol lines 61-63).
- Ruled out: a rated issue: nothing here fails with nobody migrating; the recovery uses the Solidity ecrecover call, which forwards the gas it needs, and the dossier lists no replays.
- Ruled out: dormancy as a disproof: the supply is 0 and the address had no calls in the 90 days before the block, but the owner contract can still mint, so permit can matter again.
- Ruled out: the row's 574 transactions: the 90-day read of this address finds none; the study's count appears to cover its code family (2 addresses), not this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
