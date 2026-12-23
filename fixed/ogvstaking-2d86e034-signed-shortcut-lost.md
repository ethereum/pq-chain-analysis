---
id: ogvstaking-2d86e034-signed-shortcut-lost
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
  address: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  name: OgvStaking
  code: verified
  code_url: https://etherscan.io/address/0x2d86e0342a0d263dff712cd0aa96d075f61974ed#code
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
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: contracts/OgvStaking.sol
  has: contract OgvStaking is
  says: the contract's name
  line: 18
  for:
  - name
- id: permit-hdr
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: function permit(
  says: the permit function header
  line: 49
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then approves
  lines:
  - 49
  - 68
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/draft-ERC20Permit.sol
  has: require(signer == owner,
  says: permit requires the recovered signer to equal owner
  line: 65
  for:
  - evidence-1
  - justification
- id: approve-hdr
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: function approve(
  says: the direct approve header
  line: 136
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  line: 137
  for:
  - evidence-2
- id: approve-do
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  has: _approve(owner, spender, amount);
  says: the direct call approves
  line: 138
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dbs-hdr
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  has: function delegateBySig(
  says: the delegateBySig header
  line: 133
  for:
  - evidence-3
  - what
- id: dbs-body
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA, then delegates for it
  lines:
  - 133
  - 150
  for:
  - evidence-3
  - justification
  - what
- id: dbs-act
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered signer
  line: 149
  for:
  - evidence-3
- id: delegate-hdr
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  has: function delegate(
  says: the direct delegate header
  line: 126
  for:
  - action
  - evidence-3
  - what
- id: delegate-do
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Votes.sol
  has: _delegate(_msgSender(), delegatee);
  says: the direct call delegates for the caller
  line: 127
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecrec
  source: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the underlying recovery is ecrecover
  line: 169
  for:
  - evidence-1
  - evidence-3
  - what
- id: no1271
  bytecode: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x2d86e0342a0d263dff712cd0aa96d075f61974ed'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply at the block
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
- who: r-0x2d86e034, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:49-68, require(signer == owner) line 65) and delegateBySig (ERC20Votes.sol:133-150) recover via ECDSA/ecrecover; 1626ba7e absent; approve/delegate lines 138/127 do the act."
  claims: "1e842648363293da92dc2de581ef38d25b7fe01f86a50e9cdb2cf87f51f9488d"
related: []
---

## What happens

permit and delegateBySig recover the signer with ECDSA; the code has no ERC-1271 selector. An owner whose account takes real code loses both; the direct approve and delegate calls still do the act. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x2d86e0342a0d263dff712cd0aa96d075f61974ed#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x2d86e0342a0d263dff712cd0aa96d075f61974ed#code) sets owner to the caller (owner = _msgSender()) and then approves.
- [delegateBySig](https://etherscan.io/address/0x2d86e0342a0d263dff712cd0aa96d075f61974ed#code) recovers the signer with ECDSA; [delegate](https://etherscan.io/address/0x2d86e0342a0d263dff712cd0aa96d075f61974ed#code) delegates for the caller.

## Reviewer notes

### Mechanism

permit-body and dbs-body show ECDSA recovery then the act; no1271 shows the selector absent; approve-do and delegate-do show the direct calls; supply reads the total supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the 1626ba7e selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
