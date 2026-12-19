---
id: liquidethv1-fe18ae03-signed-shortcut-lost
format: 2
title: Permit and signed transfers refuse holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose permit and signed transfers; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  name: LiquidETHV1
  code: verified
  code_url: https://etherscan.io/address/0x7e772ed6e4bfeae80f2d58e4254f6b6e96669253#code
  proxy_of: '0x7e772ed6e4bfeae80f2d58e4254f6b6e96669253'
  copies: 1
  upgradeable: 'yes'
  admin: '0x328a6715c5c0b4bc2b35fa2320b45605ab7b18bc'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve and transfer directly, not signed permits or authorizations, once their account
  takes real code.
evidence_level: onchain
checks:
- id: ecr
  source: '0x7e772ed6e4bfeae80f2d58e4254f6b6e96669253'
  file: LiquidETHV1.sol
  line: 1394
  has: address signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x7e772ed6e4bfeae80f2d58e4254f6b6e96669253'
  file: LiquidETHV1.sol
  line: 1849
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit compares the recovered signer with the owner
  for:
  - evidence-1
  - justification
  - what
- id: twa
  source: '0x7e772ed6e4bfeae80f2d58e4254f6b6e96669253'
  file: LiquidETHV1.sol
  line: 1637
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: a signed transfer compares the recovered signer with the payer
  for:
  - what
- id: impl
  storage: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000007e772ed6e4bfeae80f2d58e4254f6b6e96669253'
  says: the proxy runs the verified implementation
  for:
  - what
- id: paused
  call: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  fn: totalSupply()(uint256)
  is: 2000000000000000000000
  says: the total supply is above zero
  for:
  - what
  - whose
- id: valid
  call: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  data: '0xd505accf00000000000000000000000094acd24cee7c30fca8807b0da258acf597ad3d6e00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b180535002eae13d6a59dd7d18448fc4211ed29851931b039ebafc160eef009e35a008309de8fc457c21e1504b9d4b1803915ffbaaa0ea47359d59d79375080dd'
  is: ''
  says: a permit signed by a throwaway key without code is accepted
  for:
  - what
- id: stub
  call: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b180535002eae13d6a59dd7d18448fc4211ed29851931b039ebafc160eef009e35a008309de8fc457c21e1504b9d4b1803915ffbaaa0ea47359d59d79375080dd'
  reverts_with: 'EIP2612: invalid signature'
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: for an account with code that answers the ERC-1271 magic value, a signature by another key is refused
  for:
  - action
  - justification
  - what
- id: approve
  call: '0xfe18ae03741a5b84e39c295ac9c856ed7991c38e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 1
  from: '0x00000000000000000000000000000000000000cc'
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve works from an account with code
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fe18ae03, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token proxy whose permit and signed-transfer functions accept only an ECDSA-recovered signer,
    no ERC-1271 branch (stub differential); approve works; not paused, supply above zero: live. Blacklist state
    was not read and the card says nothing of it. PQ-19, INFORMATIONAL (was LOW). No reader corrections; refuter
    agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidETHV1.sol:1849) and transferWithAuthorization (:1637) only compare ecrecover's signer; stub and approve checks show the ERC-1271 refusal and the direct path; not paused, supply>0."
  claims: "156b82e670b389b27d4e5b214662a83a00c7375c93a16d583aa4899a9c6c600a"
related: []
---

## What happens

The permit and the signed transfer functions accept a signature only if ECDSA recovery returns the signing account. A holder whose account takes real code can no longer sign them; approve from such an account still works. The signed path is live: not paused, supply above zero.

## Evidence

- [permit](https://etherscan.io/address/0x7e772ed6e4bfeae80f2d58e4254f6b6e96669253#code) requires the ECDSA-recovered signer to equal the owner.

## Reviewer notes

### Mechanism

ecr and permit: the signer is ecrecover's result compared with the owner; twa: the same for signed transfers. valid: a signature from a key without code is accepted. stub: a signature that is not the account's own is refused for an account with code that answers the ERC-1271 magic value. approve: the direct call works from that account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: stub shows an account that answers the magic value is still refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
