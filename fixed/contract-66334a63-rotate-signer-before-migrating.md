---
id: contract-66334a63-rotate-signer-before-migrating
format: 2
title: 'Dormant launchpad proxy: a signing key set later must rotate before real code'
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: no key can sign here today. After an upgrade that sets one, that key must rotate before
  it takes real code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  code: bytecode
  code_url: https://etherscan.io/address/0x66334a63cd658e7e65454825c3dd1f396a134f80#code
  proxy_of: '0xc5789586d9101a548c810f6d4105f0ca8e34a80a'
  copies: 2
  family: d2c430bf914b6492da2afa205ccff03e
  upgradeable: 'yes'
  admin: '0xb9abdb6d771a18c874aa881a63e6acd667a270e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If you upgrade this proxy and set a server signer, replace that key before its account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner this code reads is the zero address
  for:
  - evidence-1
  - justification
  - what
- id: init
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  data: '0x485cc95500000000000000000000000055555555555555555555555555555555555555550000000000000000000000005555555555555555555555555555555555555555'
  reverts_with: 'Initializable: contract is already initialized'
  says: nobody can initialize the proxy again to set an owner
  for:
  - justification
  - what
- id: feeunset
  storage: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  slot: 253
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no fee interceptor is set
  for:
  - notes
- id: signerunset
  storage: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  slot: 254
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no server signer is stored in the slot this code uses
  for:
  - notes
- id: buydisabled
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b6387c727718f6792fa46d4ed84e2ba35a43448771445b36f28cf6b56ebeab8f26ef5d217fdbab41cb58f1283be239fd163f7c9e828d437feac5c7562352abea1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'FORBIDDEN :: Disabled launchpad'
  says: 'a signed buy for launchpad 7 reverts: the launchpad is not enabled'
  for:
  - evidence-2
- id: buynofee
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b6387c727718f6792fa46d4ed84e2ba35a43448771445b36f28cf6b56ebeab8f26ef5d217fdbab41cb58f1283be239fd163f7c9e828d437feac5c7562352abea1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x66334a63cd658e7e65454825c3dd1f396a134f80':
      stateDiff:
        '0xde2151ce27cb79e34685bf66740eed400aae828170ff7d8bdb49b423f9b36f89': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Fee Interceptor is not set up
  says: even with the launchpad enabled, a buy reverts because no fee interceptor is set
  for:
  - evidence-2
- id: buynosigner
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b6387c727718f6792fa46d4ed84e2ba35a43448771445b36f28cf6b56ebeab8f26ef5d217fdbab41cb58f1283be239fd163f7c9e828d437feac5c7562352abea1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x66334a63cd658e7e65454825c3dd1f396a134f80':
      stateDiff:
        '0xde2151ce27cb79e34685bf66740eed400aae828170ff7d8bdb49b423f9b36f89': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x00000000000000000000000000000000000000000000000000000000000000fd': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
  reverts_with: Invalid server signer signature
  says: 'with the launchpad enabled and a fee contract set, the buy reaches the signature check and is refused:
    no signer holds the permission'
  for:
  - action
  - evidence-2
  - what
- id: setfee
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  data: '0xb5bbd39a0000000000000000000000005555555555555555555555555555555555555555'
  reverts_with: 'Ownable: caller is not the owner'
  says: the fee setter refuses even 0xda540849, the launchpad's owner
  for:
  - evidence-1
  - what
- id: grant
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  data: '0x561b2fd34dc037440000000000000000000000000000000000000000000000000000000000000000000000000000000055555555555555555555555555555555555555550000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the permission setter refuses 0xda540849
  for:
  - evidence-1
  - what
- id: rotate
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  data: '0x611ab9210000000000000000000000005555555555555555555555555555555555555555'
  reverts_with: 'Ownable: caller is not the owner'
  says: changeServerSigner refuses 0xda540849
  for:
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: padmin
  storage: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b9abdb6d771a18c874aa881a63e6acd667a270e9'
  says: the proxy's admin is 0xb9abdb6d
  for:
  - action
  - evidence-3
  - what
- id: padminowner
  call: '0xb9abdb6d771a18c874aa881a63e6acd667a270e9'
  fn: owner()(address)
  is: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  says: the proxy admin is owned by 0xda540849, who could only reopen the path by installing other code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: feecall
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  data: '0x3d558077000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the 0x3d558077 fee call the launchpad 0xf2ac7a63 makes to this address reverts
  for:
  - notes
- id: copy-code
  code: '0xa302dd461654a129236354254434f35f3e81ca5d'
  is: contract
  says: the other address of the proxy code family has code
  for:
  - notes
