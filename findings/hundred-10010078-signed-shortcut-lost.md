---
id: hundred-10010078-signed-shortcut-lost
format: 2
title: Hundred Finance permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  name: Hundred
  code: verified
  code_url: https://etherscan.io/address/0x10010078a54396f62c96df8532dc2b4847d47ed3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaf5800324e355c9eaa2075cad6717ff1ddf067db'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders to approve by a direct call, not a signed permit, before moving their account to real code.
evidence_level: source
checks:
- id: name
  call: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  fn: name()(string)
  is: Hundred Finance
  says: the contract names itself Hundred Finance
  for:
  - what
- id: supply
  call: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: total supply is not zero
  for:
  - notes
- id: permit
  source: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  file: Hundred.sol
  lines:
  - 441
  - 456
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit sets the allowance after the signature check, with no modifier
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: deadline
  source: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  file: Hundred.sol
  line: 442
  has: require(block.timestamp <= deadline
  says: permit requires the deadline not passed
  for:
  - notes
- id: recover
  source: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  file: Hundred.sol
  lines:
  - 486
  - 493
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from ecrecover and must equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  file: Hundred.sol
  lines:
  - 411
  - 413
  has: allowance[msg.sender][spender] = value;
  says: the holder sets an allowance by a direct call
  for:
  - action
  - justification
  - what
- id: approvecall
  call: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x7FC6d3577c30da138Db139d59639DE077Cb2DAF4'
  is: true
  says: a direct approve from a holder succeeds
  for:
  - action
  - justification
  - what
- id: permitok
  call: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  data: '0xd505accf0000000000000000000000007fc6d3577c30da138db139d59639de077cb2daf400000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cdf47464f7e66ff4090e89de82772f3c1a628ac1db8da65ec027ac630d3fdc1b31adbe71786d56e9426a0aa3866704ce189213c7fda30dd5bfc9300c56cbbdfc0'
  is: 0x
  says: permit with a valid signature of a throwaway key runs to success
  for:
  - what
- id: wrongvalue
  call: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  data: '0xd505accf0000000000000000000000007fc6d3577c30da138db139d59639de077cb2daf400000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cdf47464f7e66ff4090e89de82772f3c1a628ac1db8da65ec027ac630d3fdc1b31adbe71786d56e9426a0aa3866704ce189213c7fda30dd5bfc9300c56cbbdfc0'
  reverts: true
  says: the same signature for another value is refused
  for:
  - notes
- id: nostub
  call: '0x10010078a54396f62c96df8532dc2b4847d47ed3'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a signer address whose code answers the ERC-1271 magic value is still refused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10010078, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the signed permit is live and has no ERC-1271 branch
    (the selector is absent); the holder''s direct approve still works; the card covers permit only.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Hundred.sol:441-456) needs verifyEIP712/verifyPersonalSign, both ecrecover == holder (492, 498); no ERC-1271; approve (411-413) is direct; permitok shows it live."
  claims: "8c555e794354953021873990d1fc2e61826d4f2f91767a892eb6cb24aa617f32"
related: []
---

## What happens

Hundred Finance lets a holder set an allowance with a signed permit; it is live at the block. The signer comes from ecrecover and must equal the holder; no ERC-1271 branch exists. A holder whose account takes real code can no longer sign, but can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x10010078a54396f62c96df8532dc2b4847d47ed3#code) requires a signature the ecrecover check accepts for the holder.

## Reviewer notes

### Mechanism

permit (lines 441-456) requires a deadline not passed and verifyEIP712 or verifyPersonalSign, which recover with ecrecover (lines 492, 498) and compare to the holder; the check permitok passes for a valid signature and wrongvalue fails for another; nostub shows no ERC-1271 branch. approve (line 411-413) is a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not paused or closed: permitok runs the function to success at the block; the deadline is the only time guard (line 442).
- Ruled out: ERC-1271: nostub reverts with a stub that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
