---
id: contract-0a00ae7d-rotate-signer-before-migrating
format: 2
title: Multisig wallet signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; a remaining signer can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  code: bytecode
  code_url: https://etherscan.io/address/0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1#code
  proxy_of: '0xa680a114291bd25ee50c7908efc10a90b81d3fb7'
  copies: 13
  family: 5b97f42b5a63ce699bf89bfcbded6518
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a signer key through the wallet's signer update before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa680a114291bd25ee50c7908efc10a90b81d3fb7'
  has: 556e7265636f676e697a6564207369676e65722e
  says: after recovering each signature the code rejects an address not in its signer list ('Unrecognized signer.')
  for:
  - evidence-1
  - justification
  - what
- id: setsigners
  bytecode: '0xa680a114291bd25ee50c7908efc10a90b81d3fb7'
  has: 4c656e67746873206f66207369676e657220616e6420636f6e66696720617272
  says: a function sets signers with their votes and the vote threshold
  for:
  - action
  - evidence-1
  - justification
- id: selfonly
  bytecode: '0xa680a114291bd25ee50c7908efc10a90b81d3fb7'
  has: 53656e646572206973206e6f742073656c662e
  says: the signer and upgrade functions require the wallet itself as caller ('Sender is not self.')
  for:
  - action
  - evidence-1
- id: upgrade
  selector: '0xa680a114291bd25ee50c7908efc10a90b81d3fb7'
  fn: upgradeTo(address)
  says: the implementation has an upgrade function
  for:
  - notes
- id: threshold
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one vote is enough to act
  for:
  - justification
  - what
- id: added
  logs: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  topic: '0x1c23a9bce40eaff220cb4fd964010a6651a75984da9cb22f354c4bd43fe53442'
  from: 16922291
  to: 16922291
  count: 5
  says: five signers were added when the wallet was created
  for:
  - what
- id: counter
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the wallet''s transaction counter is zero: no signed transaction has run'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: s-d7e5
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0x12189ee33912ddef5306d0eee28f45c369e8986bd7c3364d8ed5fb351e9b3fa1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xd7e576b36cd2b06ca67a3e14bbc88d25ce540834 is a signer with one vote
  for:
  - justification
  - what
- id: n-d7e5
  nonce: '0xd7e576b36cd2b06ca67a3e14bbc88d25ce540834'
  is: 0
  says: 0xd7e576b36cd2b06ca67a3e14bbc88d25ce540834 has never sent a transaction
  for:
  - notes
- id: c-d7e5
  code: '0xd7e576b36cd2b06ca67a3e14bbc88d25ce540834'
  is: empty
  says: 0xd7e576b36cd2b06ca67a3e14bbc88d25ce540834 has no code
  for:
  - notes
- id: s-c389
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0xe459cd1899ef4358c1f816682ac7ac763ee27da72c84b33269195ca4b8679a6d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xc3893a012be400bce754987ccb6cfe6768d7e329 is a signer with one vote
  for:
  - justification
  - what
- id: n-c389
  nonce: '0xc3893a012be400bce754987ccb6cfe6768d7e329'
  is: 0
  says: 0xc3893a012be400bce754987ccb6cfe6768d7e329 has never sent a transaction
  for:
  - notes
- id: c-c389
  code: '0xc3893a012be400bce754987ccb6cfe6768d7e329'
  is: empty
  says: 0xc3893a012be400bce754987ccb6cfe6768d7e329 has no code
  for:
  - notes
- id: s-10cd
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0x37965b9d26177dc40e7c0af60700cf5a41cdc42b90b5c565e444ab3ef053736a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x10cdea0defbbcf8a57576076c8f951302304e760 is a signer with one vote
  for:
  - justification
  - what
- id: n-10cd
  nonce: '0x10cdea0defbbcf8a57576076c8f951302304e760'
  is: 0
  says: 0x10cdea0defbbcf8a57576076c8f951302304e760 has never sent a transaction
  for:
  - notes
