---
id: timelocknontransferablepool-29adbfec-signed-shortcut-lost
format: 2
title: Signed approvals and delegations stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit and delegateBySig recover with ECDSA and no ERC-1271 selector; approve and delegate remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  name: TimeLockNonTransferablePool
  code: verified
  code_url: https://etherscan.io/address/0x29adbfecb735829413dc436d63cf0673a56ae0a0#code
  copies: 3
  family: 987cc7bc7cf743521658ab49463f17aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: cname
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: contract TimeLockNonTransferablePool is
  says: the contract declaration
  line: 3168
  for:
  - name
- id: permith
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: function permit(
  says: permit header
  line: 1323
  for:
  - justification
  - what
- id: permitbody
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: function permit(
  says: the whole permit function
  lines:
  - 1323
  - 1342
  for:
  - evidence-1
- id: psig
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA
  line: 1338
  for:
  - evidence-1
  - justification
  - what
- id: pcmp
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: require(signer == owner
  says: permit requires the recovered signer to equal the owner argument
  line: 1339
  for:
  - evidence-1
  - justification
  - what
- id: papp
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: _approve(owner, spender, value);
  says: permit approves for the owner
  line: 1341
  for:
  - what
- id: approveh
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: function approve(address spender, uint256 amount)
  says: approve header
  line: 693
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: _approve(_msgSender(), spender, amount);
  says: approve approves for the caller
  line: 694
  for:
  - action
  - what
- id: dbsh
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: function delegateBySig(
  says: delegateBySig header
  line: 1754
  for:
  - justification
  - what
- id: dbsbody
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: function delegateBySig(
  says: the whole delegateBySig function
  lines:
  - 1754
  - 1771
  for:
  - evidence-2
- id: dsig
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  line: 1763
  for:
  - evidence-2
  - justification
  - what
- id: ddel
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: return _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered signer
  line: 1770
  for:
  - evidence-2
  - what
- id: delegateh
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: function delegate(address delegatee)
  says: delegate header
  line: 1747
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  has: return _delegate(_msgSender(), delegatee);
  says: delegate delegates for the caller
  line: 1748
  for:
  - action
  - what
- id: noerc
  bytecode: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: ecr
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  line: 1089
  has: address signer = ecrecover(hash, v, r, s);
  says: the v, r, s overload of tryRecover calls ecrecover
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: rcv
  source: '0x29adbfecb735829413dc436d63cf0673a56ae0a0'
  file: TimeLockNonTransferablePool.sol
  line: 1107
  has: tryRecover(hash, v, r, s);
  says: the v, r, s overload of recover calls that tryRecover
  for:
  - evidence-1
  - evidence-2
  - justification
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
- who: r-0x29adbfec, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit and delegateBySig recover with ECDSA and no ERC-1271 selector; approve
    and delegate remain.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (L1338-1339) and delegateBySig (L1763-1770) recover via ECDSA/ecrecover (L1089, L1107); 1626ba7e absent; approve/delegate (L694, L1748) are direct twins; totalSupply 0."
  claims: "f8f79c8c32ffb8c0192fcf23ec04cbb5c808fb6baeace7154f6c2a109d0ef470"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, then approves; delegateBySig recovers a signer and delegates for it. The runtime code has no ERC-1271 selector. The holder's own approve and delegate calls do the same acts. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x29adbfecb735829413dc436d63cf0673a56ae0a0#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x29adbfecb735829413dc436d63cf0673a56ae0a0#code) recovers the signer with ECDSA and delegates for it.

## Reviewer notes

### Mechanism

permitbody, psig, pcmp and papp show permit; dbsbody, dsig and ddel show delegateBySig; approve and delegate show the direct calls; noerc shows the selector absent from the runtime code. ecr and rcv show the library's ecrecover call reached by both.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: supply shows total supply reads 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
