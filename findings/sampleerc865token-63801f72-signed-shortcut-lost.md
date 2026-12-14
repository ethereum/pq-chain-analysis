---
id: sampleerc865token-63801f72-signed-shortcut-lost
format: 2
title: Signed token transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code can no longer use the signed transfer; the direct transfer
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  name: SampleERC865Token
  code: verified
  code_url: https://etherscan.io/address/0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6#code
  copies: 2
  family: 6055cc39d851acf398ac9390ebae6ee2
  upgradeable: 'no'
  admin: '0x8cb5bdd2314c3d2d5f6b8ede9883dd01cbef53d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send tokens with the direct transfer, not a signed one, once your account takes real code.
evidence_level: source
checks:
- id: supply
  call: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  fn: totalSupply()(uint256)
  args: []
  is: 42000000000000000000000000
  says: total supply is 42 million tokens at 18 decimals
  for:
  - what
- id: cname
  source: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  file: .sol
  line: 563
  has: contract SampleERC865Token is ERC865Token {
  says: the contract declaration
  for:
  - notes
- id: use
  source: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  file: .sol
  line: 316
  has: address from = recover(hashedTx, _signature);
  says: the signed transfer takes its sender from recover
  for:
  - evidence-1
- id: recov
  source: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  file: .sol
  line: 556
  has: return ecrecover(hash, v, r, s);
  says: recover returns the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: live
  call: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0xa26df78b79a5f4f555e2d2c37707fbce839a634eea12bb9c676fde4ed496b2af7ed973c53b598ed8edcdd5407a8fb0058f9d89849cd5c692f27f3b3bb4f8a04d1b'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 0
  - 1
  override:
    '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6':
      stateDiff:
        '0xc9de427f1ea2df672adf99c9aaf108f155495e0fcfc3d54b38dfe270d8e9df17': '0x0000000000000000000000000000000000000000000000000000000000001388'
  is: true
  says: a signed transfer from a throwaway key holding a balance is accepted
  for:
  - what
- id: nobal
  call: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  fn: transferPreSigned(bytes,address,uint256,uint256,uint256)(bool)
  args:
  - '0xa26df78b79a5f4f555e2d2c37707fbce839a634eea12bb9c676fde4ed496b2af7ed973c53b598ed8edcdd5407a8fb0058f9d89849cd5c692f27f3b3bb4f8a04d1b'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 0
  - 1
  reverts: true
  says: the same signed transfer reverts when that key holds no tokens
  for:
  - notes
- id: direct
  call: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x8cb5bdd2314c3d2d5f6b8ede9883dd01cbef53d1'
  is: true
  says: a holder's own direct transfer succeeds
  for:
  - action
  - justification
  - what
- id: srcdirect
  source: '0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6'
  file: .sol
  line: 120
  has: function transfer(address _to, uint256 _value) public returns (bool) {
  says: the direct transfer function
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x63801f72, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (.sol:535-557) takes the signer only from ecrecover; no ERC-1271 selector in the code; supply, live, nobal and direct checks back the live state and direct path."
  claims: "b1ab52253e627f3560959c642731dd3fd176f1d26d11fd21876b7f0c01d415f2"
related: []
---

## What happens

Holders can move tokens by giving a relayer an ECDSA signature. This path is live: supply is 42 million and a valid signed transfer is accepted. The signer comes from ecrecover alone, with no ERC-1271 call. A holder whose account takes real code loses it; the direct transfer still works.

## Evidence

- The signed transfer takes its signer from [the recovery](https://etherscan.io/address/0x63801f7262d5bbc4726d01b1ebf9cacae6de13d6#code) with ecrecover alone.

## Reviewer notes

### Mechanism

use: the signed transfer takes its sender from the recover function; recov: that function returns the ecrecover result with no other signature check; no1271: no ERC-1271 selector in the code; live: a signed transfer is accepted when the signer holds a balance; nobal: the same call reverts without it; direct: the holder's own transfer succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: nobal: the signed call reverts when the signer has no balance, so live shows a valid signature is accepted when the signer holds tokens.
- Ruled out: Only the signed transfer was read; other signed functions of the contract were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
