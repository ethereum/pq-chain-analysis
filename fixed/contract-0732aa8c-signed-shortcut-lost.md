---
id: contract-0732aa8c-signed-shortcut-lost
format: 2
title: Few Wrapped SHIBA INU permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve still works for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa'
  code: bytecode
  code_url: https://etherscan.io/address/0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa#code
  copies: 2
  family: 2d200d84c5857dc05d1e82716418858f
  upgradeable: 'no'
  admin: '0x43a9d95985315cf04d4c02a625c25843b2c78755'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve from the account itself before moving that account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa'
  fn: name()(string)
  is: Few Wrapped SHIBA INU
  says: the token is named Few Wrapped SHIBA INU
  for:
  - what
- id: permit-ok
  call: '0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa'
  data: '0xd505accf000000000000000000000000e5f3e52cc1db31b73db5a571feb3ffec9feb04cd00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b7bc1d0fea78672de865b3f5a9b6fa90c30e95d706d28d189d1d2e5d2112887532debc41422e6c872470c453977eecd8babd220f595310012030a6ed4cccbe821'
  is: 0x
  says: a permit signed by a fresh key for its own address is accepted
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa'
  data: '0xd505accf000000000000000000000000e5f3e52cc1db31b73db5a571feb3ffec9feb04cd00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000207bc1d0fea78672de865b3f5a9b6fa90c30e95d706d28d189d1d2e5d2112887532debc41422e6c872470c453977eecd8babd220f595310012030a6ed4cccbe821'
  reverts_with: 'Few: INVALID_SIGNATURE'
  says: the same permit with another v is refused
  for:
  - evidence-1
  - what
- id: permit-1271
  call: '0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa'
  data: '0xd505accf000000000000000000000000e5f3e52cc1db31b73db5a571feb3ffec9feb04cd00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000207bc1d0fea78672de865b3f5a9b6fa90c30e95d706d28d189d1d2e5d2112887532debc41422e6c872470c453977eecd8babd220f595310012030a6ed4cccbe821'
  override:
    '0xe5f3e52cc1db31b73db5a571feb3ffec9feb04cd':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'Few: INVALID_SIGNATURE'
  says: a signer address with code answering ERC-1271 does not rescue the bad signature
  for:
  - what
- id: approve-direct
  call: '0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0xe5f3E52CC1db31b73Db5A571feB3FfEc9fEb04cD'
  is: true
  says: the holder can approve by a direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0732aa8c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit accepts only an ECDSA signature and does not
    ask an ERC-1271 signer; a holder whose account takes real code loses permit while a direct approve still works;
    the permit path is live as read; unverified code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok, permit-bad and permit-1271 show ECDSA-only permit (ERC-1271 code still reverts INVALID_SIGNATURE); approve-direct shows the direct path, matching PQ-19; permit path live."
  claims: "5d57e181bb49a93aa96620257299f01e400bf42618da3148923f689630471c57"
related: []
---

## What happens

The token sets allowances from an ECDSA permit signature, and a bad signature reverts. A signer with real code is not asked through ERC-1271, so a holder whose account takes real code loses permit. The holder can still approve by calling approve itself.

## Evidence

- [Contract code](https://etherscan.io/address/0x0732aa8c1edef3176b127a2505ccb1ddaaf4bbfa#code): a valid permit succeeds and a bad one reverts at the pinned block.

## Reviewer notes

### Mechanism

name: the token is named Few Wrapped SHIBA INU. permit-ok: a permit signed by a fresh key for its own address is accepted. permit-bad: the same permit with another v is refused. permit-1271: a signer address with code answering the ERC-1271 value is still refused. approve-direct: the holder can approve by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: permit-ok: the permit path is live at the block.
- Ruled out: permit-1271: no contract-signature path rescues the bad signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
