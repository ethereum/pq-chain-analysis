---
id: aavelinearpool-4ce277df-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  name: AaveLinearPool
  code: verified
  code_url: https://etherscan.io/address/0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d#code
  copies: 6
  family: 3ab23a8d69a5b440479b02d1bd972c72
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly with approve before moving the account to real code, and do not rely on signed
  permits afterwards.
evidence_level: source
checks:
- id: ecrec
  source: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  file: '@balancer-labs/v2-solidity-utils/contracts/helpers/EOASignaturesValidator.sol'
  lines:
  - 88
  - 91
  has: recoveredAddress == account
  says: the recovered address is compared with the account and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: okpermit
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xB05a0e03440c63099da0a72c135d344a4FE6ED29'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '28'
  - '0x199aef6a8df3ebad96a52c83c25accd8ca21365238c6870570069cccbdc3ef57'
  - '0x3c064aa1970a2e97aeb677fe4e23ac9357e4d9d37b33de44fb281645b17a7007'
  is: ''
  says: a permit signed by an owner without code goes through at the block
  for:
  - what
- id: badplain
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xB05a0e03440c63099da0a72c135d344a4FE6ED29'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '28'
  - '0x199aef6a8df3ebad96a52c83c25accd8ca21365238c6870570069cccbdc3ef57'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts: true
  says: a bad signature reverts for an owner without code
  for:
  - justification
  - what
- id: badstub
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xB05a0e03440c63099da0a72c135d344a4FE6ED29'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '99999999999'
  - '28'
  - '0x199aef6a8df3ebad96a52c83c25accd8ca21365238c6870570069cccbdc3ef57'
  - '0x0000000000000000000000000000000000000000000000000000000000000005'
  reverts: true
  override:
    '0xb05a0e03440c63099da0a72c135d344a4fe6ed29':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same bad signature still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0xb05a0e03440c63099da0a72c135d344a4fe6ed29'
  is: 'true'
  override:
    '0xb05a0e03440c63099da0a72c135d344a4fe6ed29':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner with that code can approve directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: totalSupply()(uint256)
  is: '5192296858534827628530496329220095'
  says: total supply at the block
  for:
  - what
- id: getvault
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: getVault()(address)
  is: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  says: the address getVault returns
  for:
  - what
- id: vaultbal
  call: '0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xba12222222228d8ba445958a75a0704d566bf2c8'
  is: '5192296858534827628530496329220095'
  says: that address holds the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x4ce277df, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: state: card does not say the pool is dormant/empty (vault holds the entire BPT supply, zero underlying
    tokens, 0 txs in 90 days); say so (the card was edited after this answer)'
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the pool''s permit accepts only an ECDSA recovery equal to the owner, approve
    works; supply above 0 and a valid signature accepted; the refuter''s objection (no live/dormant sentence) was
    fixed by the author with a supply and valid-signature sentence.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == owner (EOASignaturesValidator.sol:88-91); badstub with a 1271 stub reverts like badplain, okpermit passes, approve works."
  claims: "6d96a345b7889d08fce70fa43402efce6b4aadd2fd340604b753c415c20135de"
related: []
---

## What happens

The permit accepts a signature only if ecrecover returns the owner. An owner with ERC-1271-answering code is not asked. Direct approve from the holder works. Total supply is above 0 at the block and a valid permit signature is accepted. The getVault address holds the whole supply.

## Evidence

- [The signature check](https://etherscan.io/address/0x4ce277df0feb5b4d07a0ca2adcf5326e4005239d#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

ecrec reads the recovery compared with the account; okpermit shows a valid owner signature passes at the block; badplain and badstub show the same bad signature reverts whether or not the owner has code answering the magic value; approve shows the direct path works from the owner, with the stub too. supply shows total supply is above 0; vaultbal shows the getvault address holds all of it.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 branch: badstub reverts like badplain with the stub at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
