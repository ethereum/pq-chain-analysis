---
id: wrappedbalancerpooltoken-27ad56b2-signed-shortcut-lost
format: 2
title: wTEST holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  name: WrappedBalancerPoolToken
  code: verified
  code_url: https://etherscan.io/address/0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 134
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: name
  call: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  fn: name()(string)
  is: Wrapped DO NOT USE - Mock Stable Pool
  says: the token names itself a wrapped mock pool not to be used
  for:
  - what
- id: bpt
  call: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  fn: balancerPoolToken()(address)
  is: '0x95BC5CA62Ed018b5206342479ded82e18e46dcbf'
  says: the wrapper wraps this Balancer pool token
  for:
  - what
- id: supply
  call: '0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c'
  fn: totalSupply()(uint256)
  is: 0
  says: no wrapped tokens exist at the block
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
- who: r-27ad56b21, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wrapped Balancer pool token (a mock, ''Wrapped DO NOT USE - Mock Stable Pool''): permit is ECDSA.recover
    only, no ERC-1271, approve stays open; supply 0 but the Vault can still mint, so the path is open: PQ-19 INFORMATIONAL
    notice. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover == owner (ERC20Permit.sol:61-62), no isValidSignature selector; approve sets the caller's allowance (ERC20.sol:132-134); supply 0 read at the block"
  claims: "05ed16bd8b5bd01c4dc80a4b80d60e0922546ce6e5894f7bf0532fd0712a8950"
related: []
---

## What happens

This test wrapper of a Balancer pool token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No wrapped tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x27ad56b2bfcb923091d80ca2d657aeba5ac3121c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 61) and requires it to equal the owner (line 62) before setting the allowance. approve (ERC20.sol, line 132) sets the caller's own allowance with no signature. The wrapper itself (WrappedBalancerPoolToken.sol) adds mint, burn and burnFrom, which act on msg.sender and allowances, with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. At the block the wrapper's supply is 0, the wrapped pool token (named DO NOT USE - Mock Stable Pool) has supply 0, and the wrapper holds none of it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the isValidSignature(bytes32,bytes) selector is absent from the code, and permit has no such branch.
- Ruled out: another signed function: no other function in the verified source recovers a signature.
- Ruled out: a proxy or implementation: the tool found no proxy slots and no DELEGATECALL; the study's copy table lists no other runner of this code.
- Ruled out: a rated issue: OpenZeppelin ECDSA.recover calls the precompile with all gas, so no fixed gas amount fails under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
