---
id: florencefinancemedicitoken-ff61d4a5-signed-shortcut-lost
format: 2
title: FFM token holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; approve stays open, and no account but the token itself
  holds FFM.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff61d4a50652481238957b1677f1391eeadaaffe'
  name: FlorenceFinanceMediciToken
  code: verified
  code_url: https://etherscan.io/address/0x0c3fec55589904256f65e584fd57cd2dba7c2a14#code
  proxy_of: '0x0c3fec55589904256f65e584fd57cd2dba7c2a14'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5620fd6284499a8c768d54590cd892ed43370757'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call from any holder account that takes real code; its permit signatures
  stop working.
evidence_level: source
checks:
- id: recover
  source: '0x0c3fec55589904256f65e584fd57cd2dba7c2a14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x0c3fec55589904256f65e584fd57cd2dba7c2a14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 72
  - 74
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner before the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0c3fec55589904256f65e584fd57cd2dba7c2a14'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x0c3fec55589904256f65e584fd57cd2dba7c2a14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x0c3fec55589904256f65e584fd57cd2dba7c2a14'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - what
- id: supply
  call: '0xff61d4a50652481238957b1677f1391eeadaaffe'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1,000,000,000 FFM
  for:
  - evidence-2
  - justification
  - what
- id: selfbal
  call: '0xff61d4a50652481238957b1677f1391eeadaaffe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xff61d4a50652481238957b1677f1391eeadaaffe'
  is: '1000000000000000000000000000'
  says: the token's own address holds the whole supply
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ff61d4a5, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the Florence Finance Medici token proxy accepts permit
    only on an ECDSA signature equal to the owner, with no ERC-1271 path; approve works directly. Today the token''s
    own address holds the whole capped supply, so no holder is affected, but a live Safe-owned ProxyAdmin can upgrade
    it. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "fa829c8906af2465a654f4c7be09f0f9d1b2006678a036119c394496a1aeb691"
related: []
---

## What happens

The FFM token approves a spender on the holder's ECDSA permit signature or on a direct approve call. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps both. The token's own address holds the whole supply; no other account holds FFM.

## Evidence

- [permit](https://etherscan.io/address/0x0c3fec55589904256f65e584fd57cd2dba7c2a14#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the caller's allowance.
- [The token's balance of itself](https://etherscan.io/token/0xff61d4a50652481238957b1677f1391eeadaaffe?a=0xff61d4a50652481238957b1677f1391eeadaaffe) equals its total supply, 1,000,000,000 FFM.

## Reviewer notes

### Mechanism

The proxy runs FlorenceFinanceMediciToken, an OpenZeppelin ERC20PermitUpgradeable token. permit (draft-ERC20PermitUpgradeable.sol, lines 56-75) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover (line 152), and requires the signer to equal owner before setting the allowance. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable.sol, lines 141-145) sets the same allowance from msg.sender with no signature, so the act stays open by a direct call. At the block totalSupply equals the cap and equals the token's balance of its own address, so every other balance is zero; mint is capped (ERC20CappedUpgradeable.sol, line 41).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the implementation has no isValidSignature selector 0x1626ba7e.
- Ruled out: unused implementation: this address is the initialized proxy (slot 0 is 1), whose implementation slot points at 0x0c3fec55589904256f65e584fd57cd2dba7c2a14.
- Ruled out: a closed path: permit still runs today; the ProxyAdmin 0x5620fd6284499a8c768d54590cd892ed43370757 is owned by 0xd04ec64d410bbb2627c512d6da67fa8a5ff1af64, a contract (a Safe-style proxy), which can upgrade the token, so the dormant supply is not shown closed for good.
- Ruled out: breaks by itself: permit forwards all gas to the recovery, no fixed gas amount; no replay was available for this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
