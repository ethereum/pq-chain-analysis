---
id: mamafi-a8603411-signed-shortcut-lost
format: 2
title: Mamafi permit stops for holders whose accounts take real code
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
  address: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  name: Mamafi
  code: verified
  code_url: https://etherscan.io/address/0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea#code
  copies: 6
  family: e9ef2886b7fd7aa1e44fbab1e742c3bd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: source
checks:
- id: name-line
  source: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  file: contracts/Mamafi.sol
  line: 12
  has: contract Mamafi is
  says: the verified source names the contract Mamafi
  for:
  - name
- id: code-here
  code: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  is: contract
  bytes: 11200
  says: the address runs its own 11,200 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: permit-body
  source: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: writes
  source: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: permit then writes the allowance it was signed for
  for:
  - notes
- id: approve-fn
  selector: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea'
  fn: totalSupply()(uint256)
  is: '500000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-a8603411, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mamafi: permit (ERC20Permit.sol line 49) hashes the EIP-2612 Permit struct with the owner nonce,
    recovers with ECDSA (line 64) and requires the signer to equal the owner (line 65), then writes the allowance
    (line 67); approve (ERC20.sol line 136) writes the caller''s own allowance. PQ-19, INFORMATIONAL: a holder whose
    account takes real code loses permit, approve keeps working, so nothing is locked. The refuter agreed with no
    objection and executed a real permit and an approve.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "a8a9cc260d7141632d07c8c38b1ab991f0e8132969cdf25b73d7149dc0263327"
related: []
---

## What happens

Mamafi sets a spender allowance by signed permit or by direct approve. The permit recovers the signature with ECDSA and requires it to equal the owner in the call. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea#code) recovers the signature with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0xa8603411ab4574ca38a3e3c9f367ff33ac69b5ea#code) sets the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol line 49) hashes the EIP-2612 Permit struct with the owner nonce, recovers the signer with ECDSA (line 64) and reverts unless it equals the owner (line 65), then writes the allowance (line 67). approve (@openzeppelin/contracts/token/ERC20/ERC20.sol line 136) sets the caller's own allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
