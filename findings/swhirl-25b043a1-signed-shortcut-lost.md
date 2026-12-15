---
id: swhirl-25b043a1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit signature is refused for an owner with real code; the holder's direct approve call still
  approves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  name: sWHIRL
  code: verified
  code_url: https://etherscan.io/address/0x25b043a19fbfcfa7dadab743b624d76686839662#code
  copies: 1
  upgradeable: 'no'
  admin: '0x776b6b59322aa10231e355189abb0c6a0ae6c71d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with direct approve calls before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  line: 37
  has: contract sWHIRL is
  says: the contract's name
  for:
  - name
- id: permit-hdr
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  line: 107
  has: function permit(
  says: the permit function header
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  lines:
  - 107
  - 122
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, then approves
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  line: 117
  has: if (signer != owner) {
  says: permit compares the recovered signer with owner
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  line: 121
  has: _approve(owner, spender, value, true);
  says: permit approves for owner
  for:
  - what
- id: ecrec
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the underlying recovery is ecrecover
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: approve-hdr
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  line: 84
  has: function approve(
  says: the direct approve header
  for:
  - action
  - evidence-2
  - what
- id: approve-do
  source: '0x25b043a19fbfcfa7dadab743b624d76686839662'
  file: src/WHIRL2/StakingToken.sol
  line: 85
  has: _approve(_msgSender(), spender, amount, true);
  says: the direct call approves for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x25b043a19fbfcfa7dadab743b624d76686839662'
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
- who: r-0x25b043a1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A permit signature is refused for an owner with real code; the holder''s
    direct approve call still approves.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (StakingToken.sol:107-122) recovers via ECDSA.recover/ecrecover, requires signer == owner, then approves; 1626ba7e absent; approve (l.84-85) approves for the caller"
  claims: "5b54c9c5c9073e4276694465dadaa2c745fecde431eaac40472f7a841d992f52"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, then approves; the code has no ERC-1271 selector. A holder whose account takes real code loses permit; the direct approve call still approves. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x25b043a19fbfcfa7dadab743b624d76686839662#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x25b043a19fbfcfa7dadab743b624d76686839662#code) approves for the caller.

## Reviewer notes

### Mechanism

permit-body shows the ECDSA recovery, permit-cmp the comparison with the owner, permit-act the approval; ecrec shows the underlying recovery; approve-do shows the direct approval.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the 1626ba7e selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
