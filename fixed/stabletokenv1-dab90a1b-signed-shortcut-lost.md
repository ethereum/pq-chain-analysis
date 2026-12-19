---
id: stabletokenv1-dab90a1b-signed-shortcut-lost
format: 2
title: Permits and signed transfers stop for holders that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Holders with real code lose permit and signed transfers but keep approve and transfer, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdab90a1b8f27555355df9b86f298f0572935982c'
  name: StableTokenV1
  code: verified
  code_url: https://etherscan.io/address/0x97bf66452ae171e1748bcb5d0013b73431536681#code
  proxy_of: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbe1642481d4874aa1c0eea2234b59f0b614c3420'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permits and signed transfers stop once their account takes real code; approve and transfer
  still work.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.2.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bytes
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: src/StableTokenV1.sol
  line: 252
  has: permit(owner, spender, value, deadline, v, r, s);
  says: the bytes overload of permit decodes the signature and calls the ECDSA permit
  for:
  - what
- id: auth-ecdsa
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: src/libraries/EIP3009.sol
  line: 333
  has: if (signer != ECDSA.recover(_hashTypedDataV4(structHash), v, r, s)) {
  says: signed transfer, receive and cancel authorizations require an ECDSA recovery equal to the payer or authorizer
    named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: auth-transfer
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: src/libraries/EIP3009.sol
  lines:
  - 176
  - 177
  has: _transfer(from, to, value);
  says: a valid transferWithAuthorization moves the payer's tokens
  for:
  - what
- id: ecdsa-zero
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: dependencies/@openzeppelin-contracts-5.2.0/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery becomes an error, so the signed call reverts for a holder with real code
  for:
  - what
- id: approve
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.2.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.2.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 126
  - 129
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: src/StableTokenV1.sol
  lines:
  - 170
  - 182
  has: whenNotPaused
  says: every balance change, signed or direct, passes the pause check
  for:
  - what
- id: upgrade-gate
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: src/StableTokenV1.sol
  lines:
  - 70
  - 72
  has: onlyRole(UPGRADER_ROLE)
  says: an upgrade needs UPGRADER_ROLE
  for:
  - notes
- id: unpause
  source: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  file: src/StableTokenV1.sol
  line: 130
  has: function unpause() public onlyRole(PAUSER_ROLE) {
  says: a PAUSER_ROLE holder can unpause
  for:
  - notes
- id: impl-slot
  storage: '0xdab90a1b8f27555355df9b86f298f0572935982c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  says: the proxy's EIP-1967 implementation slot names StableTokenV1
  for:
  - evidence-1
  - what
- id: supply
  call: '0xdab90a1b8f27555355df9b86f298f0572935982c'
  fn: totalSupply()(uint256)
  args: []
  is: 119295000000
  says: the token is set up and has a supply
  for:
  - notes
- id: not-paused
  call: '0xdab90a1b8f27555355df9b86f298f0572935982c'
  fn: paused()(bool)
  args: []
  is: false
  says: transfers and approvals are not paused, so the signed paths are live
  for:
  - what
- id: no-1271
  bytecode: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x97bf66452ae171e1748bcb5d0013b73431536681'
  has: 0b135d3f
  absent: true
  says: nor the ERC-1271 selector in its shifted form
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-dab90a1b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the StableTokenV1 proxy''s permit and EIP-3009
    authorizations recover the holder with ECDSA only, beside the direct approve and transfer. Live: not paused
    at the block. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:66-67) and EIP3009 _requireValidSignature (EIP3009.sol:333) need ECDSA = holder, no 1271; approve/transfer act for caller; paused() false at block"
  claims: "fc6e4e3cc0bb25b518088a601f1f713dbbcc1f371e31460c7d0ca8df95fa82f0"
related: []
---

## What happens

This token's permit and signed transfer authorizations accept only an ECDSA signature that recovers to the holder. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working. Approve and transfer by direct call still work, and transfers are not paused.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x97bf66452ae171e1748bcb5d0013b73431536681#code) compare an ECDSA recovery with the holder named in the call.
- [approve and transfer](https://etherscan.io/address/0x97bf66452ae171e1748bcb5d0013b73431536681#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The proxy runs StableTokenV1. permit (ERC20PermitUpgradeable.sol lines 49-72, bytes overload StableTokenV1.sol 243-253) recovers with ECDSA and requires the owner named in the call. transferWithAuthorization, receiveWithAuthorization and cancelAuthorization (EIP3009.sol lines 110-314) call _requireValidSignature (lines 326-336), which compares an ECDSA recovery with from or authorizer. The ECDSA library reverts on an empty recovery (ECDSA.sol 148-150). The recovery runs when the permit or authorization is used, so one signed before migrating fails too. approve, transfer and transferFrom (ERC20Upgradeable.sol 126-177) act for msg.sender. The only global guard on either path is the pause check in _update and _approve (StableTokenV1.sol 170-206); a PAUSER_ROLE holder can unpause (line 130). Upgrades need UPGRADER_ROLE (lines 70-72).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature, 1626ba7e or SignatureChecker in the source, and neither 1626ba7e nor 0b135d3f in the implementation's code.
- Ruled out: a stored or replaceable signer: every recovery is compared with the holder named in the call.
- Ruled out: this address not in use: the proxy's implementation slot names StableTokenV1 and it has a token supply; the implementation itself was removed as not in use at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
