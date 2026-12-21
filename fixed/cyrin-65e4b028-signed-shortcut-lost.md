---
id: cyrin-65e4b028-signed-shortcut-lost
format: 2
title: Cyrin token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  name: Cyrin
  code: verified
  code_url: https://etherscan.io/address/0x65e4b0288edfac84dc07a1380c7ccfa8a135de03#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts move to real code to set allowances with approve instead of a permit signature.
evidence_level: source
checks:
- id: permit-recover
  source: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: _approve(owner, spender, value);
  says: the recovered signer must equal owner, then the allowance is set
  for:
  - evidence-1
- id: approve
  source: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  fn: name()(string)
  is: Cyrin
  says: the token's name is Cyrin
  for:
  - what
- id: supply
  call: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: mint
  source: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  file: contracts/Cyrin.sol
  lines:
  - 22
  - 23
  has: onlyRole(MINTER_ROLE)
  says: accounts with MINTER_ROLE can mint tokens
  for:
  - what
- id: permit-sel
  selector: '0x65e4b0288edfac84dc07a1380c7ccfa8a135de03'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-65e4b028, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice, a candidate: Cyrin permit ECDSA-only, approve open; supply 0, minters can mint;
    who holds the minter and admin roles stays an open question. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cyrin-65e4b028-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "5a1dcb06a9ac2184c6fae7d75b43ad147cdf94558b01894a48a92659bdca174c"
related: []
---

## What happens

Cyrin is a token whose permit sets an allowance when the holder signs with ECDSA; approve does the same by a direct call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its supply is 0 at this date; minters can create tokens.

## Evidence

- [permit](https://etherscan.io/address/0x65e4b0288edfac84dc07a1380c7ccfa8a135de03#code) recovers the signer with ECDSA and requires it to be the owner before setting the allowance.
- [approve](https://etherscan.io/address/0x65e4b0288edfac84dc07a1380c7ccfa8a135de03#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 44-67) reverts past the deadline, builds the EIP-712 hash with the owner's next nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 142) and reverts unless it equals owner, then calls _approve. These are the only guards on the signed path; the contract has no pause. approve (ERC20.sol lines 132-136) sets the caller's allowance directly. Cyrin.sol adds only a MINTER_ROLE-gated mint. totalSupply is 0 at the block, so no holder exists yet, but a minter can mint later and permit can set allowances even at zero balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: ERC20Permit.permit recovers with ECDSA only and compares with owner (lines 61-64); no isValidSignature in the sources.
- Ruled out: a proxy or upgrade: the code has no upgradeTo selector and the EIP-1967 slot is empty.
- Ruled out: a pause or other guard on permit: only the deadline and the nonce (lines 53-57).
- Ruled out: a closed path: permit needs no balance and mint stays callable by MINTER_ROLE (Cyrin.sol line 22).

### Questions

- Who holds MINTER_ROLE and DEFAULT_ADMIN_ROLE at the block (the RoleGranted logs); the creation transaction's constructor admin_ would tell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
