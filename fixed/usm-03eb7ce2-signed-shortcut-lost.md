---
id: usm-03eb7ce2-signed-shortcut-lost
format: 2
title: USM holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  name: USM
  code: verified
  code_url: https://etherscan.io/address/0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 12981
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and addDelegateBySignature stop once their account takes real code; direct approve
  and addDelegate keep working.
evidence_level: source
checks:
- id: recover-permit
  source: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  file: USM.sol
  line: 826
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-permit
  source: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  file: USM.sol
  line: 828
  has: signer != address(0) && signer == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: recover-delegate
  source: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  file: USM.sol
  line: 921
  has: address signer = ecrecover(digest, v, r, s);
  says: addDelegateBySignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-delegate
  source: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  file: USM.sol
  line: 923
  has: signer != address(0) && signer == user,
  says: the recovered address must be the user
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  file: USM.sol
  line: 539
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adddelegate-body
  source: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  file: USM.sol
  lines:
  - 891
  - 893
  has: _addDelegate(msg.sender, delegate);
  says: addDelegate adds a delegate for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  fn: totalSupply()(uint256)
  is: '911707329051068591429'
  says: the token has a supply at the block
  for:
  - what
- id: supply-old
  call: '0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc'
  fn: totalSupply()(uint256)
  is: '911707329051068591429'
  at: 20000000
  says: the supply was the same at block 20,000,000, so nothing was minted or burned since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03eb7ce2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USM token (verified, no proxy, owner() reverts): permit and addDelegateBySignature compare the ECDSA-recovered
    address with the holder, no ERC-1271; approve and addDelegate act for the caller; supply unchanged since block
    20,000,000 (stated with two call checks); whose unestablished; the FUM token it deployed is a separate address.
    INFORMATIONAL PQ-19; refuter agreed.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: permit and addDelegateBySignature use ecrecover with signer==owner/user (USM.sol 826-828, 921-923); direct approve/addDelegate at 539/891; no ERC-1271 selectors."
  claims: "9ce32203e300261b492858b1d8c915da18acd826db2b663c346c11c9b9e2bf9d"
related: []
---

## What happens

USM lets a holder approve a spender or add a delegate by ECDSA signature or by a direct call. A holder whose account takes real code loses the signed paths; an EIP-7702 delegation keeps working. Its USM supply has not changed since block 20,000,000.

## Evidence

- [permit](https://etherscan.io/address/0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc#code) recovers the signer with ECDSA and requires it to equal the holder; addDelegateBySignature does the same for the user.
- [approve](https://etherscan.io/address/0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc#code) and [addDelegate](https://etherscan.io/address/0x03eb7ce2907e202bb70bae3d7b0c588573d3cecc#code) do the same acts from the caller's own address.

## Reviewer notes

### Mechanism

permit (USM.sol, lines 804-833) builds its digest and recovers the signer on line 826; the recovered address must equal the owner (line 828) before _approve sets the allowance. addDelegateBySignature (lines 901-928) recovers on line 921 and requires the user (line 923) before _addDelegate. approve (line 539) and addDelegate (line 891) do the same acts for msg.sender with no signature. Neither isValidSignature selector is in the code and neither function has a code-size branch, so under EIP-8151 an account with real code recovers nothing and both signed paths are refused; a delegated account still recovers. mint and fund carry a four-week trial deadline set in the constructor; burn, defund, approve and permit have none. The contract is not Ownable and has no proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for holders with code: neither selector is in the bytecode and the source of permit and addDelegateBySignature has no such branch.
- Ruled out: another signed function: the source has two ecrecover calls (lines 826 and 921), the scan counts two, and the code has no delegate-call.
- Ruled out: the FUM token this contract deployed (0xf04a5d82ff8a801f7d45e9c14cdcf73deff1a394) has its own permit and is a separate address with its own card, not part of this one.
- Ruled out: a closed path: the trial deadline stops only mint and fund; permit, approve and addDelegateBySignature have no deadline of that kind and the supply is non-zero.
- Ruled out: a failure under EIP-8151 alone: no replay of a real transaction is listed for this code and nothing here uses a fixed gas amount for the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
