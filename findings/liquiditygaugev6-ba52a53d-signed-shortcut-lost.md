---
id: liquiditygaugev6-ba52a53d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ecrecover only; the holder's direct approve still works, so only the signed
  shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xba52a53de5b4a68748855dc11f7b7632a5cc533d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with the direct approve call instead of a signed permit before the account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  file: LiquidityGaugeV6.vy
  line: 5
  has: '@title LiquidityGaugeV6'
  says: the contract's title line
  for:
  - name
- id: permit-fn
  source: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed approval function is named permit
  for:
  - what
- id: recover
  source: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ecrecover result to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature check
  for:
  - action
  - evidence-2
- id: valid
  call: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x166390c4916e5ed34cda61bffacce3cf3711bc0c'
  - '0x0000000000000000000000000000000000001234'
  - 1
  - 4102444800
  - 28
  - '0xc00ee92d21b9bb07b454e6b40c6a565a610c9cb7f8e06aca1bf171de53766015'
  - '0x74c3aa6a9ceb36fefdfa73ab685c051db6be42fcd977faa103f808ed7bb03f4e'
  says: a valid owner signature is accepted by permit
  is: true
  for:
  - what
- id: other-owner
  call: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000abcde'
  - '0x0000000000000000000000000000000000001234'
  - 1
  - 4102444800
  - 28
  - '0xc00ee92d21b9bb07b454e6b40c6a565a610c9cb7f8e06aca1bf171de53766015'
  - '0x74c3aa6a9ceb36fefdfa73ab685c051db6be42fcd977faa103f808ed7bb03f4e'
  says: the same signature is refused for another owner
  reverts: true
  for:
  - what
- id: bad-plain
  call: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x166390c4916e5ed34cda61bffacce3cf3711bc0c'
  - '0x0000000000000000000000000000000000001234'
  - 1
  - 4102444800
  - 27
  - '0xc00ee92d21b9bb07b454e6b40c6a565a610c9cb7f8e06aca1bf171de53766015'
  - '0x74c3aa6a9ceb36fefdfa73ab685c051db6be42fcd977faa103f808ed7bb03f4e'
  says: a bad signature is refused for an owner without code
  reverts: true
  for:
  - what
- id: bad-stub
  call: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x166390c4916e5ed34cda61bffacce3cf3711bc0c'
  - '0x0000000000000000000000000000000000001234'
  - 1
  - 4102444800
  - 27
  - '0xc00ee92d21b9bb07b454e6b40c6a565a610c9cb7f8e06aca1bf171de53766015'
  - '0x74c3aa6a9ceb36fefdfa73ab685c051db6be42fcd977faa103f808ed7bb03f4e'
  says: the same bad signature is refused when the owner holds code that answers the magic value
  reverts: true
  override:
    '0x166390c4916e5ed34cda61bffacce3cf3711bc0c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: stub-answers
  call: '0x166390c4916e5ed34cda61bffacce3cf3711bc0c'
  data: '0x01020304'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x166390c4916e5ed34cda61bffacce3cf3711bc0c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code at the owner returns the ERC-1271 magic value
  for:
  - what
- id: approve-stub
  call: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000001234'
  - 1
  from: '0x166390c4916e5ed34cda61bffacce3cf3711bc0c'
  override:
    '0x166390c4916e5ed34cda61bffacce3cf3711bc0c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the direct approve call returns true from an account holding that code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xba52a53de5b4a68748855dc11f7b7632a5cc533d'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xba52a53d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); bad-plain and bad-stub both revert, so no ERC-1271 branch; direct approve (line 527) works from a code account."
  claims: "8de2f5f3ca14217c623249ecb533597e6300afd16bd74a7f97731e8eef8db3da"
related: []
---

## What happens

The gauge's permit approves a spender only if the signature recovers to the owner's address. An owner address holding code that answers the ERC-1271 magic value is never asked; a bad signature fails either way. Direct approve still works for such an account. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0xba52a53de5b4a68748855dc11f7b7632a5cc533d#code) compares the ecrecover result with the owner address.
- [approve](https://etherscan.io/address/0xba52a53de5b4a68748855dc11f7b7632a5cc533d#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit-fn and recover show permit ends with an ecrecover result compared to the owner argument. valid accepts a signature of a throwaway owner key, and other-owner refuses the same signature for another owner. bad-plain and bad-stub are the same call with a wrong v, without and with code at the owner that stub-answers shows returning the magic value; both revert. approve-src and approve-stub show the direct call needs no signature and returns true from an account holding that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: bad-plain and bad-stub differ only by the code at the owner and both revert.
- Ruled out: A direct-call twin: approve-src and approve-stub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
