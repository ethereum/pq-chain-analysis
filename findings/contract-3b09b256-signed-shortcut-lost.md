---
id: contract-3b09b256-signed-shortcut-lost
format: 2
title: YT-cDAI-29DEC2022 holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b09b256308534b7a037133edfc205e8e725577e'
  name: "PendleFutureYieldToken"
  code: verified
  code_url: https://etherscan.io/address/0x3b09b256308534b7a037133edfc205e8e725577e#code
  copies: 10
  family: a3a51342d235bb940d38397bf1ad8a10
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0x3b09b256308534b7a037133edfc205e8e725577e'
  is: contract
  bytes: 6092
  says: the address holds contract code of 6,092 bytes, not a proxy
  for:
  - notes
- id: permit-fn
  selector: '0x3b09b256308534b7a037133edfc205e8e725577e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x3b09b256308534b7a037133edfc205e8e725577e'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover-cmp
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 6001600160a01b03811615801590610adb5750886001600160a01b0316816001600160a01b0316145b610b2057
  says: permit requires the recovered address to be nonzero and equal to the owner argument before approving
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 494e56414c49445f5349474e4154555245
  says: the code holds the INVALID_SIGNATURE revert of permit
  for:
  - evidence-1
- id: ecrecover
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 602081039080840390855afa158015
  says: the ECDSA library staticcalls the precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: approve-body
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 5b600061056561055e610c67565b8484610c6b56
  says: approve calls the internal approve with the sender returned by 0x0c67
  for:
  - action
  - evidence-2
  - justification
- id: sender
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 5b339056
  says: the sender helper returns CALLER
  for:
  - notes
- id: no-1271
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b09b256308534b7a037133edfc205e8e725577e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x3b09b256308534b7a037133edfc205e8e725577e'
  fn: totalSupply()(uint256)
  is: '250552713684'
  says: 'the token has a supply at this address: holders still hold it'
  for:
  - what
  - whose
- id: held
  call: '0x3b09b256308534b7a037133edfc205e8e725577e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3b09b256308534b7a037133edfc205e8e725577e'
  is: '0'
  says: 'the token holds none of itself: the supply is its holders'''
  for:
  - whose
- id: symbol
  call: '0x3b09b256308534b7a037133edfc205e8e725577e'
  fn: symbol()(string)
  is: YT-cDAI-29DEC2022
  says: the token's symbol is YT-cDAI-29DEC2022
  for:
  - what
- id: expiry
  call: '0x3b09b256308534b7a037133edfc205e8e725577e'
  fn: expiry()(uint256)
  is: '1672272000'
  says: the token's expiry is 2022-12-29 00:00 UTC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b09b256, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YT-cDAI-29DEC2022 (unverified, bytecode): permit recovers with ECDSA and requires the holder,
    no ERC-1271 or code-size branch; approve is direct. Expired 2022-12-29 but supply remains and permit checks
    only its own deadline. PQ-19 notice, INFORMATIONAL (was LOW); candidate on bytecode. Refuter agreed.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit compares the ecrecover result with the holder, no ERC-1271 selector; approve direct; checks pass"
  claims: "bd5093bd84f304f597c3d2e601901d6f2caae1470d47982c31642e28f0d86475"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's owner-bound recovery with all-gas precompile, both absent ERC-1271 selectors, the direct approve and the live supply are all checked at the block"
  claims: "1fc50248cd2c4e9631b04566035a98507fc62ba338b0268be8e6e672b77a94bf"
related: []
---

## What happens

The YT-cDAI-29DEC2022 token, which expired on 29 December 2022 and still has a supply, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3b09b256308534b7a037133edfc205e8e725577e#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x3b09b256308534b7a037133edfc205e8e725577e#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The code at this address was read from its bytecode. permit (selector 0xd505accf) jumps to 0x097e: it requires the deadline to be at or after the block time (0x097e-0x0986, revert PERMIT_EXPIRED), increments the holder's nonce, builds the EIP-712 digest with the domain separator fixed in code, and calls the ECDSA library (0x1196), which staticcalls the precompile with all remaining gas (0x1291-0x1292) and reverts 'ECDSA: invalid signature' on a zero result. At 0x0ab3-0x0adf the recovered address must be nonzero and equal the owner argument, else INVALID_SIGNATURE; then the shared internal approve (0x0c6b) sets the allowance. approve (0x095ea7b3) jumps to 0x0551, which calls the same internal approve with msg.sender (0x0c67: CALLER). No other gate (expiry, pause, forge) is read on the permit path. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for it; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: another signed function: the code has one staticcall (the ECDSA library's), reached from permit; the two other calls are plain calls, and the scan counts one recovery site.
- Ruled out: a fixed gas amount: the staticcall forwards GAS (0x1291), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused copy or implementation: the code is not a proxy, it holds its own name, symbol, expiry and domain separator, and totalSupply() is 250,552,713,684 base units at the block; its 9 code-family peers are other Pendle yield tokens with their own state, each its own row.
- Ruled out: the token's expiry closing permit: permit reads only the deadline, never expiry(), so the signed path stays open after 29 December 2022.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
