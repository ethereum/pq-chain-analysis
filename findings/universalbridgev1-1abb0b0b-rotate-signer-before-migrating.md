---
id: universalbridgev1-1abb0b0b-rotate-signer-before-migrating
format: 2
title: Signed gateway requests fail if the role-1 key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a role-1 key's account takes real code; the gateway is dormant and the owner can grant
  the role anew.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  name: UniversalBridgeV1
  code: verified
  code_url: https://etherscan.io/address/0xc93416df525963cee849ffa364621eab0413c3c3#code
  proxy_of: '0xc93416df525963cee849ffa364621eab0413c3c3'
  copies: 2
  family: a5ce5c0836d622e59939a7508eaa1c87
  upgradeable: 'yes'
  admin: '0x1a472863cf21d5aa27f417df9140400324c48f22'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a key holding role 1 moves its account to real code, grant role 1 to a new key with grantRoles and
  revoke the old one.
evidence_level: executed
checks:
- id: sim-ok
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  data: '0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c04242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ef7b65e220ea3b242c5a8bd8227e8bc8493c3e3ebd3a61f1548da3c4697d94dc5eab1f4697752cfa632092f7c2b292cb2152bcd2b92380af1c20f324bad6aac11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211':
      stateDiff:
        '0x4c39a49e07eca67c0985da40c5a2795562111bb7161f80fb5d478a075a76b499': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x000000000000000000000000000000000000beef':
      code: '0x600160005260206000f3'
  is: 0x
  says: a request signed by a test key, with role 1 given to that key in a simulation, runs through initiateTransaction
  for:
  - evidence-1
  - justification
  - what
- id: sim-norole
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  data: '0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c04242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ef7b65e220ea3b242c5a8bd8227e8bc8493c3e3ebd3a61f1548da3c4697d94dc5eab1f4697752cfa632092f7c2b292cb2152bcd2b92380af1c20f324bad6aac11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x600160005260206000f3'
  reverts_with: '0x1573f645'
  says: the same signed request reverts when the test key does not hold role 1
  for:
  - evidence-1
  - justification
  - what
- id: sim-empty
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  data: '0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c04242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211':
      stateDiff:
        '0x4c39a49e07eca67c0985da40c5a2795562111bb7161f80fb5d478a075a76b499': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x000000000000000000000000000000000000beef':
      code: '0x600160005260206000f3'
  reverts_with: '0x8baa579f'
  says: a signature whose recovery returns no address reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xc93416df525963cee849ffa364621eab0413c3c3'
  has: 6020600160806000855afa5191503d611c2b57638baa579f
  says: the implementation calls the ecrecover precompile with all remaining gas and reverts InvalidSignature when
    it returns nothing
  for:
  - what
- id: rolecheck
  bytecode: '0xc93416df525963cee849ffa364621eab0413c3c3'
  has: '82600161060556'
  says: the recovered address is passed with role 1 to the role check
  for:
  - what
- id: no1271
  selector: '0xc93416df525963cee849ffa364621eab0413c3c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the implementation
  for:
  - what
- id: no1271-legacy
  selector: '0xc93416df525963cee849ffa364621eab0413c3c3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the implementation
  for:
  - what
- id: impl
  storage: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c93416df525963cee849ffa364621eab0413c3c3'
  says: the gateway runs the implementation 0xc934...c3c3
  for:
  - notes
- id: onlyproxy
  bytecode: '0xc93416df525963cee849ffa364621eab0413c3c3'
  has: 308103610b7c57639f03a026
  says: initiateTransaction reverts UnauthorizedCallContext when run on the implementation itself
  for:
  - notes
- id: owner
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  fn: owner()(address)
  is: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  says: the gateway's owner is 0x1a47...8f22
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  is: 2
  says: the owner has sent 2 transactions
  for:
  - notes
- id: grant-ok
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  data: '0x1c10893f000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  is: 0x
  says: the owner can call grantRoles at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke-ok
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  data: '0x4a4ee7b10000000000000000000000001629ce9df01b10e7cf8837f559037a49d983aa100000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  is: 0x
  says: the owner can revoke role 1 from 0x1629...aa10 at the block
  for:
  - action
  - evidence-2
- id: signer-role
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  fn: hasAllRoles(address,uint256)(bool)
  args:
  - '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  - '1'
  is: 'true'
  says: 0x1629...aa10 holds role 1 at the block
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  is: empty
  says: 0x1629...aa10 is an account without code
  for:
  - what
- id: granted
  logs: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  topic: '0x715ad5ce61fc9595c7b415289d59cf203f23a94fa06f04af7e489a0a76e1fe26'
  topics:
  - '0x0000000000000000000000001629ce9df01b10e7cf8837f559037a49d983aa10'
  from: 22240827
  to: 22240827
  count: 1
  says: RolesUpdated in the deployment block gave 0x1629...aa10 role 1
  for:
  - evidence-2
- id: deploy-tx
  tx: '0x1d143de8347776bf4d85065911a6e1bd508ca92306b701bbadfe9958cd9d8ac5'
  to: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  ok: true
  says: the deployment transaction succeeded
  for:
  - evidence-2
- id: unpaused
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  fn: isPaused()(bool)
  is: 'false'
  says: the gateway is not paused
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  is: '0'
  says: the gateway holds no ETH
  for:
  - notes
- id: guard-slot
  storage: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  slot: '0x0000000000000000000000000000000000000000000000929eee149b4bd21268'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the reentrancy guard slot on the gateway is zero at the block
  for:
  - evidence-3
  - justification
  - what
