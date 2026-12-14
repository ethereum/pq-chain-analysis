---
id: stablechaintoken-baa013a1-signed-shortcut-lost
format: 2
title: JPY Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only after moving its account to real code, and it can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  name: StableChainToken
  code: verified
  code_url: https://etherscan.io/address/0x03829e9873572f44973acd075867a08b11863ebc#code
  proxy_of: '0x03829e9873572f44973acd075867a08b11863ebc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x94d143f1f30f7288c2570b3954a3b41bccb6579b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to approve spenders with a direct approve call instead of
  permit.
evidence_level: source
checks:
- id: recover
  source: '0x03829e9873572f44973acd075867a08b11863ebc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x03829e9873572f44973acd075867a08b11863ebc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the allowance of msg.sender for a spender without a signature
  for:
  - evidence-2
  - what
  - whose
- id: no1271
  selector: '0x03829e9873572f44973acd075867a08b11863ebc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: live
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit with a wrong signature reverts at the signer comparison (ERC2612InvalidSigner), so the path is
    live
  for:
  - what
- id: stub-permit
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'with an owner whose code answers ERC-1271, a wrong signature still reverts: permit never asks the account'
  for:
  - evidence-1
  - justification
  - what
- id: stub-approve
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called from an account that holds code succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the total supply is 100000000000000000000000000 raw units
  for:
  - whose
- id: name
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: name()(string)
  is: JPY Token
  says: the token's name is JPY Token
  for:
  - what
- id: symbol
  call: '0xbaa013a15082abef5698158f90cee2b8ff6162be'
  fn: symbol()(string)
  is: JPYT
  says: the token's symbol is JPYT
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
- who: r-baa013a1, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor: delegateBySig (vote delegation) is a second ECDSA-only signed path, also without ERC-1271,
    with direct delegate() as alternative; the card names only permit'
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit recovers only through ECDSA (a
    stub owner answering ERC-1271 is still refused); the proxy is initialized, unpaused and has supply (live as
    read); a direct approve works.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit only ECDSA-recovers and compares to owner (ERC20PermitUpgradeable.sol:64-66), stub-permit reverts with 1271 code, approve (ERC20Upgradeable.sol:143-147) works, unpaused and live."
  claims: "63586aa47b16a2e3d45a7a430b09337ab86405762515bf8c650644a76a4a0b52"
related: []
---

## What happens

The JPY Token (JPYT) lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit, which is open today. A holder whose account takes real code can no longer use permit and keeps approve, because permit never asks the holder's account.

## Evidence

- [permit](https://etherscan.io/address/0x03829e9873572f44973acd075867a08b11863ebc#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it never asks the owner's account.
- [approve](https://etherscan.io/address/0x03829e9873572f44973acd075867a08b11863ebc#code) sets the caller's allowance for a spender with no signature.

## Reviewer notes

### Mechanism

permit (check recover) recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals the owner argument. A call at the block with a wrong signature reaches that comparison (live), and the token is not paused (paused). With the owner set to an account holding code that answers the ERC-1271 magic value, permit still reverts (stub-permit), and the runtime code has no isValidSignature(bytes32,bytes) selector (no1271). approve called from that same account succeeds (stub-approve).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: stub-permit and no1271 show permit compares the recovered address only.
- Ruled out: a closed signed path: live and paused show a call reaches the signer comparison.
- Ruled out: other signed paths (delegateBySig) and a fixed gas amount: not read for this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
