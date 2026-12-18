---
id: timingtoken-b6375709-signed-shortcut-lost
format: 2
title: TIMING holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving its account to real code; delegate by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  name: TimingToken
  code: verified
  code_url: https://etherscan.io/address/0xb63757092d2c538bfe974f8404241aa0be86b67c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95fd813dfe7e97301fba1736232ee4d6a45f10d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  file: TimingToken.sol
  lines:
  - 928
  - 932
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ECDSA and delegates its votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-body
  source: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  file: TimingToken.sol
  lines:
  - 879
  - 881
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  file: TimingToken.sol
  line: 805
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: the owner can mint new tokens
  for:
  - what
- id: sig-fn
  selector: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero at this block
  for:
  - what
- id: symbol
  call: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  fn: symbol()(string)
  is: TIMING
  says: the token's symbol is TIMING
  for:
  - what
- id: owner
  call: '0xb63757092d2c538bfe974f8404241aa0be86b67c'
  fn: owner()(address)
  is: '0x95fd813dfe7e97301fba1736232ee4d6a45f10d2'
  says: the owner at this block
  for:
  - what
- id: owner-code
  code: '0x95fd813dfe7e97301fba1736232ee4d6a45f10d2'
  is: contract
  says: the owner is a contract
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
- who: r-b6375709, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9d03ef90be64ea54eb713b5d092a8608af7494b245ae61aa9a26846e8cea24b9"
related: []
---

## What happens

The TIMING token lets a holder delegate its votes with an ECDSA-signed message or with a direct delegate call. A holder whose account takes real code can no longer delegate by signature; an EIP-7702 delegation keeps working. Its supply is zero at this block; only its owner, a contract, can mint.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xb63757092d2c538bfe974f8404241aa0be86b67c#code) recovers the signer with ECDSA and delegates its votes; the code never asks the holder's account.
- [delegate](https://etherscan.io/address/0xb63757092d2c538bfe974f8404241aa0be86b67c#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

delegateBySig (lines 892-933) builds an EIP-712 digest, recovers the signatory with ecrecover (line 928), requires it non-zero, its nonce to match and the expiry not passed (lines 929-931), then delegates the signatory's votes (line 932). There is no pause flag, role or modifier on this path. delegate (lines 879-881) does the same for msg.sender without a signature. The code holds neither ERC-1271 selector, so under EIP-8151 an account with real code recovers no address and cannot delegate by signature; a delegated EIP-7702 account still recovers. totalSupply is 0 at the block, so no votes exist today; mint is onlyOwner (line 805) and owner() is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code.
- Ruled out: another signed function: delegateBySig is the only ecrecover in the source; there is no permit.
- Ruled out: a gas amount fixed in code: ecrecover is called through Solidity with all gas forwarded, so nothing breaks with nobody migrating.
- Ruled out: a proxy or unused copy: the address is the token itself (not a proxy per the tool) and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
