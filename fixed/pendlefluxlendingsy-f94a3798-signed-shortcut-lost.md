---
id: pendlefluxlendingsy-f94a3798-signed-shortcut-lost
format: 2
title: PendleFluxLendingSY permit stops for holders whose accounts take real code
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
  address: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  name: PendleFluxLendingSY
  code: verified
  code_url: https://etherscan.io/address/0xf94a3798b18140b9bc322314bbd36bc8e245e29b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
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
  code: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  is: contract
  bytes: 17170
  says: 'the address runs its own code: not a proxy and not a delegation, so the code read here is the code that
    acts'
  for:
  - notes
- id: permit-fn
  selector: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 36
  has: function permit
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 56
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - what
- id: approve-fn
  selector: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 135
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf94a3798b18140b9bc322314bbd36bc8e245e29b'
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
- who: r-f94a3798, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: wrong-code: evidence-1 and the checks permit-body, recover, match and writes cite @openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol,
    whose ERC20Permit this token does not inherit; the permit that runs is contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
    lines 53-56 (identical text), and the card should cite that file, as the review''s rule that a card cites the
    function that runs requires. (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PendleFluxLendingSY carries an EIP-2612 permit: the deployed permit (contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
    lines 36-56) hashes the Permit struct with the owner nonce, recovers with ECDSA (line 53) and requires the signer
    to equal the owner (line 54), then writes the allowance (line 56); approve sets the caller''s allowance with
    no signature. PQ-19, INFORMATIONAL (the row was LOW): a holder whose account takes real code loses permit, and
    approve keeps working, so nothing is locked. The refuter objected that the checks cited the OpenZeppelin draft
    template; I moved them to the running PendleERC20Permit body. Its checks stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: PendleFluxLendingSY inherits PendleERC20Permit, whose permit at lines 36-56 hashes the Permit struct with the owner's nonce, recovers with ECDSA at line 53, requires signer == owner at line 54 and writes the allowance at line 56; approve writes the caller's allowance with no signature. The row is a migration notice: a holder whose account takes real code loses permit, approve still works, so nothing is locked and INFORMATIONAL fits. Value 0 and no activity do not change the rating; the address is in use (the row is a live SY). The refuter's wrong-code objection was fixed by moving the source checks to the deployed PendleERC20Permit body."
  claims: "8b03c0875463f0072ddcf8bd741d6c12250b38b176c437815b71e40af7053940"
related: []
---

## What happens

PendleFluxLendingSY lets a holder set a spender allowance by signing a permit or by calling approve directly. It recovers the signature, requires it to equal the owner in the call, and writes the allowance. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf94a3798b18140b9bc322314bbd36bc8e245e29b#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xf94a3798b18140b9bc322314bbd36bc8e245e29b#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol, line 49) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 64) and requires it to equal the owner argument (line 65), then writes the allowance (line 67). approve (contracts/pendle/contracts/core/erc20/PendleERC20.sol, line 135) sets the caller's own allowance with no signature. The code has no isValidSignature path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the recovery is a Solidity call, which forwards all gas.
- Ruled out: A stored signer compared with the recovered address: the comparison is against the owner argument of the same call.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: Another signed function: none in the source recovers a signature except this permit and the ECDSA library it calls.
- Ruled out: The permit that runs is PendleERC20Permit.sol (lines 38-56), which the SY inherits; the OpenZeppelin draft template in the bundle is not the deployed body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
