---
id: splen-8b3697e6-signed-shortcut-lost
format: 2
title: splen permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  name: splen
  code: verified
  code_url: https://etherscan.io/address/0x8b3697e66cbc600922ac7a419d0580bc7d19c809#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Sign permits or approve spenders before moving the signing account to real code; after that, approve directly.
evidence_level: source
checks:
- id: code-here
  code: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  is: contract
  bytes: 8980
  says: 'the address runs its own 8,980 bytes of code: not a proxy and not a delegation'
  for:
  - notes
- id: permit-fn
  selector: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  file: splen.sol
  line: 175
  has: function permit
  says: permit is defined here
  for:
  - what
- id: permit-calls
  source: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  file: splen.sol
  line: 193
  has: _requireSigner(digest, owner, v, r, s);
  says: permit hands the digest and the owner to the signature checker
  for:
  - evidence-1
- id: recover
  source: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  file: splen.sol
  line: 425
  has: address signer = ecrecover(digest, v, r, s);
  says: the checker recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  file: splen.sol
  line: 426
  has: if (signer == address(0) || signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  file: splen.sol
  line: 194
  has: _permit(owner, spender, value);
  says: permit writes the allowance it was signed for
  for:
  - what
- id: approve-fn
  selector: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  file: splen.sol
  line: 140
  has: function approve(address spender, uint256 value) external returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8b3697e66cbc600922ac7a419d0580bc7d19c809'
  has: 1626ba7e
  absent: true
  says: 'the code holds no ERC-1271 selector: no contract-signature path'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8b3697e6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: splen carries an EIP-2612 permit: permit (splen.sol line 175) builds the digest from the Permit
    struct and the owner nonce and calls _requireSigner(digest, owner, v, r, s) (line 193), which checks s and v,
    recovers with ecrecover (line 425) and reverts unless the recovered address equals the owner argument (line
    426); permit then writes the allowance (line 194). approve (line 140) writes msg.sender''s own allowance with
    no signature. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes real code loses permit, and
    approve keeps working, so nothing is locked. The refuter agreed: a fresh-key permit was accepted at the block,
    the same signature under another owner reverted BadSignature, and a direct approve returned true; its checks
    stand on the card.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit hands the digest and owner to _requireSigner, which recovers with ecrecover and requires the owner (splen.sol:425-426); a fresh permit was accepted and a direct approve returned true."
  claims: "34d645be048d5da47edc6342c0e34c3b0cd8f0a56cc17a6baa28dfb3fc006198"
related: []
---

## What happens

splen lets a holder set a spender allowance by signing a permit or by calling approve directly. It recovers the signature, requires it to equal the owner in the call, and writes the allowance. A holder whose account takes real code loses permit; approve and a delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0x8b3697e66cbc600922ac7a419d0580bc7d19c809#code) hands the digest and the owner to a checker that recovers the signer with ecrecover and refuses any address but the owner.
- [approve](https://etherscan.io/address/0x8b3697e66cbc600922ac7a419d0580bc7d19c809#code) sets the same allowance from msg.sender with no signature.

## Reviewer notes

### Mechanism

permit (splen.sol line 175) builds the EIP-712 digest from the Permit struct and the owner nonce and calls _requireSigner(digest, owner, v, r, s) (line 193), which checks s and v, recovers with ecrecover (line 425) and reverts unless the recovered address equals the owner argument (line 426); permit then writes the allowance (line 194). approve (line 140) writes msg.sender's own allowance with no signature. The code has no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: Another signed function: none in the source recovers a signature except this permit and its checker.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
