---
id: contract-8c0109c7-rotate-signer-before-migrating
format: 2
title: User add and recovery stop if the tenant's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The stored tenant signs each user change; the oracle submits it, and the oracle and tenant can replace the tenant first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x8c0109c76e892a5481b156285faee6f0ab0ff1a0"
  name:
  project:
  label:
  code: decompiled
  code_url: code/aa9439c2b0214861b8555edd0378083909b004af024b4daebc155065f024a0d3.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the tenant with configure before its account takes real code; the oracle and tenant both sign the change.
evidence_level: bytecode
sources:
- who: "skylenet:T-01a29634-496c-75e5-a034-31ba47e729d3, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, glm"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the oracle-gated addUser, configure and recoverUser recover to the stored tenant; the tenant is 7702-delegated (still recovers); configure rotates it first."
  claims: "3790f618214e57e0c7ccad8ec2ff59f6c1addbe9cbb2c199ef55489f6b7c5bbe"
related: []
checks:
- id: oracle
  call: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: oracle()(address)
  is: '0x47244b04311eb97b381e7038a28a9e1f97c2fb7a'
  says: the oracle is 0x47244b04
  for:
  - what
  - evidence-2
- id: tenant
  call: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: tenant()(address)
  is: '0xf3beac30c498d9e26865f34fcaa57dbb935b0d74'
  says: the tenant is 0xf3beac30
  for:
  - what
  - evidence-1
  - evidence-3
- id: dest
  call: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: callDestination()(address)
  is: '0x3fce483a0236ba36869e4e82151006045e7d3331'
  says: recoverUser calls the destination contract 0x3fce483a
  for:
  - what
- id: slot-oracle
  storage: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  slot: '0x2'
  is: '0x00000000000000000000000047244b04311eb97b381e7038a28a9e1f97c2fb7a'
  says: slot 2 holds the oracle
  for:
  - what
- id: slot-tenant
  storage: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  slot: '0x3'
  is: '0x000000000000000000000000f3beac30c498d9e26865f34fcaa57dbb935b0d74'
  says: slot 3 holds the tenant
  for:
  - what
  - justification
- id: slot-dest
  storage: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  slot: '0x5'
  is: '0x0000000000000000000000003fce483a0236ba36869e4e82151006045e7d3331'
  says: slot 5 holds the call destination
  for:
  - what
- id: slot-users
  storage: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000000000000000002b'
  says: the users array has 43 entries
  for:
  - what
  - notes
- id: adduser-sel
  selector: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: addUser(address,uint256,uint8,bytes32,bytes32)
  says: the code has addUser
  for:
  - what
- id: configure-sel
  selector: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: configure(address,address,uint256,uint8,bytes32,bytes32)
  says: the code has configure
  for:
  - what
  - action
- id: recoveruser-sel
  selector: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: recoverUser(address,address,uint256,uint8,bytes32,bytes32)
  says: the code has recoverUser
  for:
  - what
- id: setoracle-sel
  selector: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: setOracle(address)
  says: the code has setOracle
  for:
  - notes
- id: ecrecover
  bytecode: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  has: '60018786868660405180856000191681526020018460ff16815260200183600019168152602001826000191681526020019450505050506020604051808303816000866161da5a03f1'
  says: the code recovers the signer with ecrecover over the digest, v, r and s
  for:
  - what
  - evidence-1
  - justification
- id: tenant-check
  bytecode: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  has: '73ffffffffffffffffffffffffffffffffffffffff16600360009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614'
  says: the recovered address is compared with the stored tenant in slot 3
  for:
  - what
  - evidence-1
  - justification
- id: tenant-code
  code: '0xf3beac30c498d9e26865f34fcaa57dbb935b0d74'
  is: delegation
  says: the tenant is an EIP-7702 delegated account, which still recovers
  for:
  - evidence-3
  - what
