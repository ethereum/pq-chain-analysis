---
id: contract-a20078ae-fixed-signer
format: 2
title: Price checks stop if its five fixed oracle signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle signers move their accounts to real code; the signer list is fixed in the
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  code: bytecode
  code_url: https://etherscan.io/address/0xa20078aebd8fc3136ee1fb089785f7d48555d4ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb0b3db1fd16f5abda325163365c58c6d4bb89d7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a contract with replaceable oracle signers before any of the five signer accounts moves to real code.
evidence_level: bytecode
checks:
- id: list
  bytecode: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the first fixed signer address is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  has: 60015afa
  says: a call to the ecrecover precompile forwarding all gas
  for:
  - justification
  - what
- id: pure
  selector: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  fn: getAuthorisedSignerIndex(address)
  says: the code has the signer lookup getAuthorisedSignerIndex(address)
  for:
  - action
  - justification
- id: idx0
  call: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: '0'
  says: first signer is index 0
  for:
  - what
- id: idx4
  call: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: '4'
  says: fifth signer is index 4
  for:
  - what
- id: other
  call: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: any other address is rejected
  for:
  - evidence-1
- id: threshold
  call: '0xa20078aebd8fc3136ee1fb089785f7d48555d4ab'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three distinct signers are needed
  for:
  - what
- id: nocode
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: the first signer has no code yet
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
- who: r-a20078ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified oracle consumer: signed price data passes only with 3 of 5 signers written into its
    code (positions 0-4, all plain), recovery with all gas, no ERC-1271 path, no setter. Re-rated from MEDIUM to
    INFORMATIONAL PQ-17; holds 0 ETH. Stays a candidate (bytecode only, with its questions). The refuter agreed;
    the old launchpad-mint note did not match this code.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show five fixed signers (idx0, idx4), others rejected, threshold 3, and ecrecover with all gas; the signer set can't change, which fits PQ-17"
  claims: "2b51c995bec86db75af5ee498a6dec19555b7f9e53e9c72b2160b946f71957bd"
related: []
---

## What happens

This unverified contract accepts signed price data only from five signer addresses written into its code, and needs three of them. Signatures are recovered with ecrecover; a signer whose account takes real code stops counting, while an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa20078aebd8fc3136ee1fb089785f7d48555d4ab#code) holds the five signer addresses, and its signer lookup rejects any other address.

## Reviewer notes

### Mechanism

From bytecode: a STATICCALL to precompile 1 forwarding all gas (PUSH1 0x01 GAS STATICCALL) recovers each signer; getAuthorisedSignerIndex (0x3ce142f5, pure) maps the recovered address to an index among five PUSH20 constants and reverts for any other; getUniqueSignersThreshold (0xf90c4924, pure) returns 3. This is the RedStone consumer idiom with the signer set compiled in, so only a new deployment changes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL).
- Ruled out: key-state: none of the five signers has code at the block.
- Ruled out: erc1271: no code-size or isValidSignature branch was found in the signer lookup, which is pure.
- Ruled out: value: the address holds 0 ETH and no priced tokens.

### Questions

- Which functions read the signed price, and is the contract still called? No transaction list was available; its nonce is 1 and it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
