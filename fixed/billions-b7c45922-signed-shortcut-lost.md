---
id: billions-b7c45922-signed-shortcut-lost
format: 2
title: Billions (BI) holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval breaks, for holders who move to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7c45922361545b3399939dc57e8b9cc2c2ef378'
  name: Billions
  code: verified
  code_url: https://etherscan.io/address/0xb7c45922361545b3399939dc57e8b9cc2c2ef378#code
  copies: 13
  family: 4d1acfe5ea0e7173eab5e13cdffdb3c5
  upgradeable: 'no'
  admin: '0x5ee5511c160d65fc3376920b2dc390d142473680'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0xb7c45922361545b3399939dc57e8b9cc2c2ef378'
  file: contract-e1830a3295_flattened.sol
  line: 4850
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
  - whose
- id: recover
  source: '0xb7c45922361545b3399939dc57e8b9cc2c2ef378'
  file: contract-e1830a3295_flattened.sol
  lines:
  - 4867
  - 4869
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-owner
  source: '0xb7c45922361545b3399939dc57e8b9cc2c2ef378'
  file: contract-e1830a3295_flattened.sol
  line: 4872
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the holder's own tokens
  for:
  - whose
- id: approve
  source: '0xb7c45922361545b3399939dc57e8b9cc2c2ef378'
  file: contract-e1830a3295_flattened.sol
  lines:
  - 530
  - 534
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without any signature
  for:
  - action
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b7c45922, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Billions (BI) token: permit accepts only an ecrecover match with the holder (verified source
    lines 4850-4873), with no ERC-1271 path; approve still works. Kept as an INFORMATIONAL PQ-19 migration notice.
    Correction of the old row''s name: AXGT is the code family''s name; the chain and source name this contract
    Billions. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers with ECDSA and reverts unless signer==owner (lines 4867-4869), no ERC-1271 path, while approve (530-534) sets the caller's allowance unsigned: PQ-19 fits"
  claims: "eb78287c5f2dd0d48766fa8b277dd4c10358cfd03dcfe5d1182cd54019ce5cf8"
related: []
---

## What happens

The Billions (BI) token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder's address. A holder whose account takes real code loses this permit; an EIP-7702 delegation keeps working, and a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xb7c45922361545b3399939dc57e8b9cc2c2ef378#code) recovers the signer with ECDSA and reverts unless it equals the holder; approve takes no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 4850-4873) hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (line 4867), reverts with ERC2612InvalidSigner unless it equals the owner named in the call (line 4868), then sets the allowance with _approve. There is no ERC-1271 path. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve (lines 530-534) sets the caller's own allowance without a signature. The token (Billions, BI, deployed by contract Billions at line 4898) is not a proxy and has no upgrade function; Ownable adds only ownership transfer and renounce, nothing that touches permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4850-4873), and the flattened source contains no isValidSignature.
- Ruled out: the family replay 0x366c4770…fc29 is a CoW settlement (selector 0x13d79a0b) of another copy (0x9414…0bd7) that bundles other signed steps; it is not cited, and under EIP-8151 alone it succeeds.
- Ruled out: a break with nobody migrating: under EIP-8151 alone permit costs more gas for the recovery but forwards all gas; no fixed gas amount in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