- id: oracle-code
  code: '0x47244b04311eb97b381e7038a28a9e1f97c2fb7a'
  is: empty
  says: the oracle is an account with no code
  for:
  - what
- id: adduser-tx
  tx: '0xbc599ab5ec5afca0642f47492e63224681463211d775db20075d201928c5e468'
  to: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  says: the sample transaction called addUser on this contract
  for:
  - evidence-2
  - what
- id: isuser
  call: '0x8c0109c76e892a5481b156285faee6f0ab0ff1a0'
  fn: isUser(address)(bool)
  args: ['0x1e39a7394ebef91026047fd4ad7450a2cc29a4c7']
  is: true
  says: the user added by the sample transaction is still in the list
  for:
  - what
---

## What happens

An oracle-gated registry of users. The oracle submits addUser, configure and recoverUser, and each requires a signature that recovers to the stored tenant. If the tenant's account takes real code, its signature stops recovering; the oracle and tenant can set a new tenant first.

## Evidence

- [Decompiled code](code/aa9439c2b0214861b8555edd0378083909b004af024b4daebc155065f024a0d3.sol) recovers the signer with ecrecover and compares it with the stored tenant in addUser, configure and recoverUser.
- [Transaction](https://etherscan.io/tx/0xbc599ab5ec5afca0642f47492e63224681463211d775db20075d201928c5e468) called addUser from the oracle; the user it added is still recorded.
- [Tenant account](https://etherscan.io/address/0xf3beac30c498d9e26865f34fcaa57dbb935b0d74) holds an EIP-7702 delegation, which still recovers; real code stops it.

## Reviewer notes

### Mechanism

This contract keeps a list of users (43 entries in the array at slot 1). Its oracle (slot 2, 0x47244b04) is the only caller of addUser, configure, recoverUser and setOracle. addUser (selector 0x213ac932) hashes the user and value, recovers the signer with ecrecover and requires it to equal the tenant in slot 3 (0xf3beac30); it then records the user. configure (0x305b73d9) requires the same oracle check, and unless oracle == tenant it requires the tenant's signature over the new tenant, call destination and value; it writes tenant (slot 3) and callDestination (slot 5). recoverUser (0xf32efd3c) requires the tenant's signature, calls callDestination 0x3fce483a with recover(address,address) (0x648bf774) and records the user. setOracle (0x7adbf973) lets the oracle replace itself. Under EIP-8151 the recovery returns no address for an account with real code, so the tenant's signatures stop working; the tenant can vouch in the transaction the oracle sends (the amended text), and the oracle and tenant can replace the tenant with configure before migrating. The tenant at the block is an EIP-7702 delegated account (0xef0100...), which still recovers; only real code stops it.

### Checks

- Header facts: this address alone, at block 26,438,999; not a proxy; 3,895 bytes; not verified, read from the decompiled code in code/aa9439c2b0214861b8555edd0378083909b004af024b4daebc155065f024a0d3.sol.
- Ruled out: a direct call by the tenant: addUser, configure and recoverUser are gated to the oracle (slot 2), and none compares the caller with the tenant.
- Ruled out: another signed function left out of this card: the dispatch has nine selectors; the only ones that call ecrecover are addUser, configure and recoverUser (through the internal ecrecover check at 0xd93).
- Ruled out: a removed reason: the forwarder 0x0f600992 only delegatecalls with empty calldata, but this contract is called directly with calldata (the sample transaction) and checks the tenant's signature, so the forwarder's removal does not cover it.
- The stored tenant at the block has an EIP-7702 delegation, not real code; the oracle is an EOA; both are live.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-21: adduser-tx lost `ok: true` (the sample tx is from before Byzantium, whose receipts have no status); isuser carries the effect, and the evidence bullet now says what the checks show.
- 2026-12-28: re-read for issue #6132: configure is gated to the oracle and, unless oracle equals tenant, also needs the tenant's own ECDSA signature over the new tenant; a placeholder-signature probe reverts for any caller, which is consistent, not a gap. Holds.
