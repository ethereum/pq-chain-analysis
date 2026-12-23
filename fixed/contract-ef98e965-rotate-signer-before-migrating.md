---
id: contract-ef98e965-rotate-signer-before-migrating
format: 2
title: Stored signing address needs rotating before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signature by another key reverts with the mpc message; the stored address can call changeMPC.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  code: bytecode
  code_url: https://etherscan.io/address/0xef98e9650083ab1a102ae768d53b4182a6c65413#code
  proxy_of: '0x565c828344bda6ab2ce84e40797f753c3075487e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe8f6ce46c5e03d0cbb337c7f8607adcb86798853'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call changeMPC with the new address from the stored address before its account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000565c828344bda6ab2ce84e40797f753c3075487e'
  says: the proxy's implementation slot holds the address whose code runs here
  for:
  - evidence-1
- id: mpc
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  fn: mpc()(address)
  is: '0x2888A13d7A75113c19F0A24c95b76d245869fDE3'
  says: the stored address the signed call compares against, read through this proxy
  for:
  - action
  - what
- id: slot
  storage: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000098'
  is: '0x0000000000000000000000002888a13d7a75113c19f0a24c95b76d245869fde3'
  says: the same address sits in storage slot 0x98 of this proxy
  for:
  - what
- id: mpccode
  code: '0x2888a13d7a75113c19f0a24c95b76d245869fde3'
  is: empty
  says: the stored address holds no code
  for:
  - what
- id: mpcnonce
  nonce: '0x2888a13d7a75113c19f0a24c95b76d245869fde3'
  is: 0
  says: the stored address has sent no transaction
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  is: 0
  says: this proxy's ETH balance reads 0
  for:
  - notes
- id: sigreject
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  data: '0x169052ad00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001c18be7b2ce9151fbb7343832b8237026a0ef4d7d73009ae4cdb7246615df5da805ed7c797c1e687d0ea70dbde124e4e4ba8dfbd26cf0a18f68272dadbaa47738d0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: only accept mpc signature
  says: a call whose signature is by a key other than the stored address reverts with that message
  for:
  - evidence-1
  - justification
  - what
- id: sigaccept
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  data: '0x169052ad00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001c18be7b2ce9151fbb7343832b8237026a0ef4d7d73009ae4cdb7246615df5da805ed7c797c1e687d0ea70dbde124e4e4ba8dfbd26cf0a18f68272dadbaa47738d0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xef98e9650083ab1a102ae768d53b4182a6c65413':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000098': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: '0x4e487b71'
  says: the identical call with slot 0x98 set to the signing key's address no longer reverts with that message
  for:
  - justification
  - what
- id: snocode
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  data: '0x169052ad00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001c18be7b2ce9151fbb7343832b8237026a0ef4d7d73009ae4cdb7246615df5da805ed7c797c1e687d0ea70dbde124e4e4ba8dfbd26cf0a18f68272dadbaa47738d0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xef98e9650083ab1a102ae768d53b4182a6c65413':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000098': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: only accept mpc signature
  says: 'slot 0x98 set to an address that holds no code: the call reverts with that message'
  for:
  - what
- id: sstub
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  data: '0x169052ad00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000001c18be7b2ce9151fbb7343832b8237026a0ef4d7d73009ae4cdb7246615df5da805ed7c797c1e687d0ea70dbde124e4e4ba8dfbd26cf0a18f68272dadbaa47738d0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xef98e9650083ab1a102ae768d53b4182a6c65413':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000098': '0x0000000000000000000000001111111111111111111111111111111111111111'
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: only accept mpc signature
  says: 'the identical call with code at that address that returns the ERC-1271 magic value: the same revert'
  for:
  - what
- id: sel
  selector: '0x565c828344bda6ab2ce84e40797f753c3075487e'
  fn: changeMPC(address)
  says: the implementation's code carries the changeMPC(address) selector
  for:
  - action
- id: setother
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  fn: changeMPC(address)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'MPC: only mpc'
  says: changeMPC called from another account reverts with that message
  for:
  - action
  - justification
- id: setmpc
  call: '0xef98e9650083ab1a102ae768d53b4182a6c65413'
  fn: changeMPC(address)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  from: '0x2888a13d7a75113c19f0a24c95b76d245869fde3'
  is: []
  says: the same call from the stored address does not revert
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
- who: r-0xef98e965, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature by another key reverts with the mpc message; the stored address
    can call changeMPC. (candidate); the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mpc() and slot 0x98 read 0x2888..fDE3 (no code, nonce 0); sigreject/sigaccept/sstub and setother/setmpc back the revert messages, the 0x11 panic, and changeMPC."
  claims: "aa5f2e29d3d79376535462bb1d8bb76bb7db82423fd7b775215a3dee63c983d8"
related: []
---

## What happens

A signature by another key reverts with the mpc message; with that slot set to the signer's address it reverts with an arithmetic panic (0x11). That address holds no code and has sent no transaction. An ERC-1271-answering address in that slot changes nothing: another key's signature still reverts.

## Evidence

- [Code behind the proxy](https://etherscan.io/address/0x565c828344bda6ab2ce84e40797f753c3075487e#code) rejects a signature from another key with 'only accept mpc signature'.

## Reviewer notes

### Mechanism

impl: the proxy runs the implementation's code. slot, mpc: the stored address is read at slot 0x98. sigreject, sigaccept: the same calldata reverts with the mpc message until that slot holds the signing key's address, then it reverts with an arithmetic panic (0x11) instead. snocode, sstub: a code-holding stored address is not asked. setother, setmpc: changeMPC is refused for another account and runs for the stored address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a stored address with code: sstub shows the same revert as snocode.

### Questions

- Other guards on the signed call (the arguments after the signature check) were not read, so the card does not say whether the path can complete.
- A second call that also recovers a signature (it reverts with 'ECDSA: invalid signature' on empty arguments) was not tied to the stored address.
- Whether changeMPC alone replaces the stored address was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
