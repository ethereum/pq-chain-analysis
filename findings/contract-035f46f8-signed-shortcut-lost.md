---
id: contract-035f46f8-signed-shortcut-lost
format: 2
title: Signed approvals stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed permit; its own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  code: bytecode
  code_url: https://etherscan.io/address/0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve from the holder's own account before moving that account to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so it never asks an owner contract
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  data: '0xd505accf00000000000000000000000049962b5a659a9b3d8dd4717e5236487c84bdb57400000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c8a6d0673dc6aad289b4a774c1fe953f5514be0e32da683cef0a570afffc47bd46c8839e6bec7c7319438529abfb9099e911ed1aaa0c425b926c7ef5b5ee07ca7'
  is: ''
  says: a permit signed by a fresh key passes with that key as owner
  for:
  - justification
  - what
- id: permit-wrong
  call: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000c300000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c8a6d0673dc6aad289b4a774c1fe953f5514be0e32da683cef0a570afffc47bd46c8839e6bec7c7319438529abfb9099e911ed1aaa0c425b926c7ef5b5ee07ca7'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature fails for a different owner
  for:
  - what
- id: permit-stub
  call: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000c300000000000000000000000000000000000000000000000000000000000000b10000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c8a6d0673dc6aad289b4a774c1fe953f5514be0e32da683cef0a570afffc47bd46c8839e6bec7c7319438529abfb9099e911ed1aaa0c425b926c7ef5b5ee07ca7'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: an owner with code that answers the ERC-1271 magic value still fails
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b1'
  - '1'
  from: '0x49962b5a659a9b3d8Dd4717E5236487c84bDB574'
  is: true
  says: a holder's own approve call works
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-035f46f8, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified permit token (a candidate at bytecode level): permit passes only for the recovered
    signer, a stub owner answering the ERC-1271 magic value still fails, the holder''s own approve works; total
    supply 0, so the card calls the path dormant. The author noted token1 equals the factory address (a possible
    lookalike pair): nothing claimed on it. PQ-19, INFORMATIONAL (was LOW). No reader corrections; refuter agreed,
    no objections.'
- who: "reader-50"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-wrong/permit-stub show only the signer-equals-owner path passes, no-1271 finds no selector, approve works, supply 0 states dormant; fits PQ-19."
  claims: "a89c063d03d210c6bfee308bfaa0b80d204710660fafb0532a048f5836533107"
related: []
---

## What happens

A permit passes when the signature's signer is the named owner; an owner contract that answers ERC-1271 is not asked. A holder whose account takes real code loses that path; the holder's own approve call still works. Its total supply is 0 at the block, so nobody holds any yet.

## Evidence

- [The contract's code](https://etherscan.io/address/0x035f46f8fa623bf31a0b39cfc7a42b12e2adc925#code) takes a permit and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

permit-ok shows a permit signed by a fresh key passes for that key as owner; permit-wrong shows the same signature fails for another owner; permit-stub shows an owner with code that answers the ERC-1271 magic value still fails, and no-1271 shows the code holds no ERC-1271 selector. approve shows the holder's own call works. supply shows no tokens exist at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit-stub fails with the same reason as permit-wrong and no-1271 finds no selector.
- Ruled out: a live set of holders: supply is 0, so the path is dormant until tokens exist.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
