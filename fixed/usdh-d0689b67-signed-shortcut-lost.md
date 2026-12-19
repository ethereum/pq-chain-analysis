---
id: usdh-d0689b67-signed-shortcut-lost
format: 2
title: USDh permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks ECDSA only; a holder whose account takes real code loses it but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7'
  name: USDh
  code: verified
  code_url: https://etherscan.io/address/0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7#code
  copies: 2
  family: 2816d218b083b106574d44d26e4df1e1
  upgradeable: 'no'
value:
  usd: 50
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops for accounts with real code; approve directly, or use signed transfers via
  ERC-1271.
evidence_level: source
checks:
- id: permit
  source: '0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 126
  - 128
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
  - what
- id: sigcheck
  source: '0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 23
  - 27
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: signed transfers ask a signer with code through ERC-1271
  for:
  - action
- id: paused
  call: '0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7'
  fn: totalSupply()(uint256)
  is: '50000000'
  says: supply is 50 USDh (6 decimals)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d0689b67-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (ERC20Permit.sol, lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover
    and reverts unless it equals owner; it has no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for
    an owner with real code, so permit reverts for it. approve (ERC20.sol line 126) sets the same allowance from
    msg.sender. The EIP-3009 transfers (transferWithAuthorization, receiveWithAuthorization) verify with SignatureChecker.isValidSignatureNow,
    which asks ERC-1271 with the full signature when the signer has code, so they are not affected. INFORMATIONAL
    PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ECDSA only and requires signer == owner, and approve gives the same act directly, which is PQ-19 and INFORMATIONAL. I read the verified source: the EIP-3009 transfers use SignatureChecker with ERC-1271, so the action holds. The checks pass at the block."
  claims: "e58b705cd935ca932378f54c33a73ffdbbe87c9d1536309e758f5136975d78c1"
related: []
---

## What happens

USDh lets a holder approve a spender by an ECDSA-signed permit, or directly with approve. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. At the block the token is not paused and its supply is 50 USDh.

## Evidence

- [permit](https://etherscan.io/address/0xd0689b677a3ced7e93a8e2ccab105b502e6e42b7#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals owner; it has no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for it. approve (ERC20.sol line 126) sets the same allowance from msg.sender. The EIP-3009 transfers (transferWithAuthorization, receiveWithAuthorization) verify with SignatureChecker.isValidSignatureNow, which asks ERC-1271 with the full signature when the signer has code, so they are not affected.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: EIP-3009 signed transfers: SignatureChecker asks ERC-1271 first for a signer with code (SignatureChecker.sol lines 22-29, USDh.sol line 954).
- Ruled out: fixed gas: ECDSA.recover calls the precompile with all gas (library code, no constant).
- Ruled out: A second address runs the same code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
