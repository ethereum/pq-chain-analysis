---
id: composablestablepool-fcf77141-signed-shortcut-lost
format: 2
title: B-rETH-swETH-STABLE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  name: ComposableStablePool
  code: verified
  code_url: https://etherscan.io/address/0xfcf77141908aa22bfeac216123c5feb2531f373e#code
  copies: 40
  family: 0eb9d7a68e45b713b4e73484ab50a28f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  fn: symbol()(string)
  is: B-rETH-swETH-STABLE
  says: the token's symbol is B-rETH-swETH-STABLE
  for:
  - what
- id: supply
  call: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  fn: getActualSupply()(uint256)
  is: '20664928867255404'
  says: 'the pool token has holders at this address: it is in use here'
  for:
  - what
  - whose
- id: pool-id
  call: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  fn: getPoolId()(bytes32)
  is: '0xfcf77141908aa22bfeac216123c5feb2531f373e00000000000000000000054a'
  says: the address is a registered pool whose id starts with its own address
  for:
  - notes
- id: recovery
  call: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  fn: inRecoveryMode()(bool)
  is: 'true'
  says: the pool is in recovery mode at the block
  for:
  - what
- id: permit-fn
  selector: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-call
  source: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 51
  has: _ensureValidSignature(owner, structHash, _toArraySignature(v, r, s), deadline, Errors.INVALID_SIGNATURE);
  says: permit checks the holder's signature before anything else
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: _approve(owner, spender, value);
  says: permit sets an allowance over the holder's own tokens, with no other guard
  for:
  - what
  - whose
- id: recover
  source: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 88
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  line: 91
  has: return (recoveredAddress != address(0) && recoveredAddress == account);
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xfcf77141908aa22bfeac216123c5feb2531f373e'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 148
  - 149
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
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
- who: r-fcf77141, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer ComposableStablePool B-rETH-swETH-STABLE: permit ECDSA only (EOASignaturesValidator),
    approve stays; PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Balancer ComposableStablePool B-rETH-swETH-STABLE: permit ECDSA only (EOASignaturesValidator), approve stays; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "f55e6dec402026ccf3cbac56e6b69b20c108ac1e043b1d9abfad35eb0d0866e5"
related: []
---

## What happens

The B-rETH-swETH-STABLE pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The pool is in recovery mode; permit does not depend on it.

## Evidence

- [permit](https://etherscan.io/address/0xfcf77141908aa22bfeac216123c5feb2531f373e#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xfcf77141908aa22bfeac216123c5feb2531f373e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 38-54) builds the EIP-2612 struct hash with the holder's nonce and calls _ensureValidSignature (line 51), then sets the allowance with _approve(owner, spender, value) (line 53). _ensureValidSignature (EOASignaturesValidator.sol) calls _isValidSignature, which recovers the address with the ecrecover precompile (line 88) and accepts it only if it is non-zero and equals the holder (line 91); it then checks the deadline and increments the nonce. This is Balancer's own EOASignaturesValidator (Solidity 0.7), not an OpenZeppelin or Solady checker: ECDSA only, with no ERC-1271 branch and no code test. approve (ERC20.sol, lines 148-151) sets the caller's own allowance with no signature, so the act stays open by a direct call. The high-level ecrecover call forwards all gas, so nothing fails under EIP-8151 with nobody migrating. permit has no pause or recovery-mode guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 40 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and _isValidSignature has no such branch (lines 69-92).
- Ruled out: a closed path: permit has no pause or recovery-mode guard; the pool is not paused and is in recovery mode at the block, which only adds a proportional exit; holders exist (getActualSupply is 20,664,928,867,255,404).
- Ruled out: an unused address: this is the pool itself (its getPoolId starts with its own address), not an implementation behind proxies; the study's table counts 40 addresses with this code, each its own pool, none checked here.
- Ruled out: a rated issue beside the notice: the recovery forwards all gas and the dossier lists no replay for this code family.
- Ruled out: another signed function: permit is the only caller of _ensureValidSignature in this source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
