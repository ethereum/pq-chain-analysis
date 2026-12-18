---
id: yapepair-afd577b7-signed-shortcut-lost
format: 2
title: Permit signature check recovers the owner with ecrecover
status: candidate
severity: INFORMATIONAL
justification: permit recovers its signer with ecrecover; the holder's direct approve is declared; the code lacks
  selector 1626ba7e.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  name: YapePair
  code: verified
  code_url: https://etherscan.io/address/0xafd577b7eb4a30c2cbed78c984ec75761adc6aee#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: the contract declaration line
  file: contracts/core/YapePair.sol
  line: 17
  has: contract YapePair is UniswapV2Pair, YapeWrapper {
  for:
  - name
- id: permit-head
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: the permit function header
  file: contracts/helpers/uni-v2/UniswapV2ERC20.sol
  line: 102
  has: function permit(
  for:
  - what
- id: permit-body
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: the whole permit body recovers the signature with ecrecover
  file: contracts/helpers/uni-v2/UniswapV2ERC20.sol
  lines:
  - 102
  - 134
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: the recovered address is required to equal owner
  file: contracts/helpers/uni-v2/UniswapV2ERC20.sol
  line: 130
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: permit approves spender for owner
  file: contracts/helpers/uni-v2/UniswapV2ERC20.sol
  line: 133
  has: _approve(owner, spender, value);
  for:
  - what
- id: approve-head
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: the direct approve header
  file: contracts/helpers/uni-v2/UniswapV2ERC20.sol
  line: 78
  has: function approve(address spender, uint256 value) external returns (bool) {
  for:
  - justification
  - what
- id: approve-act
  source: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  says: the direct approve approves for the caller
  file: contracts/helpers/uni-v2/UniswapV2ERC20.sol
  line: 79
  has: _approve(msg.sender, spender, value);
  for:
  - what
- id: approve-call
  call: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1000
  from: '0x3c1e4f9C5bbd6Ff212fE8A432bd76aE142028C59'
  says: an approve call from an address returns true
  is: true
  for:
  - what
- id: no-1271
  bytecode: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the bytes 1626ba7e
  for:
  - justification
- id: supply
  call: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  fn: totalSupply()(uint256)
  says: totalSupply reads 0
  is: 0
  for:
  - what
- id: permit-good
  call: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  data: '0xd505accf0000000000000000000000003c1e4f9c5bbd6ff212fe8a432bd76ae142028c59000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cf2856723b4222758b6de217babdaf3ed28e800c4e417fdc0989825a6747eefad676d7a8ad2c4a70e627b613e6217e52f42d28e0cc98f030fb94cd9cd1e751a03'
  says: a permit call with a valid signature from a throwaway key returns
  is: ''
  for:
  - what
- id: permit-bad
  call: '0xafd577b7eb4a30c2cbed78c984ec75761adc6aee'
  data: '0xd505accf0000000000000000000000003c1e4f9c5bbd6ff212fe8a432bd76ae142028c59000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cf2856723b4222758b6de217babdaf3ed28e800c4e417fdc0989825a6747eefad676d7a8ad2c4a70e627b613e6217e52f42d28e0cc98f030fb94cd9cd1e751a03'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same call with a changed value reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xafd577b7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers its signer with ecrecover; the holder''s direct approve
    is declared; the code lacks selector 1626ba7e. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecover-vs-owner (UniswapV2ERC20.sol:102-134) and direct approve twin (:78-79) read; valid permit returns on node, so path live; no 1626ba7e."
  claims: "8099e5794436e33724c734edffaca24c2b20fee9b454455120fdff33f2f6f20f"
related: []
---

## What happens

permit recovers the signer with ecrecover, requires it to equal owner, then approves spender. The holder's direct approve is declared, and an approve call returns true. totalSupply reads 0. A valid permit signature returns; a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xafd577b7eb4a30c2cbed78c984ec75761adc6aee#code) recovers with ecrecover and compares the result with owner.

## Reviewer notes

### Mechanism

permit-body recovers the signature with ecrecover; permit-compare requires the recovered address to equal owner; permit-approve then approves. approve-act is the direct twin. permit-good and permit-bad show a valid signature returns and a changed value reverts. no-1271 reads the selector absent from the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a nonzero supply: supply reads 0 (supply).

### Questions

- The deadline argument of permit is a caller input and is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
