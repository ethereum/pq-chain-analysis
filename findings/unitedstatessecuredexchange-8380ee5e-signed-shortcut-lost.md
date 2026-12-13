---
id: unitedstatessecuredexchange-8380ee5e-signed-shortcut-lost
format: 2
title: USSE holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working for a holder whose account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8380ee5e2db7eb5334e3b0dfb15f837b99991dc4'
  name: UnitedStatesSecuredExchange
  code: verified
  code_url: https://etherscan.io/address/0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232#code
  proxy_of: '0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6ff232abd6522e8fa9c2363bd95579448604015f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that approve still works.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232'
  file: contracts/UnitedStatesSecuredExchange.sol
  lines:
  - 1662
  - 1663
  has: address signer = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover and requires it to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: setallow
  source: '0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232'
  file: contracts/UnitedStatesSecuredExchange.sol
  line: 1664
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's own allowance
  for:
  - what
  - whose
- id: approve
  source: '0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232'
  file: contracts/UnitedStatesSecuredExchange.sol
  lines:
  - 491
  - 494
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x8380ee5e2db7eb5334e3b0dfb15f837b99991dc4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit is live at the block and reaches the signature check
  for:
  - what
- id: running
  call: '0x8380ee5e2db7eb5334e3b0dfb15f837b99991dc4'
  fn: version()(string)
  is: 3.9.0
  says: the proxy runs the verified implementation, version 3.9.0
  for:
  - what
- id: not-final
  call: '0x8380ee5e2db7eb5334e3b0dfb15f837b99991dc4'
  fn: immutableFinalized()(bool)
  is: false
  says: the contract is not finalized, so the owner can still upgrade it
  for:
  - notes
- id: upgrade
  source: '0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232'
  file: contracts/UnitedStatesSecuredExchange.sol
  line: 1518
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner notFinalized {}
  says: the owner can upgrade until the contract is finalized
  for:
  - notes
- id: owner-live
  nonce: '0x6ff232abd6522e8fa9c2363bd95579448604015f'
  min: 738
  says: the owner account has sent 738 transactions
  for:
  - notes
- id: owner-eoa
  code: '0x6ff232abd6522e8fa9c2363bd95579448604015f'
  is: empty
  says: the owner account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8380ee5e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USSE token proxy (v3.9.0): permit accepts only an ECDSA signature from the holder, with no ERC-1271
    path; approve stays open as a direct call, and the owner can still upgrade. LOW to INFORMATIONAL: a migration
    notice for holders. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder, the implementation has no ERC-1271 selector, approve sets the caller's allowance with no signature, and the proxy runs the cited code. INFORMATIONAL fits a holder-side migration notice with a direct path open."
  claims: "662fec0534bf9e0f7da821e24887ea6723cbddd4ae207110345df13193d6c7c6"
related: []
---

## What happens

This token's permit sets a holder's allowance from an ECDSA signature that must recover to that holder. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232#code) recovers the signer with ecrecover and requires it to be the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x6a3044c8c3b8d258e1c54941beb84bd2c0b68232#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs UnitedStatesSecuredExchange version 3.9.0. permit (lines 1637-1665) builds the EIP-712 digest, rejects high-s and bad v, recovers the signer with ecrecover (line 1662), requires it to equal owner (line 1663) and calls _approve (line 1664). Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's permit reverts. approve (lines 491-494) and increaseAllowance set the caller's allowance directly. A permit call with a dummy signature at the block reverts on the signature check, so the path is live; trading is not open yet (tradingActive false), which gates transfers, not approvals. The owner, an account without code that has sent 738 transactions, can still upgrade: immutableFinalized is false and _authorizeUpgrade is onlyOwner notFinalized (line 1518).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation code holds no isValidSignature selector, and permit has no code-size branch (lines 1637-1665).
- Ruled out: a break with nobody migrating: permit uses Solidity's ecrecover, which forwards all gas, so no gas amount is fixed in the code.
- Ruled out: a signature relied on before it is checked: permit is checked in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
