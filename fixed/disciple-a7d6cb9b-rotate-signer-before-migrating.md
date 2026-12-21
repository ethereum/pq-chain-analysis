---
id: disciple-a7d6cb9b-rotate-signer-before-migrating
format: 2
title: Community claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims keep working until the operator account takes real code; the owner can then replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  name: Disciple
  code: verified
  code_url: https://etherscan.io/address/0x0697623260a3142f77159b0e610d617804185e7e#code
  proxy_of: '0x0697623260a3142f77159b0e610d617804185e7e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8516c63d9b5f2c62dbd80f32c27fc7f028ddba30'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: cname
  source: '0x0697623260a3142f77159b0e610d617804185e7e'
  file: contracts/disciple.sol
  line: 2611
  has: contract Disciple is Conf
  says: the contract is named Disciple
  for:
  - name
- id: head
  source: '0x0697623260a3142f77159b0e610d617804185e7e'
  file: contracts/disciple.sol
  line: 2733
  has: function claimByCommunity(
  says: the community claim function header
  for:
  - evidence-1
  - what
- id: rec
  source: '0x0697623260a3142f77159b0e610d617804185e7e'
  file: contracts/disciple.sol
  line: 2743
  has: ECDSAUpgradeable.recover(hash, sig) == operator
  says: the recovered address is compared with operator
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0697623260a3142f77159b0e610d617804185e7e'
  file: contracts/disciple.sol
  lines:
  - 2274
  - 2277
  has: setupOperator(address _operator)
  says: setupOperator sets the operator behind a require on _hasSettingAuth
  for:
  - justification
  - what
- id: auth
  source: '0x0697623260a3142f77159b0e610d617804185e7e'
  file: contracts/disciple.sol
  lines:
  - 2663
  - 2665
  has: return msg.sender == owner();
  says: the setting guard accepts the owner
  for:
  - justification
  - what
- id: op
  call: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  fn: operator()(address)
  is: '0x0333c8CbBF303F2009a6d91a3113AB341B91A23c'
  says: operator reads this address
  for:
  - justification
  - what
- id: owner
  call: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  fn: owner()(address)
  is: '0x0333c8CbBF303F2009a6d91a3113AB341B91A23c'
  says: owner reads the same address
  for:
  - justification
  - what
- id: opcode
  code: '0x0333c8cbbf303f2009a6d91a3113ab341b91a23c'
  is: empty
  says: the operator account has no code
  for:
  - what
- id: opnonce
  nonce: '0x0333c8cbbf303f2009a6d91a3113ab341b91a23c'
  is: 7
  says: the operator account has sent 7 transactions
  for:
  - what
- id: supply
  call: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  fn: totalSupply()(uint256)
  is: '12'
  says: total supply reads 12
  for:
  - what
- id: max
  call: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  fn: maxSupply()(uint256)
  is: '100000000000000000000000000'
  says: maximum supply reads 1e26
  for:
  - what
- id: impl
  storage: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000697623260a3142f77159b0e610d617804185e7e'
  says: the implementation slot holds the Disciple address
  for:
  - proxy_of
- id: adm
  storage: '0xa7d6cb9b64252f0153665a92c41861d2e5803438'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008516c63d9b5f2c62dbd80f32c27fc7f028ddba30'
  says: the admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: assign
  source: '0x0697623260a3142f77159b0e610d617804185e7e'
  file: contracts/disciple.sol
  lines:
  - 2246
  - 2248
  has: operator = _operator;
  says: _setupOperator assigns the operator
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa7d6cb9b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims keep working until the operator account takes real code; the owner
    can then replace it.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimByCommunity requires recover(hash,sig)==operator (disciple.sol:2743); owner-guarded setupOperator assigns it (2274-2277, 2246-2248); operator==owner, no code, nonce 7, supply 12<1e26 read."
  claims: "24af52ddd169373b252d3164748a2a9440d19125986ea90a3352a2b07d5f67e6"
related: []
---

## What happens

claimByCommunity recovers the signer of a signature with ECDSA and compares it with the stored operator address. The operator reads an address with no code and 7 sent transactions. The owner reads the same address and can replace it. Total supply reads 12 against a maximum of 1e26.

## Evidence

- [claimByCommunity](https://etherscan.io/address/0x0697623260a3142f77159b0e610d617804185e7e#code) requires the recovered address to equal the operator.

## Reviewer notes

### Mechanism

Checks head and rec show claimByCommunity recovering the signer of its message hash and comparing it with operator. Check setter and auth show setupOperator guarded by the owner test; checks op, owner, opcode and opnonce read the operator and owner at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Checks supply and max read total supply and the maximum at the block; no other guard on the signed path was read beyond the lines of check rec.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
