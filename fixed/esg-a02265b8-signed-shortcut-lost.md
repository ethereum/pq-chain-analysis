---
id: esg-a02265b8-signed-shortcut-lost
format: 2
title: ESG holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way to delegate, and only by moving its account to real code; delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  name: ESG
  code: verified
  code_url: https://etherscan.io/address/0xa02265b8d60aacdddfd384b15afe484ca2d7b283#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: sigfn
  source: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  file: contracts/ESG.sol
  line: 164
  has: function delegateBySig(address delegatee, uint nonce, uint expiry, uint8 v, bytes32 r, bytes32 s) external
    {
  says: delegateBySig takes an ECDSA signature
  for:
  - what
- id: recover
  source: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  file: contracts/ESG.sol
  line: 168
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-delegate
  source: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  file: contracts/ESG.sol
  line: 172
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: direct-delegate
  source: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  file: contracts/ESG.sol
  lines:
  - 151
  - 152
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: delegate-fn
  selector: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  fn: delegate(address)
  says: the deployed code has the direct delegate function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: holder-balance
  call: '0xa02265b8d60aacdddfd384b15afe484ca2d7b283'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55fbbeefc849ee9d66aae077a538025559bd20ad'
  is: '48530600000000000000000000'
  says: 'the account that received the whole supply at deployment holds less than all of it: tokens are held by
    users'
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a02265b8, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ESG, a Compound-style token. delegateBySig takes only the holder''s ECDSA signature; delegate stays
    open. PQ-19, INFORMATIONAL. The refuter agrees. Refiled unchanged: the gate could not read its source before,
    which only Etherscan has.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig uses plain ecrecover, the token's only signed function; delegate does the same by a direct call: PQ-19, INFORMATIONAL."
  claims: "2a1c8422885b4fc40a4a6e9ff393d8a57edb218cd987364a413e9eb08372818c"
related: []
---

## What happens

The ESG token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xa02265b8d60aacdddfd384b15afe484ca2d7b283#code) recovers the signer with ecrecover and delegates its votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xa02265b8d60aacdddfd384b15afe484ca2d7b283#code) sets the caller's own delegate without a signature.

## Reviewer notes

### Mechanism

delegateBySig (contracts/ESG.sol, lines 164-173) builds an EIP-712 digest, recovers the signatory with ecrecover (line 168), requires a nonzero result and the signatory's nonce, and calls _delegate(signatory, delegatee) (line 172). delegate (lines 151-152) calls _delegate(msg.sender, delegatee). Under EIP-8151 the recovery returns no address for an account with real code, so its signed delegations are refused; a delegated EIP-7702 account still recovers. Under the amended text a holder's wallet that vouches restores the signed path. Nothing is locked: transfers, approvals and delegation remain open by direct calls. The contract has no owner and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for signers with code: neither isValidSignature selector is in the runtime code, and delegateBySig has no such branch (lines 164-173).
- Ruled out: another signed function: the source has no permit; delegateBySig is the only function that recovers a signature.
- Ruled out: an unused address: the code appears at block 23,496,407, where the whole 49,000,000 ESG supply is minted to 0x55fbbeefc849ee9d66aae077a538025559bd20ad, which holds 48,530,600 ESG at block 26,438,999, so tokens have moved.
- Ruled out: a fault that breaks with nobody migrating: the recovery gets all the gas (a plain ecrecover in Solidity 0.5).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
