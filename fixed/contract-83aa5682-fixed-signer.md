---
id: contract-83aa5682-fixed-signer
format: 2
title: Price data stops if one of five fixed oracle signers moves to real code
status: candidate
severity: INFORMATIONAL
justification: Five signer keys are fixed in the code and all five must sign; one moving to real code stops new
  data.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  code: bytecode
  code_url: https://etherscan.io/address/0x83aa5682db05a7ed55a0ce564b57499b620ccc90#code
  copies: 1
  admin: '0x6e3efb521e30fe5dd521de5826d745366cb6f09c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a version whose signers can be replaced before any of the five signer keys moves its account to real
  code.
evidence_level: bytecode
checks:
- id: service
  call: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  fn: getDataServiceId()(string)
  args: []
  is: redstone-primary-prod
  says: the contract consumes RedStone's primary-prod data service
  for:
  - what
- id: signers
  bytecode: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the first signer address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: idx0
  call: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: '0'
  says: the first constant is authorised signer 0
  for:
  - action
  - what
- id: idx4
  call: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: '4'
  says: the fifth constant is authorised signer 4, so there are five
  for:
  - action
  - what
- id: notsigner
  call: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x6e3efb521e30fe5dd521de5826d745366cb6f09c'
  reverts: true
  says: any other address, even the owner, is not an authorised signer
  for:
  - what
- id: threshold
  call: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  fn: getUniqueSignersThreshold()(uint8)
  args: []
  is: '5'
  says: five unique signers must sign each data package
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  has: 60015afa
  says: signatures are recovered by a call to precompile 0x01 that forwards all gas
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x83aa5682db05a7ed55a0ce564b57499b620ccc90'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-83aa5682, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified RedStone oracle adapter: five signer addresses fixed in its code, all five required
    (threshold 5, read by getAuthorisedSignerIndex and getUniqueSignersThreshold), recovery with all gas, no ERC-1271
    path, no setter. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds $0; redeploying is the only fix, which the
    action says. Stays a candidate (bytecode only, with its question). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads settle it: the five signers are code constants (idx0-idx4, PUSH20 in bytecode), the threshold is 5, others revert, ecrecover forwards all gas, and the ETH balance is 0."
  claims: "31de4d71ddc3e6ce96792ad6064a734b66a2e69e64dba066c930bd2567a50dd2"
related: []
---

## What happens

This contract accepts RedStone price data only when five signers, whose addresses are fixed in its code, all sign with ECDSA. If one signer moves its account to real code, its signature stops counting; an EIP-7702 delegation keeps working. The contract holds nothing.

## Evidence

- The [contract code](https://etherscan.io/address/0x83aa5682db05a7ed55a0ce564b57499b620ccc90#code) holds the five signer addresses as constants and requires five unique signers.

## Reviewer notes

### Mechanism

Unverified code, judged from bytecode and reads. getDataServiceId() returns redstone-primary-prod. getAuthorisedSignerIndex(address) maps five PUSH20 constants (0x8bb8f32d..., 0xdeb22f54..., 0x51ce04be..., 0xdd682dae..., 0x9c5ae89c...) to indexes 0-4 and reverts SignerNotAuthorised for any other address (checked with the owner). getUniqueSignersThreshold() returns 5, so all five must sign. Signatures are recovered by a STATICCALL to precompile 0x01 forwarding all gas (PUSH1 0x01 GAS STATICCALL), so the new price does not break it by itself. The signers are code constants: no storage setter can replace them, and the address is not a proxy; a new deployment is the only fix.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (bytecode 60015afa), not a constant.
- Ruled out: an ERC-1271 path for signers with code: the authorised-signer lookup accepts only the five constants and reverts for others; no code-size branch seen (bytecode reading, unverified).
- Ruled out: proxy or upgrade: proxy slots empty; the one DELEGATECALL byte lies in the trailing metadata.

### Questions

- Who reads this contract's prices, and has any update ever been pushed? It had no transactions in the 90 days to the block and holds nothing; logs are needed to tell whether it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
