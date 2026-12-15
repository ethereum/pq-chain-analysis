---
id: mystikovotetoken-16affa80-signed-shortcut-lost
format: 2
title: Permit and delegateBySig signatures stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit and delegateBySig stop for an owner with real code; the direct approve and delegate
  calls remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  name: MystikoVoteToken
  code: verified
  code_url: https://etherscan.io/address/0x16affa80c65fd7003d40b24edb96f77b38ddc96a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate with direct calls before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: contracts/token/MystikoVoteToken.sol
  line: 10
  has: contract MystikoVoteToken is
  says: the contract's name
  for:
  - name
- id: permit-hdr
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: function permit(
  says: the permit function header
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: permit compares the recovered signer with owner
  for:
  - evidence-1
- id: permit-body
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts if it differs from owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: approve-hdr
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 132
  has: function approve(
  says: the direct approve header
  for:
  - action
  - evidence-2
  - what
- id: approve-do
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 134
  has: _approve(owner, spender, value);
  says: the direct call approves
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  fn: totalSupply()(uint256)
  args: []
  is: '60784992145432273095380000'
  says: total supply at the block
  for:
  - what
- id: approve-owner
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 133
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  for:
  - evidence-2
- id: dbs-hdr
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 142
  has: function delegateBySig(
  says: the delegateBySig header
  for:
  - evidence-3
  - what
- id: dbs-body
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 142
  - 161
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA then delegates for it
  for:
  - evidence-3
  - justification
  - what
- id: delegate-hdr
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 134
  has: function delegate(
  says: the direct delegate header
  for:
  - action
  - evidence-3
  - what
- id: delegate-do
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 136
  has: _delegate(account, delegatee);
  says: the direct call delegates for the caller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecrec
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the underlying recovery is ecrecover
  for:
  - evidence-1
  - evidence-3
  - what
- id: delegate-owner
  source: '0x16affa80c65fd7003d40b24edb96f77b38ddc96a'
  file: ../../node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 135
  has: address account = _msgSender();
  says: delegate takes the account from the caller
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x16affa80, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Signed permit and delegateBySig stop for an owner with real code; the direct
    approve and delegate calls remain.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 44-67, signer != owner line 62) and delegateBySig (Votes.sol 142-161) recover via ECDSA/ecrecover; 1626ba7e absent; direct approve/delegate lines checked."
  claims: "073ae58c71231cfe0382e8921c14ab190fec742c6f87b1a7dc85d3b70f573dec"
related: []
---

## What happens

permit and delegateBySig recover the signer with ECDSA; the code has no ERC-1271 selector. An owner whose account takes real code loses both; the direct approve and delegate calls still do the act. Total supply reads 60784992145432273095380000.

## Evidence

- [permit](https://etherscan.io/address/0x16affa80c65fd7003d40b24edb96f77b38ddc96a#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x16affa80c65fd7003d40b24edb96f77b38ddc96a#code) sets owner to the caller (owner = _msgSender()) and then approves.
- [delegateBySig](https://etherscan.io/address/0x16affa80c65fd7003d40b24edb96f77b38ddc96a#code) recovers the signer with ECDSA; [delegate](https://etherscan.io/address/0x16affa80c65fd7003d40b24edb96f77b38ddc96a#code) delegates for the caller.

## Reviewer notes

### Mechanism

permit-body and dbs-body show ECDSA recovery then the act; no1271 shows the selector absent; approve-do and delegate-do show the direct calls; supply reads the total supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the 1626ba7e selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
