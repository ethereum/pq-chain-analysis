---
id: airyads-d33fd344-signed-shortcut-lost
format: 2
title: AiryAds permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed permit only; a direct approve from that account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  name: AiryAds
  code: verified
  code_url: https://etherscan.io/address/0xd33fd344c6ed947870acd9710e99bf35643f23b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4ad3a7d20cbd3ce4678ec7316bd7d1d474cc8b4f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with direct approve calls, not permit, before moving an account to real code.
evidence_level: source
checks:
- id: name
  call: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  fn: name()(string)
  is: AiryAds
  says: the token's name() returns AiryAds
  for:
  - what
- id: src
  source: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  file: AiryAds.sol
  lines:
  - 4723
  - 4724
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and compares it to the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  file: AiryAds.sol
  line: 898
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover
  for:
  - evidence-1
  - what
- id: appr
  source: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  file: AiryAds.sol
  lines:
  - 427
  - 429
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - evidence-2
- id: supply
  call: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: tokens exist
  for:
  - what
- id: pass
  call: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x03D731be69Cce8a07bD727B162b8b7f046b39580'
  - '0x00000000000000000000000000000000000000AA'
  - 1
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 27
  - '0x1da29683c44259d7f492c4d325f347c9bb9f62e69fe6dd53afcdf3a52428eaa0'
  - '0x67b944383a63f624c7072ad839a7f5ef517be21f4c02025896c3ca8fd9cfefca'
  is: ''
  says: permit accepts a valid signature of a throwaway key that has no code
  for:
  - what
- id: wrong
  call: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000AA'
  - 1
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 27
  - '0xbbff3b964ff08a02e9d82b465bfcc0751601cb227cb35b8851b536e457d8830f'
  - '0x7af9ccda84dcb49e42e2c90a395b8ff77a43df73c57ae4cf279e2d536864cf30'
  reverts_with: '0x4b800e46'
  says: permit with another key's signature reverts with an invalid-signer error
  for:
  - what
- id: wrongstub
  call: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x00000000000000000000000000000000000000AA'
  - 1
  - '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  - 27
  - '0xbbff3b964ff08a02e9d82b465bfcc0751601cb227cb35b8851b536e457d8830f'
  - '0x7af9ccda84dcb49e42e2c90a395b8ff77a43df73c57ae4cf279e2d536864cf30'
  reverts_with: '0x4b800e46'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call reverts the same way when the owner address has code that answers the ERC-1271 magic value
  for:
  - what
- id: stubok
  call: '0x5555555555555555555555555555555555555555'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 1626ba7e00000000000000000000000000000000000000000000000000000000
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0xd33fd344c6ed947870acd9710e99bf35643f23b4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000AA'
  - 1
  is: true
  from: '0x5555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve succeeds when called from an account with code
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd33fd344, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (AiryAds.sol:4723-4724) recovers via ecrecover (898) and requires signer == owner; stub with ERC-1271 reverts alike; valid sig accepted; direct approve works from code account"
  claims: "22104dbc1977ea7c11ad4ccefa77fc066b8412a63537346e9978fbdc5eba7c1d"
related: []
---

## What happens

AiryAds approves a spender from a holder's signed permit, recovering the signer with ECDSA and requiring it to equal the owner. An owner with code that answers ERC-1271 is not asked: the same wrong signature reverts either way. Permit is live and approve works from an account with code.

## Evidence

- [permit](https://etherscan.io/address/0xd33fd344c6ed947870acd9710e99bf35643f23b4#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0xd33fd344c6ed947870acd9710e99bf35643f23b4#code) sets the allowance for the caller with no signature.

## Reviewer notes

### Mechanism

src: permit recovers with ECDSA and compares the signer to the owner argument; ecdsa: that recovery is ecrecover. wrong and wrongstub: one call, the owner address with and without code that answers the ERC-1271 magic value (stubok), reverts the same way. pass: a valid signature of a fresh key is accepted. appr and direct: approve needs no signature. supply: tokens exist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: wrong and wrongstub revert alike with the stub in place (src shows no other call).
- Ruled out: a closed path: supply shows tokens exist and pass shows a valid signature is accepted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
