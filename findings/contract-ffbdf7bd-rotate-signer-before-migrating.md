---
id: contract-ffbdf7bd-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the stored signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  code: bytecode
  code_url: https://etherscan.io/address/0xffbdf7bdb928f2960d24df75ad551e6a404292b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x60415e243b84c20130a43055608dac1e6795bc7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Call the owner-only signer setter to replace the signer key before that account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  data: '0x2ed75910'
  is: '0x0000000000000000000000006e32a33cfc678434e09349f1bad43b937b39024d'
  says: the stored signer is 0x6e32a33c..., the address recovered in real calls
  for:
  - justification
  - what
- id: selector
  says: the signed call's dispatch entry is in the runtime code
  bytecode: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  has: '0x63889d64f9'
  for:
  - what
- id: setter
  says: the signer setter's dispatch entry is in the runtime code
  bytecode: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  has: '0x633d006d01'
  for:
  - action
  - justification
  - what
- id: owner-only
  call: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  data: '0x3d006d010000000000000000000000006e32a33cfc678434e09349f1bad43b937b39024d'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot call the setter
  for:
  - action
  - justification
  - what
- id: owner-eoa
  call: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  data: '0x3d006d010000000000000000000000006e32a33cfc678434e09349f1bad43b937b39024d'
  from: '0x60415e243b84c20130a43055608dac1e6795bc7b'
  is: 0x
  says: the owner's call to the setter succeeds
  for:
  - action
  - justification
- id: replay-signer-code
  replay: '0x1fd3590773b6c9a4e18a6b0c2e54e3177f596503232d48b8c3772ba24c3ea1b3'
  run: eip8151_signer_code
  ok: false
  says: the real call reverts when the signer's account has real code
  for:
  - evidence-1
  - what
- id: replay-delegated
  replay: '0x1fd3590773b6c9a4e18a6b0c2e54e3177f596503232d48b8c3772ba24c3ea1b3'
  run: eip8151_signer_delegated
  ok: true
  says: the same call succeeds when the signer holds an EIP-7702 delegation
  for:
  - evidence-1
  - what
- id: has-1271-selector
  bytecode: '0xffbdf7bdb928f2960d24df75ad551e6a404292b9'
  has: '0x1626ba7e'
  says: the ERC-1271 isValidSignature selector is in the runtime code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ffbdf7bd, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the code tries ECDSA, then an ERC-1271 staticcall on the signer; the card must say so;
    no-1271 check is false: 0x1626ba7e is present in the code; direct-path could not be checked (unverified code)
    (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter disagree; what-1: The code does ECDSA first, then an ERC-1271 staticcall (selector 0x1626ba7e,
    two PUSH4 sites) to the signer: the OpenZeppelin 4.x SignatureChecker ord. Resolved: the card was corrected
    with the refuter''s checks and wording.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored signer 0x6e32a33c (getter 0x2ed75910) is checked via ecrecover; setter 0x3d006d01 is owner-only and the owner EOA can call it, so rotate-before-migrating fits PQ-17."
  claims: "3213cb259ba137bc4dd444f4aabee6cdea228987abf5f0264deb670bd4845264"
related: []
---

## What happens

This unverified contract checks one signed call against a stored signer: ECDSA first, then an ERC-1271 call to that signer. If the signer's account takes real code, a replay of a real call reverts; an EIP-7702 delegation keeps it working. The owner can replace the signer.

## Evidence

- [A real call](https://etherscan.io/tx/0x1fd3590773b6c9a4e18a6b0c2e54e3177f596503232d48b8c3772ba24c3ea1b3) reverts when the signer's account holds real code, and succeeds with a delegation.

## Reviewer notes

### Mechanism

Read from the deployed bytecode (no verified source). Selector 0x889d64f9 recovers an ECDSA signer with the ecrecover precompile; the dossier's trace shows 2,515 recoveries to March 2026 and two in the latest window, all of 0x6e32a33c.., the address getter 0x2ed75910 returns and slot 7 stores. The code tries ECDSA first, then an ERC-1271 staticcall (selector 0x1626ba7e, two PUSH4 sites) to the signer, the OpenZeppelin 4.x SignatureChecker order; the first draft wrongly said the selector was absent. Selector 0x3d006d01 writes slot 7 and reverts for any caller but the Ownable owner (0x60415e..., no code at the block); the owner can rotate the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither ERC-1271 selector is in the bytecode.
- Ruled out: a direct owner call doing what the signed call does: not read, the code is unverified, so this is not ruled out and the notice stays PQ-17.
- Ruled out: the signer sent no transaction (nonce 0 at the block), so it is a signing-only key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
