---
id: contract-d5816392-signed-shortcut-lost
format: 2
title: AllUnity AUT permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders who move their account to real code lose permit but keep approve; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  project: allunity
  code: bytecode
  code_url: https://etherscan.io/address/0xd5816392cca087e3c00792b2be00d5abfad00021#code
  proxy_of: '0x2f68f365fa3ef2136c05146890ca3b5990aa70b3'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002f68f365fa3ef2136c05146890ca3b5990aa70b3'
  says: the proxy runs the implementation 0x2f68f365 at the block
  for:
  - evidence-1
- id: name
  call: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  fn: name()(string)
  args: []
  is: AllUnity
  says: the token names itself AllUnity
  for:
  - what
- id: team
  source: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  file: contracts/AutProxy.sol
  line: 6
  has: security@allunity.com
  says: the verified proxy names AllUnity as its security contact
  for:
  - project
- id: permit-sel
  selector: '0x2f68f365fa3ef2136c05146890ca3b5990aa70b3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has an EIP-2612 permit
  for:
  - what
- id: recover
  bytecode: '0x2f68f365fa3ef2136c05146890ca3b5990aa70b3'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: no-1271
  call: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000066666666666666666666666666666666666666660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000002b146f6b0415d88dd0bb8fcb83de643c93f6b46e0000000000000000000000005555555555555555555555555555555555555555'
  says: permit for an owner with code that accepts any ERC-1271 signature still fails on the ECDSA signer check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6666666666666666666666666666666666666666'
  - '1'
  from: '0x2f68f365fa3ef2136c05146890ca3b5990aa70b3'
  is: true
  says: an account with real code can approve a spender by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd5816392cca087e3c00792b2be00d5abfad00021'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no AUT has been minted or none remains at the block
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
- who: r-d5816392b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AllUnity (AUT) proxy (implementation 0x2f68f365, unverified): permit refuses even an owner whose
    code accepts any ERC-1271 signature, approve stays open, supply 0: PQ-19 INFORMATIONAL notice, candidate on
    bytecode evidence. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ignores ERC-1271 (no-1271 override reverts ERC2612InvalidSigner), recovery is precompile 1, direct approve from a code account returns true; a valid permit succeeds at the block"
  claims: "9a2c8ff0dd0600afbc1ae94c139a3ac813d4abbce183c61b28ea23a04e132693"
related: []
---

## What happens

AllUnity's AUT token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit never asks an account with real code, so such a holder loses it under EIP-8151; approve and EIP-7702 delegations keep working. No AUT exists at the block.

## Evidence

- A [permit](https://etherscan.io/address/0x2f68f365fa3ef2136c05146890ca3b5990aa70b3#code) for an owner whose code accepts any ERC-1271 signature still reverts with ERC2612InvalidSigner.
- The [token](https://etherscan.io/address/0xd5816392cca087e3c00792b2be00d5abfad00021#code) accepts a direct approve from an account with real code.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin ERC1967Proxy (AutProxy) whose implementation slot names 0x2f68f365, unverified UUPS code with the OpenZeppelin v5 ERC20Permit selectors and errors (permit, nonces, DOMAIN_SEPARATOR, ECDSAInvalidSignature, ERC2612InvalidSigner). permit recovers the signer through the ecrecover precompile with all gas forwarded (PUSH1 1, GAS, STATICCALL) and requires it to equal owner; it has no ERC-1271 branch: a simulated owner whose code answers 0x1626ba7e to any call still gets ERC2612InvalidSigner. approve, transferAndCall and approveAndCall (ERC-1363) let the holder act directly. totalSupply is 0 and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the override call with a contract owner that answers the magic value reverts with ERC2612InvalidSigner.
- Ruled out: a fixed gas amount: the recovery forwards all gas (60015afa); no 3000-gas constant (610bb8) is in the code.
- Ruled out: other copies: review/data copies_at_block lists only this proxy as running 0x2f68f365, and the implementation alone is not in use.
- Ruled out: who holds DEFAULT_ADMIN_ROLE (and so can upgrade) needs role logs; the notice does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
