---
id: sushitoken-078d2653-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose vote delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Only the signed delegation stops for holders with real code; they can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c'
  name: SushiToken
  code: verified
  code_url: https://etherscan.io/address/0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c#code
  copies: 52
  family: 50406c445187d9a59e5432a100c37b17
  upgradeable: 'no'
  admin: '0xa33e3c7c67335039125e910e25f49aac740dc985'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate by calling delegate from your own account once it holds real code, instead of signing.
evidence_level: source
checks:
- id: sig
  source: '0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c'
  file: SushiToken.sol
  lines:
  - 873
  - 877
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ECDSA and delegates its votes
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c'
  file: SushiToken.sol
  lines:
  - 824
  - 826
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c'
  file: SushiToken.sol
  line: 767
  has: function mint(address _to, uint256 _amount) public onlyOwner
  says: the owner can mint tokens
  for:
  - what
- id: supply
  call: '0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c'
  fn: owner()(address)
  is: '0xa33e3c7c67335039125e910e25f49aac740dc985'
  says: the owner is set
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-078d2653-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: delegateBySig (lines 837-878) builds an EIP-712 digest, recovers the signatory with ecrecover,
    checks its nonce and the expiry, and calls _delegate(signatory, delegatee). delegate (lines 824-826) calls _delegate(msg.sender,
    delegatee). Under EIP-8151 a holder with real code is not recovered, so only the signed path is lost. totalSupply
    is 0 at the block; mint is onlyOwner and the owner is set. INFORMATIONAL PQ-19 (was LOW), as the author found
    and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source-verified: delegateBySig recovers only via ecrecover and delegate() gives the same act directly, so PQ-19 migration-notice INFORMATIONAL fits; no-supply and owner facts check out."
  claims: "2269ef56785c7996922588989233846c12b457eda37417e85bba55127ed65f3d"
related: []
---

## What happens

This token lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working. No tokens exist at the block, though the owner can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x078d2653fa1e4592a011b3a2a780bde3df1f5e5c#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (lines 837-878) builds an EIP-712 digest, recovers the signatory with ecrecover, checks its nonce and the expiry, and calls _delegate(signatory, delegatee). delegate (lines 824-826) calls _delegate(msg.sender, delegatee). Under EIP-8151 a holder with real code is not recovered, so only the signed path is lost. totalSupply is 0 at the block; mint is onlyOwner and the owner is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 52 addresses run this code.
- Ruled out: an ERC-1271 path: delegateBySig has none (lines 837-878).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas.
- Ruled out: a lost right: delegate gives the same act by a direct call (lines 824-826).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
