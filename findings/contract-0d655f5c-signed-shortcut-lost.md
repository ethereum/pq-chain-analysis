---
id: contract-0d655f5c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A permit signature of an account with real code stops working; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d655f5c4a5d1f76b46085da646689771e58357f#code
  proxy_of: '0xc390fdcb5ac97acbd010f4b4ca1d6cc0ec195e91'
  copies: 2
  family: 972c7e5cc8a1da2edda5b92e9d4aaa49
  upgradeable: 'yes'
  admin: '0x8eb2f72709533fa1611316cef0fe8e391c164e09'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: sel
  selector: '0xc390fdcb5ac97acbd010f4b4ca1d6cc0ec195e91'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code behind the proxy answers the permit selector
  for:
  - what
- id: supply
  call: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply is not zero
  for:
  - what
- id: ok
  call: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cfaf9974426f919764805f5bff8f072247838393b15332482ee3182d02804531a046d637177a260123464dcfe4ea22322df44d23b697a0bc99b10524ad3785f71'
  is: 0x
  says: permit accepts a valid signature of the owner (no code at that owner)
  for:
  - what
- id: bad
  call: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b7dfbc415cc4a5fc16ac7c23f5973c67b4f9b4e0ea45262799e0a114ce6b0625326ac1320ce3454c4a2962ac61d00215c329362838ba81c81b8f4d5d392c90427'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit with another key's signature reverts
  for:
  - notes
- id: badstub
  call: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b7dfbc415cc4a5fc16ac7c23f5973c67b4f9b4e0ea45262799e0a114ce6b0625326ac1320ce3454c4a2962ac61d00215c329362838ba81c81b8f4d5d392c90427'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call still reverts when the owner has code that answers the ERC-1271 magic value, so the owner's
    code is not asked
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: the owner approves directly
  for:
  - notes
- id: approvestub
  call: '0x0d655f5c4a5d1f76b46085da646689771e58357f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the owner with code that answers the magic value still approves directly
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0d655f5c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: the address is a proxy of unverified code):
    permit rejects a wrong-key signature even when the owner has ERC-1271 code, approve works; live (supply nonzero);
    refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts the owner's signature (ok) but still reverts 'ERC20Permit: invalid signature' with an ERC-1271 stub at the owner (badstub); approve works with and without code; supply nonzero."
  claims: "fd6dc24df34b160249ba2c85252904476949b5b62b93999c9d227152d15c6b01"
related: []
---

## What happens

This token contract has a permit function and a nonzero total supply, and accepts a valid owner signature today. It does not ask an owner that has code through ERC-1271, so a holder whose account takes real code can no longer sign a permit. The holder can still approve by calling the token directly.

## Evidence

- [Bytecode page](https://etherscan.io/address/0x0d655f5c4a5d1f76b46085da646689771e58357f#code): permit reverts with another key's signature even when the owner has code answering ERC-1271.

## Reviewer notes

### Mechanism

Checks ok and bad show permit executes for the owner's own signature and refuses another key's. Check badstub repeats bad with code at the owner that returns the ERC-1271 magic value and the answer is unchanged. Checks approve and approvestub show the direct path works for that owner with and without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Closed or dormant: supply is nonzero (supply) and a valid signature is accepted (ok).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
