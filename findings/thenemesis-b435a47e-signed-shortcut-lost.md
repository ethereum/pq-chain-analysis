---
id: thenemesis-b435a47e-signed-shortcut-lost
format: 2
title: NEMS permit and vote signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts are lost; approve and delegate by direct call still work for such holders.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  name: TheNemesis
  code: verified
  code_url: https://etherscan.io/address/0x5e1c4c668122151a9dda3289916f9112a2e0a2e4#code
  proxy_of: '0x5e1c4c668122151a9dda3289916f9112a2e0a2e4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2c69f5c37ee95cdd30312ffbb139b83f85a0415c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: before moving your account to real code, approve and delegate by direct call; do not rely on permits
  or vote signatures.'
evidence_level: source
checks:
- id: psrc
  source: '0x5e1c4c668122151a9dda3289916f9112a2e0a2e4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - what
- id: dsrc
  source: '0x5e1c4c668122151a9dda3289916f9112a2e0a2e4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 161
  - 168
  has: ECDSAUpgradeable.recover(
  says: delegateBySig recovers its signer with ECDSA and delegates for it
  for:
  - evidence-2
  - what
- id: esrc
  source: '0x5e1c4c668122151a9dda3289916f9112a2e0a2e4'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - evidence-2
  - what
- id: pstub
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x700d29076b8b051de79acc9ea4e41cc03ecf4607c8bcfecf4c26c989139506a7'
  - '0x016fbc7e94511badc4327a4a1c4485c2c758d02c73bd8028216537acb5fdb343'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: an owner with real code that answers the ERC-1271 magic value is still refused
  for:
  - justification
  - what
- id: pok
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b700d29076b8b051de79acc9ea4e41cc03ecf4607c8bcfecf4c26c989139506a7016fbc7e94511badc4327a4a1c4485c2c758d02c73bd8028216537acb5fdb343'
  is: 0x
  says: a valid signature of its owner is accepted at the block
  for:
  - what
- id: astub
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an account with real code can approve by direct call
  for:
  - action
  - justification
  - what
- id: dstub
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  data: '0x5c19a95c00000000000000000000000000000000000000000000000000000000000000bb'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 0x
  says: an account with real code can delegate its votes by direct call
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  fn: totalSupply()(uint256)
  is: '500000000000000000000000000'
  says: 500 million tokens exist
  for:
  - whose
- id: safebal
  call: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  fn: balanceOf(address)(uint256)
  args:
  - '0x78B4D41de8235053bD1B602cA30c1346f4F922De'
  is: '6873915670000000000000000'
  says: the team Safe that received the mint holds under 2 percent of the supply; the rest is with other holders
  for:
  - whose
- id: impl-slot
  storage: '0xb435a47ecea7f5366b2520e45b9bed7e01d2ffae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005e1c4c668122151a9dda3289916f9112a2e0a2e4'
  says: the proxy runs the TheNemesis implementation
  for:
  - notes
- id: admin-code
  code: '0x2c69f5c37ee95cdd30312ffbb139b83f85a0415c'
  is: empty
  says: the proxy admin is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0x2c69f5c37ee95cdd30312ffbb139b83f85a0415c'
  min: 276
  says: the proxy admin has sent transactions
  for:
  - notes
- id: lasttx
  tx: '0x0c43c315c9fc1511866f8250541eab9fcc17cf83fe2256bc99e8a6d19634a5ff'
  ok: true
  says: a transaction that moved NEMS at block 26,279,769
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b435a47e, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: NEMS proxy runs ECDSA-only permit and delegateBySig, direct approve
    and delegate open; the refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "afccc1480401a4905974aa83c0649e81c9de3a90144294e01e546ec528b8a0ee"
related: []
---

## What happens

This token accepts a permit or vote signature only if ECDSA recovers the holder; it never asks the account itself. Holders whose accounts take real code lose them; an EIP-7702 delegation still works. The token is not paused and permit accepts valid signatures today; direct approve and delegate work.

## Evidence

- [permit](https://etherscan.io/address/0x5e1c4c668122151a9dda3289916f9112a2e0a2e4#code) requires the ECDSA-recovered signer to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x5e1c4c668122151a9dda3289916f9112a2e0a2e4#code) recovers its signer the same way and delegates for it.

## Reviewer notes

### Mechanism

The proxy delegatecalls the TheNemesis implementation (impl-slot). permit (draft-ERC20PermitUpgradeable.sol 71-72) recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover (ECDSAUpgradeable.sol 152), and requires it to equal the owner; delegateBySig (ERC20VotesUpgradeable.sol 161-168) recovers the signer the same way and delegates its votes. There is no ERC-1271 branch: pstub gives an owner real code that answers the ERC-1271 magic value and permit still reverts with invalid signature. Direct approve and delegate work from an account with real code (astub, dstub). pok is a fresh signature by a test key and is accepted at the block; paused() is false. Pausing only gates transfers (_beforeTokenTransfer), not approvals. The proxy admin is an account without code that has sent 276 transactions (admin-code, admin-nonce), so the team could upgrade the token, but the holders' own signatures are what is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: pstub, an owner with real code answering the magic value, is refused with invalid signature.
- Ruled out: a closed path: paused is false, pok accepts a valid permit at the block, and supply is above zero; tokens last moved in transaction 0x0c43c315 at block 26,279,769 (lasttx).
- Ruled out: a rated issue: no gas amount is fixed in the code (the OZ recover forwards all gas), and a permit or delegation signature is consumed when submitted, not rechecked later.
- Ruled out: whose: the deploying Safe holds about 6.9 million of the 500 million tokens (safebal); the rest is with other holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
