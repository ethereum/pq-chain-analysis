---
id: contract-e8b720f8-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against the stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signed call trusts one stored account that has no code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8b720f8f5f24fef5dbe030a041fa18d37695941'
  code: bytecode
  code_url: https://etherscan.io/address/0xe8b720f8f5f24fef5dbe030a041fa18d37695941#code
  proxy_of: '0x1f71381ac2dfd95b45b22f80491c2d77915c044a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4c875493b66fca4957e1ca6ec244115212b373e5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0xe8b720f8f5f24fef5dbe030a041fa18d37695941'
  slot: '0x12f'
  is: '0x000000000000000000000000d6e6ec6d0f606607cbc36c2bbf1f1bb398f4380d'
  says: the stored signer slot holds this account
  for:
  - evidence-1
  - justification
  - what
- id: signer-nocode
  code: '0xd6e6ec6d0f606607cbc36c2bbf1f1bb398f4380d'
  is: empty
  says: the stored signer account has no code
  for:
  - justification
  - what
- id: own-key
  call: '0xe8b720f8f5f24fef5dbe030a041fa18d37695941'
  data: '0xabf2ebd81c000000000000000000000000000000000000000000000000000000000000000feabb021947be5eb03df1027aecee7f53ca904b3afd24c04972dd2639c569e838041dd7f3cafdfd3fe9ccf86d8b8e016ae9e899ee4ee6bb62313f76e289e533'
  override:
    '0xe8b720f8f5f24fef5dbe030a041fa18d37695941':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000012f': '0x000000000000000000000000de7094b361574824e9d9ad40a5b0a64e0cace881'
  is: 0x
  says: with the stored signer slot set to a test key's account, the call with that key's signature returns without
    reverting
  for:
  - justification
  - what
- id: other-key
  call: '0xe8b720f8f5f24fef5dbe030a041fa18d37695941'
  data: '0xabf2ebd81c00000000000000000000000000000000000000000000000000000000000000e26b1849420f7fc37c2ad01b9a139f5b60368e101aa8f9a385f8667a08f30f663b9051cfe7fecd12c444ee2524c5d55ea40e0cd73a82ed764795b4e1b1681930'
  override:
    '0xe8b720f8f5f24fef5dbe030a041fa18d37695941':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000012f': '0x000000000000000000000000de7094b361574824e9d9ad40a5b0a64e0cace881'
  reverts_with: incorrect signer
  says: the same call with another key's signature reverts with incorrect signer
  for:
  - justification
  - what
- id: setter-owner
  call: '0xe8b720f8f5f24fef5dbe030a041fa18d37695941'
  data: '0x6c19e783000000000000000000000000de7094b361574824e9d9ad40a5b0a64e0cace881'
  from: '0x34D1Aaa14e78D455279ED8c40301b4488e1d3ea6'
  is: 0x
  says: the call succeeds from the owner account
  for:
  - notes
- id: setter-stranger
  call: '0xe8b720f8f5f24fef5dbe030a041fa18d37695941'
  data: '0x6c19e783000000000000000000000000de7094b361574824e9d9ad40a5b0a64e0cace881'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same call from a stranger reverts
  for:
  - notes
- id: owner-nocode
  code: '0x34d1aaa14e78d455279ed8c40301b4488e1d3ea6'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x34d1aaa14e78d455279ed8c40301b4488e1d3ea6'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: no-1271
  bytecode: '0x1f71381ac2dfd95b45b22f80491c2d77915c044a'
  has: 1626ba7e
  absent: true
  says: no 0x1626ba7e selector in the implementation code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe8b720f8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed call trusts one stored account that has no code. (candidate);
    the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: the own-key/other-key pair (same slot 0x12f override, only the signature differs) shows the call accepts the signature of the account in that slot and reverts 'incorrect signer' otherwise; signer-slot reads the real stored account and signer-nocode shows it has no code. The card states plainly that whether the signed call can run now and what 0x6c19e783 writes were not read, as open questions of a candidate, and claims no replacement, liveness or count."
  claims: "9b6373bee4f6b442464c0de5bfd3eb95bf9aed3d212f0593d37e542999bedb60"
related: []
---

## What happens

The function with selector 0xabf2ebd8 takes a signature and accepts it from the account stored in one slot; another key's signature reverts with 'incorrect signer'. The stored account has no code. Whether the signed call can run now was not read here.

## Evidence

- [Proxy contract code](https://etherscan.io/address/0xe8b720f8f5f24fef5dbe030a041fa18d37695941#code) holds the stored signer account.

## Reviewer notes

### Mechanism

own-key and other-key run the same call with the stored signer slot replaced by a test key's account: that key's signature passes the signature check, another key's reverts with 'incorrect signer'; signer-slot reads the real stored account, which signer-nocode shows holds no code. setter-owner and setter-stranger show that a call with selector 0x6c19e783 succeeds from the owner account and reverts from a stranger; owner-nocode and owner-nonce read the owner account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 finds no 0x1626ba7e selector in the implementation's code.

### Questions

- What 0x6c19e783 writes was not read here.
- Whether the signed call can run now was not read here.
- The purchase entry and other signed entries were not tied to the check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
