---
id: contract-1700661a-signed-shortcut-lost
format: 2
title: Copper Harbor permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  code: bytecode
  code_url: https://etherscan.io/address/0x1700661ac7a6d1eddb3f9874464bb4263e706428#code
  copies: 3
  family: 928ca90354fdeda7740872f7f52ade60
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from the holder's account before it moves to real code, and do not rely on
  permit afterwards.
evidence_level: bytecode
checks:
- id: name
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  fn: name()(string)
  is: Copper Harbor
  says: the token's name
  for:
  - notes
- id: supply
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  fn: totalSupply()(uint256)
  is: '40000000000000000000000000'
  says: the supply is not zero, so the token has holders
  for:
  - what
- id: holder
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe1e4850bc70bbf10c10aeb1d43ec39fff0ed7b06'
  is: '40000000000000000000000000'
  says: one account holds the whole supply
  for:
  - notes
- id: permitok
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001c914b3f08ab328dab30949f48c4cb23e161705c723aa9a993d8c95a541de9d21935122e0cd6b6df381a84bdf27781aa955e5eb8e96194d58101dae252939a811a'
  is: 0x
  says: 'a permit signed by the owner''s key goes through: the signed path runs'
  for:
  - evidence-1
  - what
- id: permitother
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b0ca35fc87a6c63ecb64b46a9f1317ef35af65ab824d68a93523a1a5ab7ddd0cc27b19ee0ef176250238f819440883f14113c9bb57e2e1785a7c503d2905e314e'
  reverts: true
  says: the same permit signed by another key reverts
  for:
  - what
- id: permitcode
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001c914b3f08ab328dab30949f48c4cb23e161705c723aa9a993d8c95a541de9d21935122e0cd6b6df381a84bdf27781aa955e5eb8e96194d58101dae252939a811a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 0x
  says: with real code at the owner, the owner's ECDSA signature still goes through today
  for:
  - justification
  - what
- id: permit1271
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b0ca35fc87a6c63ecb64b46a9f1317ef35af65ab824d68a93523a1a5ab7ddd0cc27b19ee0ef176250238f819440883f14113c9bb57e2e1785a7c503d2905e314e'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'with real code at the owner that answers ERC-1271 with the magic value, the other key''s signature still
    reverts: the owner is not asked'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call selector
  for:
  - evidence-1
  - what
- id: approve
  call: '0x1700661ac7a6d1eddb3f9874464bb4263e706428'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 1
  from: '0xe1e4850bc70bbf10c10aeb1d43ec39fff0ed7b06'
  override:
    '0xe1e4850bc70bbf10c10aeb1d43ec39fff0ed7b06':
      code: '0x00'
  is: true
  says: the holder approves a spender by a direct call, also when its account has real code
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
- who: r-0x1700661a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL candidate at bytecode level: permit takes the owner''s ECDSA signature, approve
    works; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok/permitother/permitcode/permit1271 show owner-key permit passes, other key reverts even with ERC-1271-answering code at owner; approve works by direct call; path live (supply, permitok)"
  claims: "235e46c9295a3df97833a16050fd7bb8948e52ba690d4a3a88ab88a9285a450d"
related: []
---

## What happens

Copper Harbor's permit takes the owner's ECDSA signature and does not ask an owner with real code through ERC-1271. The signed path runs now; the holder can still approve by a direct call.

## Evidence

- [Contract code](https://etherscan.io/address/0x1700661ac7a6d1eddb3f9874464bb4263e706428#code) has no verified source; its permit goes through for the owner's signature and ignores an ERC-1271 answer.

## Reviewer notes

### Mechanism

permitok and permitother show the signed path accepts the owner's signature and refuses another key's. permitcode and permit1271 change one variable, real code at the owner that answers ERC-1271: the owner's signature passes, the other key's does not. no1271 shows the selector absent. approve shows the direct path.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a pause or closed path: permitok goes through at the block, and supply shows the token has holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