- id: copy-impl
  storage: '0xa302dd461654a129236354254434f35f3e81ca5d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000aae1b7380842cf77fd52bfca95878d43fe09d2c2'
  says: the other proxy runs implementation 0xaae1b738, not the launchpad code
  for:
  - notes
- id: copy-nobuy
  bytecode: '0xaae1b7380842cf77fd52bfca95878d43fe09d2c2'
  has: ffe46a7c
  absent: true
  says: that implementation has no signed buy
  for:
  - notes
- id: copy-noecdsa
  bytecode: '0xaae1b7380842cf77fd52bfca95878d43fe09d2c2'
  has: 45434453413a
  absent: true
  says: that implementation carries no ECDSA library text
  for:
  - notes
- id: buyempty
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x66334a63cd658e7e65454825c3dd1f396a134f80':
      stateDiff:
        '0xde2151ce27cb79e34685bf66740eed400aae828170ff7d8bdb49b423f9b36f89': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x00000000000000000000000000000000000000000000000000000000000000fd': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
  reverts_with: 'ECDSA: invalid signature'
  says: 'the same buy with an all-zero signature reverts: the recovery refuses an empty result, so the unset key
    can''t be matched'
  for:
  - what
- id: adminlive
  nonce: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  min: 1
  says: 'the proxy admin''s owner has sent transactions: it is a live key'
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Launchpad proxy whose code reads its owner as zero with initialize locked, so nobody can set
    the signing key or the fee contract today; every buy reverts, and one with an all-zero signature reverts in
    the recovery, so the unset key can''t be matched. The author proposed a removal; the first refuter agreed and
    the second was unsure only about one more address of the proxy''s code family, 0xa302dd46, which runs other
    code. The lead and the owner ruled on 2026-12-24 (#1312) that it keeps a dormant card, because the proxy admin''s
    owner 0xda540849, a live key, can reopen the path by an upgrade. I rewrote the draft as that card. LOW -> INFORMATIONAL
    PQ-17, liveness.'
- who: "reader-60"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Launchpad proxy whose code reads its owner as zero with initialize locked, so nobody can set the signing key or the fee contract today; every buy rever"
  claims: "11d86ecac0bbc6d6ae137fbabc9fbbd8e70e0d3ecf98a07ad9f9f381907a4b02"
related: []
---

## What happens

This launchpad proxy lets users buy only with a server signer's ECDSA signature. It is dormant: its code reads the owner as zero and initialize is locked, so no signing key can be set today. Only an upgrade by the proxy admin's owner, 0xda540849, could reopen it.

## Evidence

- The [proxy](https://etherscan.io/address/0x66334a63cd658e7e65454825c3dd1f396a134f80#readProxyContract) returns the zero address as its owner, and each owner-only setter refuses 0xda540849.
- [Buys](https://etherscan.io/address/0x66334a63cd658e7e65454825c3dd1f396a134f80#code) revert today; with the sale and a fee contract simulated, they still revert: no signer holds the permission.
- The [proxy admin](https://etherscan.io/address/0xb9abdb6d771a18c874aa881a63e6acd667a270e9) belongs to 0xda540849, an account that has sent transactions.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code 0xc5789586 (Launchpad strings, OpenZeppelin ECDSA). Buy 0xffe46a7c requires an enabled launchpad id, a fee interceptor (slot 253) and then recovers the buy signature with ECDSA and requires the signer to hold permission 0x4dc03744, else 'Invalid server signer signature'. owner() reads slot 0x99, which is empty: the proxy's storage was written under another layout (slot 51 holds 0xda540849, slot 201 the launchpad 0xf2ac7a63, slot 202 the launchpad's server key 0xcdaeab17). So the owner-only setters (fee 0xb5bbd39a, permission 0x561b2fd3, changeServerSigner 0x611ab921) refuse every caller, initialize 0x485cc955 is locked, and enabling a launchpad (0x4f61a081) needs a permission nobody can grant.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A live owner: owner() answers the zero address and the owner-only setters refuse 0xda540849, the account slot 51 holds.
- Ruled out: Re-initialising: initialize reverts 'already initialized'.
- Ruled out: Its role as the launchpad 0xf2ac7a63's fee contract: the 0x3d558077 call that launchpad makes here reverts (this code's dispatcher has no such function); that is covered by the launchpad's own card.
- Ruled out: Other addresses: the one other address of this proxy's code family, 0xa302dd46, runs another implementation, 0xaae1b738, which has no signed buy and no ECDSA text. No other proxy in the review's copies-at-block table names the implementation 0xc5789586.
- Ruled out: A closed path: the owner ruled on 2026-12-24 that a key left unset keeps its card, as dormant, when a live admin key can reopen the path by an upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-24: reviewed again and rewritten from checks that were re-run.
