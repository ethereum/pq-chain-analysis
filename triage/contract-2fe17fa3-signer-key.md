---
id: contract-2fe17fa3-signer-key
format: 2
title: "Blokpax gateway runs requests one listed ECDSA key signs"
status: candidate
severity: MEDIUM
justification: "One forged key runs any request the gateway has rights for; the owner can only replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2fe17fa30a933693b3ae13d82d00ef18299c6435#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x244a3952adffe12b941bb9dacb4ddedb6527a400"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the gateway's rights to a contract that checks a post-quantum signature."
evidence_level: bytecode
checks:
- id: "ecrecover"
  bytecode: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  has: "6001878386866040515f8152602001604052604051610c4a949392919061193d565b6020604051602081039080840390855afa"
  says: "the code lays out the input and staticcalls address 0x01 with all gas, the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "authmap"
  bytecode: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  has: "60015f8273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff16"
  says: "after the recovery the code hashes the address with slot 1 and reads that mapping entry's low byte"
  for:
  - evidence-1
- id: "verify-ok"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  data: "0x6feefc93a268e02c594c15a6d70b3fd609116e6e475d0e98796104b5f12b5b76192759a2000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  says: "the contract accepts the authorizer's signature over the digest its request emitted"
  for:
  - evidence-1
  - evidence-3
  - what
- id: "owner"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  fn: "owner()(address)"
  is: "0x244a3952adffe12b941bb9dacb4ddedb6527a400"
  says: "owner() returns the owner the setters compare with"
  for:
  - evidence-2
  - justification
  - action
- id: "add-ok"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  data: "0x4a4666c10000000000000000000000001111111111111111111111111111111111111111"
  from: "0x244a3952adffe12b941bb9dacb4ddedb6527a400"
  is: "0x"
  says: "addAuthorizer succeeds when the owner calls it"
  for:
  - evidence-2
  - justification
  - action
- id: "add-no"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  data: "0x4a4666c10000000000000000000000001111111111111111111111111111111111111111"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xcb5b8a6e"
  says: "any other caller of addAuthorizer is refused with UserPermissions"
  for:
  - evidence-2
- id: "rm-ok"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  data: "0x8b69759d000000000000000000000000b79f855f4124ae420a85b657ef3c7c29287fe570"
  from: "0x244a3952adffe12b941bb9dacb4ddedb6527a400"
  is: "0x"
  says: "removeAuthorizer succeeds when the owner calls it"
  for:
  - evidence-2
- id: "isauth"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  fn: "isAuthorizer(address)(bool)"
  args: ["0xb79f855f4124ae420a85b657ef3c7c29287fe570"]
  is: true
  says: "the stored authorizer set holds the key the requests recover"
  for:
  - evidence-3
  - what
- id: "digest-log"
  logs: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  topic: "0xb145507a8c914406e782ddef9f4ab6858c6a1409e1ab79f3f8a43dada1782a10"
  from: 26409771
  to: 26409771
  has: "a268e02c594c15a6d70b3fd609116e6e475d0e98796104b5f12b5b76192759a2"
  says: "the request's event carries the digest the signature covers"
  for:
  - evidence-3
- id: "tx"
  tx: "0x519efd3503ce2a2476246357881d9b629410056c7a97f3d987f996af254bd26b"
  to: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  ok: true
  says: "the transaction that ran that request succeeded"
  for:
  - evidence-3
- id: "verify-other"
  call: "0x2fe17fa30a933693b3ae13d82d00ef18299c6435"
  data: "0x6feefc930000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410aa1c97628309374ac2e84bb6b466dab0e5babfacc5418094511dec6a73c64eb72ebb1c5a8a1cbee0decc07c5819ecba9ba04c6d11b47392d0563ca2d09d649b1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xcb5b8a6e"
  says: "the same signature over another digest is refused with UserPermissions"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- blokpaxgatewaymodule-2fe17fa3-rotate-signer-before-migrating
---

## What happens

This gateway runs a request, such as handing out a token, when a listed key has signed it with ECDSA. A quantum attacker who derives that key can have the gateway run requests of its choice.

## Evidence

- The [code](https://etherscan.io/address/0x2fe17fa30a933693b3ae13d82d00ef18299c6435#code) recovers the signer with ecrecover and reads the authorizer flag; clearing that flag refuses that signature.
- The [owner](https://etherscan.io/address/0x244a3952adffe12b941bb9dacb4ddedb6527a400) can call addAuthorizer and removeAuthorizer; any other caller gets UserPermissions.
- [This transaction](https://etherscan.io/tx/0x519efd3503ce2a2476246357881d9b629410056c7a97f3d987f996af254bd26b) ran a request whose digest the stored authorizer key signed.

## Reviewer notes

### Mechanism

The request function 0x9d0331cb takes the account, the target, the call data, a deadline, a request hash, a nonce, a second hash and a 65-byte signature. It refuses a past deadline and a nonce that differs from the stored counter for the request hash, then verifies the signature over the request digest. The verifier 0x6feefc93 requires a 65-byte r||s||v signature, recovers the signer with ecrecover - the code's only STATICCALL, to address 0x01, forwarding all gas - hashes the recovered address with slot 1 and reads that mapping's low byte; a cleared flag or another digest reverts UserPermissions (0xcb5b8a6e). A successful request emits an event carrying the digest the signature covers. addAuthorizer and removeAuthorizer set and clear that flag; both are owner-only (UserPermissions otherwise) and are not pause-gated. The owner is 0x244a3952adffe12b941bb9dacb4ddedb6527a400, an EOA with nonce 119. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway that gets the rights.

### Checks

- eth_getCode at block 26,700,000: 6,891 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x244a3952adffe12b941bb9dacb4ddedb6527a400
- Sourcify and Etherscan for 0x2fe17fa30a933693b3ae13d82d00ef18299c6435: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