- id: guard-enter
  bytecode: '0xc93416df525963cee849ffa364621eab0413c3c3'
  has: 3068929eee149b4bd212685403
  says: the guard compares the slot with the running address on entry and reverts if they match
  for:
  - evidence-3
  - what
- id: guard-exit
  bytecode: '0xc93416df525963cee849ffa364621eab0413c3c3'
  has: 3868929eee149b4bd2126855
  says: the guard writes the code size, never zero, to the slot when a guarded call finishes
  for:
  - evidence-3
  - justification
  - what
- id: sim-guard
  call: '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
  data: '0xe569cce8000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c04242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ef7b65e220ea3b242c5a8bd8227e8bc8493c3e3ebd3a61f1548da3c4697d94dc5eab1f4697752cfa632092f7c2b292cb2152bcd2b92380af1c20f324bad6aac11c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000c0de'
  override:
    '0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211':
      stateDiff:
        '0x4c39a49e07eca67c0985da40c5a2795562111bb7161f80fb5d478a075a76b499': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000929eee149b4bd21268': '0x0000000000000000000000001abb0b0b5215cfb825e6e757c5eeab48cb4b2211'
    '0x000000000000000000000000000000000000beef':
      code: '0x600160005260206000f3'
  says: the same passing request reverts with Reentrancy when the guard slot holds the gateway's own address, so
    initiateTransaction is guarded
  reverts_with: '0xab143c06'
  for:
  - evidence-3
  - what
- id: namesrc
  source: '0xc93416df525963cee849ffa364621eab0413c3c3'
  file: src/UniversalBridgeV1.sol
  line: 40
  has: contract UniversalBridgeV1 is EIP712, Initializable, UUPSUpgradeable, OwnableRoles, ReentrancyGuard {
  says: the verified source of the implementation the gateway runs declares the contract UniversalBridgeV1
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1abb0b0b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniversalBridgeV1 gateway proxy 0x1abb0b0b runs implementation 0xc934...c3c3. initiateTransaction
    checks an EIP-712 request with the ecrecover precompile and only lets it through if the recovered address holds
    role 1. An empty recovery reverts InvalidSignature (0x8baa579f), and there is no ERC-1271 path. Role 1 is held
    by 0x1629...aa10, an account with no code. The owner 0x1a47...8f22, also an account with no code, can grant
    and revoke the role at block 26438999. The gateway is not paused but is dormant. A Solady reentrancy guard on
    initiateTransaction writes the code size, never zero, to slot 0x929eee149b4bd21268 on every successful exit.
    A simulation with that slot set reverts 0xab143c06. On the proxy the slot reads 0 at block 26438999, so no request
    has ever completed. Rating INFORMATIONAL PQ-17 (liveness): give role 1 to a new key before the current role-1
    account takes real code. A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm role-1 ECDSA authorization, empty-recovery rejection, owner rotation, and an unpaused dormant gateway; no duplicate is listed."
  claims: "24dbcb919e8c3d8764046a66b60e878d8b885b4895ce6af1c45e10e71321a5a5"
related: []
---

## What happens

This gateway runs a request only if a key holding role 1 signed it with ECDSA. It is not paused but dormant: no request has ever completed. A plain account holds the role. If it takes real code, its requests fail; an EIP-7702 delegation still works. The owner, a plain account, can grant the role.

## Evidence

- A simulated request on the [gateway](https://etherscan.io/address/0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211#code) passes when its signer holds role 1; it reverts without the role or when recovery returns nothing.
- Role 1 went to 0x1629...aa10 at [deployment](https://etherscan.io/tx/0x1d143de8347776bf4d85065911a6e1bd508ca92306b701bbadfe9958cd9d8ac5); the owner can grant and revoke it.
- A guard on initiateTransaction writes a nonzero value to its slot after every successful call; that slot on the [gateway](https://etherscan.io/address/0x1abb0b0b5215cfb825e6e757c5eeab48cb4b2211#code) is still zero at the block, so no request has completed.

## Reviewer notes

### Mechanism

The proxy delegates every call to the implementation 0xc934...c3c3 in its EIP-1967 slot. initiateTransaction (0xe569cce8) takes a request (id, token, amount, target, spender, deadline, a fee address and rate, call data, extra data) and a signature. It rejects an expired deadline, hashes all fields as EIP-712 typed data (domain UniversalBridgeV1, version 1) and recovers the signer with the ecrecover precompile, forwarding all gas; when the precompile returns nothing it reverts InvalidSignature. The request passes only if the recovered address holds role 1 (hasAllRoles) and the id is unused; otherwise it reverts 0x1573f645. A reentrancy guard at slot 0x929eee149b4bd21268 sets that slot to the code size, never zero, on every successful exit; on the gateway it reads zero at the block, so no request has ever completed: the gateway is dormant. It then marks the id used, checks the pause flag and a restriction list, takes fees, and moves the caller's tokens or ETH to the target, with an optional call. Simulations at the block: a test key given role 1 by a storage override passes, the same request without the role reverts 0x1573f645, and a signature that recovers nothing reverts 0x8baa579f. The owner grants and revokes roles (grantRoles, revokeRoles); simulated calls from it succeed. Under EIP-8151 a role-1 key whose account takes real code recovers nothing, so its requests revert until the owner grants the role to another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas.
- Ruled out: code not in use here: this proxy is a standalone gateway with its own owner and role-1 holder, who can start it at any time; the implementation refuses initiateTransaction when called directly.
- Ruled out: a signature another party holds and relies on: a signature only lets the caller run its own request before the deadline, once per id.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
