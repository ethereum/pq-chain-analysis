---
id: wrappedvara-e9e095fc-signed-shortcut-lost
format: 2
title: Token permit signatures stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only a recovered ECDSA signer; holders can still approve directly, so only the signed
  shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  name: WrappedVara
  code: verified
  code_url: https://etherscan.io/address/0x1d000f7c5eaf56857263dc28f497674df5ef350e#code
  proxy_of: '0x1d000f7c5eaf56857263dc28f497674df5ef350e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9acf8bfa4ccf71fc70e0ecab73c0f25e3c3d764f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call from the account itself before moving that account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1d000f7c5eaf56857263dc28f497674df5ef350e'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: ok
  call: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xfcf75f3077bc12423c011cfbdc8b9309c0a58f8e9bf4ae3605a85e691476d2ba'
  - '0x2ca9ec190e842081581022250c8974e90378b3987f4bc8dc695c9ab5b75825eb'
  says: permit executes for a valid signature by the owner
  is: []
  for:
  - justification
  - what
  - whose
- id: bad
  call: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xfcf75f3077bc12423c011cfbdc8b9309c0a58f8e9bf4ae3605a85e691476d2ba'
  - '0x2ca9ec190e842081581022250c8974e90378b3987f4bc8dc695c9ab5b75825eb'
  reverts_with: '0x4b800e46'
  says: permit refuses the same signature for another owner
  for:
  - what
- id: stub
  call: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xfcf75f3077bc12423c011cfbdc8b9309c0a58f8e9bf4ae3605a85e691476d2ba'
  - '0x2ca9ec190e842081581022250c8974e90378b3987f4bc8dc695c9ab5b75825eb'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'an owner whose account has code that answers the ERC-1271 magic value is still refused: permit never asks
    it'
  for:
  - justification
  - what
- id: approve
  call: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve by the holder works
  for:
  - action
  - justification
  - what
  - whose
- id: supply
  call: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  fn: totalSupply()(uint256)
  is: '1000000000000000'
  says: the token has supply
  for:
  - what
- id: pause
  call: '0xe9e095fc36ba6bfc7086f12c7b18bd2513af4ae0'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e9e095fc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit recovers an ECDSA signer and
    requires the owner (a stub with the ERC-1271 magic value is still refused); not paused, permit executes; a direct
    approve works.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers ECDSA signer and requires it equal owner (ERC20PermitUpgradeable.sol:64-67); stub with 1271 magic still reverts; direct approve works; not paused, permit executes."
  claims: "a12bae1bc56577e5af0a94bafae2f550c9b7f940800ed34f7eddeec17227bef9"
related: []
---

## What happens

The token's permit lets a holder approve a spender with an ECDSA signature, and it is live. It never asks a signer that has real code, so such a holder's signature stops working; a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x1d000f7c5eaf56857263dc28f497674df5ef350e#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover: permit recovers the signer with ECDSA and compares it to the owner, with no ERC-1271 branch. ok and bad: a signature by the owner passes, one for another owner reverts, so the path is live. stub: an owner with a stub that answers the ERC-1271 magic value is still refused. approve: the direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: stub shows no ERC-1271 branch.
- Ruled out: path closed: ok shows permit executes, supply and pause read the token state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
