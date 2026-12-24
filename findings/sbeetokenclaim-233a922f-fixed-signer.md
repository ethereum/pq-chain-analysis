---
id: sbeetokenclaim-233a922f-fixed-signer
format: 2
title: SBEE token claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x233a922f203b2eb705b833cf147979556eae7a45'
  name: SbeeTokenClaim
  code: verified
  code_url: https://etherscan.io/address/0x233a922f203b2eb705b833cf147979556eae7a45#code
  copies: 1
  upgradeable: 'no'
  admin: '0x170905da98a0b262b2b7a1b54566fa24c4ec9e28'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code, or withdraw the SBEE and redeploy with a new signer before
  it moves.
evidence_level: source
checks:
- id: immutable
  source: '0x233a922f203b2eb705b833cf147979556eae7a45'
  file: contracts/SbeeTokenClaim.sol
  line: 14
  has: address public immutable CLAIM_SIGNER;
  says: the claim signer is an immutable; no function sets it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x233a922f203b2eb705b833cf147979556eae7a45'
  file: contracts/SbeeTokenClaim.sol
  lines:
  - 96
  - 99
  has: _verify(_options, signature) == CLAIM_SIGNER
  says: claim requires the recovered signer to be the claim signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x233a922f203b2eb705b833cf147979556eae7a45'
  file: contracts/SbeeTokenClaim.sol
  line: 268
  has: return ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA
  for:
  - what
- id: withdraw
  source: '0x233a922f203b2eb705b833cf147979556eae7a45'
  file: contracts/SbeeTokenClaim.sol
  line: 295
  has: function withdrawToken(uint256 amount) external onlyOwner {
  says: the owner can withdraw the tokens
  for:
  - action
  - whose
- id: owner
  call: '0x233a922f203b2eb705b833cf147979556eae7a45'
  fn: owner()(address)
  is: '0x170905da98a0b262b2b7a1b54566fa24c4ec9e28'
  says: the owner is set
  for:
  - action
  - whose
- id: active
  call: '0x233a922f203b2eb705b833cf147979556eae7a45'
  fn: claimActive()(bool)
  is: 'true'
  says: claims are open at the block
  for:
  - what
- id: bal
  call: '0x7ae0f19d2ae2f490e710579284a58000d4e8c85f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x233a922f203b2eb705b833cf147979556eae7a45'
  is: '12743699999999999999111200000'
  says: the contract holds SBEE
  for:
  - what
- id: signer-code
  code: '0x889317e0e8e74d717c07c22bd65b714c7077e183'
  is: empty
  says: the claim signer has no code at the block
  for:
  - what
- id: who-sends
  source: '0x233a922f203b2eb705b833cf147979556eae7a45'
  file: 'contracts/SbeeTokenClaim.sol'
  line: 86
  has: 'msg.sender,'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-233a922f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SbeeTokenClaim (verified): open claims need a signature from a key fixed at deployment (0x8893...e183,
    plain, never sent) that no function replaces. Re-rated from MEDIUM to INFORMATIONAL PQ-17 (a migration notice);
    whose operator, since the live owner can withdraw the whole SBEE balance (unpriced). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA recovery equal to immutable CLAIM_SIGNER (SbeeTokenClaim.sol:14,57,97,268); no setter or ERC-1271 path; claimActive true and signer has no code"
  claims: "ef524e5d96757107ebb480bff12d00872bc3208e69a8a2e30f85dbf9dc90cb9f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "12b86a127df3a7aa1172f130cb18468566d0c055ecec02aa0c3d9248a03f5836"
related: []
---

## What happens

This contract pays out SBEE token claims, and claims are open. Each claim needs an ECDSA signature from a claim signer fixed at deployment. If that signer's account takes real code, every claim fails. Claimants can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [claim](https://etherscan.io/address/0x233a922f203b2eb705b833cf147979556eae7a45#code) requires the recovered signer to equal CLAIM_SIGNER, an immutable set in the constructor.

## Reviewer notes

### Mechanism

claim (lines 75-130) builds ClaimOptions with msg.sender, hashes it with EIP-712 and recovers the signer with ECDSA.recover (line 268); line 97 requires it to equal CLAIM_SIGNER, an immutable set in the constructor (lines 14, 57). No function changes it; the contract is not upgradeable. At the block claimActive is true, the signer 0x889317e0e8e74d717c07c22bd65b714c7077e183 has no code and nonce 0, and the contract holds about 1.27e10 SBEE (unpriced). The owner (an EOA with nonce 34) can withdraw tokens with withdrawToken (lines 295-301). Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claim has none; it compares the ECDSA result directly (line 97).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA.recover, which forwards all gas.
- Ruled out: a closed path: claimActive is true at the block and the contract holds SBEE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