- id: c-10cd
  code: '0x10cdea0defbbcf8a57576076c8f951302304e760'
  is: empty
  says: 0x10cdea0defbbcf8a57576076c8f951302304e760 has no code
  for:
  - notes
- id: s-c289
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0x0529f1f1ff9115e7718dd16c7997eabc68b1bcfeded753ed41ed57b075d068ab'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xc2893d9db78c05c186e8e5ee06a2203ff09644f9 is a signer with one vote
  for:
  - justification
  - what
- id: n-c289
  nonce: '0xc2893d9db78c05c186e8e5ee06a2203ff09644f9'
  is: 0
  says: 0xc2893d9db78c05c186e8e5ee06a2203ff09644f9 has never sent a transaction
  for:
  - notes
- id: c-c289
  code: '0xc2893d9db78c05c186e8e5ee06a2203ff09644f9'
  is: empty
  says: 0xc2893d9db78c05c186e8e5ee06a2203ff09644f9 has no code
  for:
  - notes
- id: s-f00b
  storage: '0x0a00ae7da13ec0aa8f0f81de194c089fb5ac38a1'
  slot: '0xfddc8ed29fff38054a4f51eeb6c010aade594f19c74db88f1803017e0dac5f25'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0xf00bb8f04b39ffa76daad357407f89946e267619 is a signer with one vote
  for:
  - justification
  - what
- id: n-f00b
  nonce: '0xf00bb8f04b39ffa76daad357407f89946e267619'
  is: 0
  says: 0xf00bb8f04b39ffa76daad357407f89946e267619 has never sent a transaction
  for:
  - notes
- id: c-f00b
  code: '0xf00bb8f04b39ffa76daad357407f89946e267619'
  is: empty
  says: 0xf00bb8f04b39ffa76daad357407f89946e267619 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0a00ae7d-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy 0x0a00ae7d (EIP-1967) runs 0xa680a114 (unverified). Its execute functions recover each
    signature with ecrecover (all gas forwarded), look the address up in a signer mapping (slot 1: votes, timelock)
    and require the threshold (slot 2 = 1). Signer changes (selector 0xe278efdf) and upgradeTo require msg.sender
    == the wallet, so they run through a signed transaction. Five signers added at creation (block 16,922,291) each
    hold one vote at the block; all are EOAs with nonce 0. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran OK; bytecode shows ecrecover with gas forwarded, signer-mapping lookup, self-only setSigners (0xe278efdf) and upgradeTo, threshold 1 with five EOA signers, so PQ-17 INFORMATIONAL is right."
  claims: "327b6d2c063ae469c88b20f77cd0bf4522e4eb43748cbd4420981ca17d415aa0"
related: []
---

## What happens

This multisig wallet acts on ECDSA signatures from its stored signers; five keys of one vote each count, and one vote is enough. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The wallet holds no ETH and has run no signed transaction.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa680a114291bd25ee50c7908efc10a90b81d3fb7#code) rejects a recovered address not in the signer list; signers change only by a call from the wallet itself.

## Reviewer notes

### Mechanism

Proxy 0x0a00ae7d (EIP-1967) runs 0xa680a114 (unverified). Its execute functions recover each signature with ecrecover (all gas forwarded), look the address up in a signer mapping (slot 1: votes, timelock) and require the threshold (slot 2 = 1). Signer changes (selector 0xe278efdf) and upgradeTo require msg.sender == the wallet, so they run through a signed transaction. Five signers added at creation (block 16,922,291) each hold one vote at the block; all are EOAs with nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: ERC-1271 for signers with code: no outbound isValidSignature call; 0x1626ba7e only appears as the wallet's own view.
- Ruled out: fixed gas: the recovery call forwards GAS.
- Ruled out: dormancy: counter is 0 and the signer keys never sent a transaction; keys are presumed live.

### Questions

- Who holds the five signer keys (team or users), and so whose money the wallet would hold?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
