---
id: kryptosign-99173b5d-entry-by-own-signature-only
format: 2
title: KryptoSign signing needs a signature that recovers to the caller's account
status: confirmed
severity: INFORMATIONAL
justification: The signature must recover to the caller, so an account that moves to real code cannot sign.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99173b5d3bfab79a74072624ddc167ccdd7e19cd'
  name: KryptoSign
  code: verified
  code_url: https://etherscan.io/address/0x9b68a174ca6af1eeaadebffde81e69ac7109c393#code
  proxy_of: '0x9b68a174ca6af1eeaadebffde81e69ac7109c393'
  copies: 2
  family: 0b03c22dd2b48d6c079facd1996183ce
  upgradeable: 'yes'
  admin: '0x0fb27fc77576e9f1fcb3c293379fd706007b8029'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Sign pending documents with the account's own key before moving that account to real code.
evidence_level: source
checks:
- id: name
  source: '0x9b68a174ca6af1eeaadebffde81e69ac7109c393'
  file: contracts/KryptoSign.sol
  line: 9
  has: contract KryptoSign is
  says: the contract is named KryptoSign
  for:
  - name
- id: fn
  source: '0x9b68a174ca6af1eeaadebffde81e69ac7109c393'
  file: contracts/KryptoSign.sol
  line: 36
  has: function signDocument(
  says: signDocument is the signing function
  for:
  - what
- id: rec
  source: '0x9b68a174ca6af1eeaadebffde81e69ac7109c393'
  file: contracts/KryptoSign.sol
  lines:
  - 41
  - 46
  has: .recover(signature) == _msgSender()
  says: the recovered address must equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: implslot
  storage: '0x99173b5d3bfab79a74072624ddc167ccdd7e19cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009b68a174ca6af1eeaadebffde81e69ac7109c393'
  says: the EIP-1967 implementation slot names the implementation
  for:
  - proxy_of
  - upgradeable
- id: adminslot
  storage: '0x99173b5d3bfab79a74072624ddc167ccdd7e19cd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000fb27fc77576e9f1fcb3c293379fd706007b8029'
  says: the EIP-1967 admin slot names the admin
  for:
  - admin
  - upgradeable
- id: own
  call: '0x99173b5d3bfab79a74072624ddc167ccdd7e19cd'
  fn: signDocument(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0xf2a376bca6002828a8172c778ce037f53771632c8f89ac880e0ab16ecb922c6b5243b6f057a4395f6feca857008d11dbec1b99bf83167151a24137481ef0047f1c'
  from: '0x406b6fBd8C109BE20F55Ee3C23af762187C81590'
  says: a call from the key's own account with its own signature succeeds
  is: []
  for:
  - action
  - justification
  - what
- id: other
  call: '0x99173b5d3bfab79a74072624ddc167ccdd7e19cd'
  fn: signDocument(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x7f570c65cd1069f273d749e0b0f75bccc7a4349bb4dcee30dd5b4de4631c9d350876aacb656e04caf739c984278a2ad6353e620c45a4f169f6dda3b4e23115d41c'
  from: '0x406b6fBd8C109BE20F55Ee3C23af762187C81590'
  reverts_with: Invalid Signature
  says: the same call with another key's signature reverts
  for:
  - justification
  - what
- id: stub
  call: '0x99173b5d3bfab79a74072624ddc167ccdd7e19cd'
  fn: signDocument(bytes32,string,bytes)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - x
  - '0x7f570c65cd1069f273d749e0b0f75bccc7a4349bb4dcee30dd5b4de4631c9d350876aacb656e04caf739c984278a2ad6353e620c45a4f169f6dda3b4e23115d41c'
  from: '0x406b6fBd8C109BE20F55Ee3C23af762187C81590'
  reverts_with: Invalid Signature
  override:
    '0x406b6fbd8c109be20f55ee3c23af762187c81590':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call as other, with stub code that answers the ERC-1271 magic value at the caller, still reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x99173b5d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: the entry recovers the signer with ECDSA and the ERC-1271 stub differential
    shows no ERC-1271 branch for a signer with code; refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signDocument (contracts/KryptoSign.sol:41-46) requires recover(signature)==_msgSender(); own passes, other and ERC-1271 stub callers revert Invalid Signature"
  claims: "09059a06b271349645bdffa73b69f7d787d0cd651a1348f1247ffa0adb487fa9"
related: []
---

## What happens

signDocument accepts a signature only if it recovers to the calling account. A call from the key's own account succeeds; another key's signature reverts, also when the caller holds stub code that answers ERC-1271. An account that moves to real code cannot recover to itself, so it cannot sign.

## Evidence

- [signDocument](https://etherscan.io/address/0x9b68a174ca6af1eeaadebffde81e69ac7109c393#code) requires the recovered address to equal the caller.

## Reviewer notes

### Mechanism

fn and rec show the recovery compared with the caller; own passes, other and stub revert with Invalid Signature; the stub differential changes only the caller's code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: stub: a caller holding stub code that answers the ERC-1271 magic value is not accepted for a signature of another key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
