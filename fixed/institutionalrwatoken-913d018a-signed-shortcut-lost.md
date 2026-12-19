---
id: institutionalrwatoken-913d018a-signed-shortcut-lost
format: 2
title: InstitutionalRWAToken permit stops for holders whose accounts take real code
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
  address: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  name: InstitutionalRWAToken
  code: verified
  code_url: https://etherscan.io/address/0x913d018a0f58a585a2350eb3d520f088a904f4bb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc94695817bc7b36d150a1288c6eb35360d015e1f'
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
  code: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  is: contract
  bytes: 16860
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: permit-fn
  selector: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - what
- id: approve-fn
  selector: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0x913d018a0f58a585a2350eb3d520f088a904f4bb'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-913d018a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: InstitutionalRWAToken (BDO Bank Asset RWA Series) carries an EIP-2612 permit: permit (ERC20Permit.sol
    lines 42-65) hashes the Permit struct with the owner nonce, recovers with ECDSA (line 59) and reverts ERC2612InvalidSigner
    unless it equals the owner argument (lines 60-62), then writes the allowance (line 64); approve sets the same
    allowance from msg.sender. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes real code loses
    permit, and approve keeps working, so nothing is locked. The refuter agreed: a live permit reverted ERC2612InvalidSigner,
    approve returned true, and the token''s separate ERC-1271 path is not part of permit.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner argument (ERC20Permit.sol:59-62), approve is direct, and a live permit reverted ERC2612InvalidSigner."
  claims: "f33244e970764e47f2de099a870209c7ae90a94bc4dbdfc17fb2d256f87ca342"
related: []
---

## What happens

InstitutionalRWAToken lets a holder set a spender allowance by signing a permit or by calling approve directly. It recovers the signature, requires it to equal the owner in the call, and writes the allowance. A holder whose account takes real code loses permit; approve and a delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0x913d018a0f58a585a2350eb3d520f088a904f4bb#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x913d018a0f58a585a2350eb3d520f088a904f4bb#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 42) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 59) and requires it to equal the owner argument (line 60), then writes the allowance (line 64). approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance with no signature. The code has no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: Another signed function: none in the source recovers a signature except this permit and the ECDSA library it calls.
- Ruled out: A contract-signature path for permit: the permit compares the recovered address with the owner argument; the token's separate isValidSignature path is not part of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
