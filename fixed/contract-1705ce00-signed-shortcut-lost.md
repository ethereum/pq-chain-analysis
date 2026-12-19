---
id: contract-1705ce00-signed-shortcut-lost
format: 2
title: Permit signatures stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit is checked by ECDSA alone; the holder's own approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  code: bytecode
  code_url: https://etherscan.io/address/0x1705ce00c317036a67e94c38c5769c4e9e477edb#code
  copies: 8
  family: 5bf9b3ea7d256cd1b75861d046d39c27
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve from the account before moving that account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  fn: name()(string)
  is: Uniswap V2
  says: the token's own name
  for:
  - notes
- id: sel
  selector: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: good
  call: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb5b7aaac0b4a046cc229da1c7cc8bb34b0dc77787a7ac7fd707958a1fff731f26f1c057b4a86a0de39bf0f7bc0969997d5bf64082e1c3242de8d41e89f058537'
  is: 0x
  says: permit with a valid signature by the owner is accepted
  for:
  - justification
  - what
- id: bad
  call: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bb5b7aaac0b4a046cc229da1c7cc8bb34b0dc77787a7ac7fd707958a1fff731f26f1c057b4a86a0de39bf0f7bc0969997d5bf64082e1c3242de8d41e89f058537'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same call with a signature that recovers another address reverts
  for:
  - justification
  - what
- id: badstub
  call: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bb5b7aaac0b4a046cc229da1c7cc8bb34b0dc77787a7ac7fd707958a1fff731f26f1c057b4a86a0de39bf0f7bc0969997d5bf64082e1c3242de8d41e89f058537'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  says: the same call reverts the same way when the named owner has code that answers ERC-1271 with the magic value
  for:
  - justification
  - what
- id: approve
  call: '0x1705ce00c317036a67e94c38c5769c4e9e477edb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1000'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder's direct approve works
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
- who: r-0x1705ce00, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good/bad/badstub show permit is ECDSA-only (code at the owner is not asked, no 0x1626ba7e); approve check shows the direct call still works; name check reads Uniswap V2."
  claims: "d87b87f781f5a65cef98e44b2fba36ee264a50f7f992dd40b2ad6917a7717c94"
related: []
---

## What happens

This token lets a holder approve a spender by a signed permit or by calling approve. Permit accepts only a valid ECDSA signature by the owner; an owner with ERC-1271 code is not asked, so a holder whose account takes real code loses it. Approve called by the holder still works.

## Evidence

- The [contract's code](https://etherscan.io/address/0x1705ce00c317036a67e94c38c5769c4e9e477edb#code) has the permit function and no ERC-1271 selector.

## Reviewer notes

### Mechanism

good: a signature by the owner is accepted. bad: the same call with a different recovered signer reverts. badstub: the same bad call with ERC-1271-answering code at the named owner reverts the same way, so the owner is not asked. no1271: no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: badstub shows none, no1271 shows no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
