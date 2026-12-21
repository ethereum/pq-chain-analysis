---
id: contract-29a0e314-rotate-signer-before-migrating
format: 2
title: A wallet's client key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the client key's account takes real code; it can be replaced first, with the enclave key co-signing.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  name:
  project:
  label:
  code: decompiled
  code_url: code/2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae.sol
  proxy_of: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  copies: 14
  family: "0x2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae"
  upgradeable: "no"
  admin:
value:
  usd: 9
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace the client key, signed by it and by the enclave key, before the client key's account takes real code.
evidence_level: bytecode
checks:
- id: clone-impl
  bytecode: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  has: "ae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  says: the account's code embeds the implementation address and delegates calls to it
  for:
  - proxy_of
  - upgradeable
  - what
- id: client-slot3
  storage: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000003"
  is: "0x000000000000000000000000a10cb4f5a980e34b64c45b83da7b34df4a4e6a00"
  says: storage slot 3 holds a stored address
  for:
  - evidence-1
  - what
- id: client-getter
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0x109e94cf"
  is: "0x000000000000000000000000a10cb4f5a980e34b64c45b83da7b34df4a4e6a00"
  says: a getter on the implementation returns the same address as storage slot 3
  for:
  - evidence-1
  - what
- id: compare-bytecode
  bytecode: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  has: "6003546001600160a01b03166104ce858585610ee8565b6001600160a01b031614"
  says: in single-key mode (a deployment flag, off here) isValidSignature compares one recovered signature with slot 3's key
  for:
  - notes
- id: isvalidsig-fn
  selector: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers the ERC-1271 isValidSignature selector
  for:
  - what
- id: unrelated-key-fails
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000002"
  - "0x1561852a7ae0d1fba8ef6b3d2ba574f342e577af3fa2c033a51497b387b4e2ce1baccbae6913d2a873dad6cd9b4c2e35acc9602e66505f6ee748ab39d2365d751b"
  is: "0xffffffff"
  says: a 65-byte signature is rejected in this mode
  for:
  - notes
- id: enclave-slot0
  storage: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000f13a3918bf2788b6ef89fe45d5ed8ec8e1310e06"
  says: storage slot 0 holds the enclave key 0xf13a...0e06
  for: [what, notes]
- id: enclave-getter
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0xdbb06c93"
  is: "0x000000000000000000000000f13a3918bf2788b6ef89fe45d5ed8ec8e1310e06"
  says: enclave() returns the same address
  for: [what]
- id: mode-slot1
  storage: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000213d1a274259e4adf72e01a26b4526400fcd42b7"
  says: slot 1 holds the heir key 0x213d...42b7 with its packed single-key flag at zero
  for: [what, notes]
- id: heir-getter
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0x91f2ebb8"
  is: "0x000000000000000000000000213d1a274259e4adf72e01a26b4526400fcd42b7"
  says: heir() returns that address
  for: [what, notes]
- id: isv-pair
  bytecode: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  has: "5b6082821461051057506001600160e01b031961058e565b5f610527856105226041848789611655565b610ee8565b90505f61053c8661052260826041888a611655565b6003549091506001600160a01b03838116911614158061056957505f546001600160a01b0382811691161415"
  says: with the flag off, isValidSignature takes 130 bytes and needs the halves to recover to slot 3's and slot 0's keys
  for: [what, evidence-2]
- id: rotate-sigs
  bytecode: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  has: "5b6003545f54919250610e5a918391899189916001600160a01b03908116918a918a91166111b156"
  says: the replacement function fd189e10 loads slot 3's and slot 0's keys and checks one signature against each
  for: [what, justification, action, evidence-2]
- id: rotate-store
  bytecode: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  has: "600380546001600160a01b031981166001600160a01b038a8116918217909355"
  says: and then writes the new address into slot 3
  for: [justification, action, evidence-2]
- id: rotate-guard
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0xfd189e10000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x05312688"
  says: fd189e10 with a fresh address and two bad signatures passes its other guards at the block and fails on the signature check
  for: [action, notes]
- id: rotate-same
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0xfd189e10000000000000000000000000a10cb4f5a980e34b64c45b83da7b34df4a4e6a00000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x65f1f9fc"
  says: fd189e10 naming the current client is refused with another error, so the function compares the new address with the stored keys
  for: [notes]
- id: heir-path
  bytecode: "0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac"
  has: "5b6001545f54919250610a8a918391889188916001600160a01b039081169189918991166111b156"
  says: c0c3a6b4 checks one signature against slot 1's heir key and one against slot 0's enclave key before running a call
  for: [what, notes]
- id: heir-guard
  call: "0x29a0e314bac075b0da0622dbd571bef22462b703"
  data: "0xc0c3a6b4000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x05312688"
  says: c0c3a6b4 with bad signatures passes its other guards at the block and fails on the signature check
  for: [what, notes]
- id: keys-code
  code: "0xa10cb4f5a980e34b64c45b83da7b34df4a4e6a00"
  is: empty
  says: the client key has no code
  for: [justification]
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x29a0e314bac075b0da0622dbd571bef22462b703"
  is: "6106199013238239"
  says: the account holds 0.0061 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Client key (slot 3) is checked only with the enclave key by ECDSA, and fd189e10 replaces it with both signatures; the bytecode checks and the node's guard reverts at block 26590000 back this."
  claims: "549072fa7a3d59eff7bf4270dfdd9ca55408afee2d437dd1ba32f78e355087db"
related: []
---

## What happens

This wallet clone runs calls and answers ERC-1271 only for signatures from both its client key and an enclave key,
recovered with ECDSA; the heir key with the enclave can also run calls. If the client key's account takes real code,
it can no longer sign here, nor sign its own replacement.

## Evidence

- A [getter](code/2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae.sol) on the account returns the client key stored in its own slot 3, which the signature checks compare against.
- The [runtime code](code/2075f97a6a1e4717d31e7536708a2798f4ad3fbacc6c4d32129d1a2c397f92ae.sol) replaces the client only with signatures from it and the enclave key, and answers ERC-1271 for that pair.

## Reviewer notes

### Mechanism

The address is a minimal clone of an unverified implementation (0xae1b...57ac), read from its disassembly. Storage:
enclave (slot 0), heir with a packed single-key flag (slot 1, flag zero), genesis chain id (slot 2), client (slot 3),
nonce (slot 4), lastSpend (slot 5), cached domain separator (slot 6). With the flag at zero, isValidSignature takes a
130-byte signature whose halves must recover to client and enclave; 865cc004 runs a call on the same pair and
c0c3a6b4 on heir and enclave. fd189e10 replaces the client with signatures from client and enclave over the digest
37b44080(new client, nonce), refusing an address already used as a key. No branch asks a key's own account (no code
check, no nested isValidSignature). Under EIP-8151 a client with real code is not recovered, so the client loses
every path, its replacement included; heir and enclave can still run calls, so nothing held is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; 14 addresses run this code. Client, enclave and heir have no
  code and nonce 0.
- The pairings were read in the disassembly and run on a local copy with chosen keys placed in slots 0, 1 and 3: the
  replacement, a call by client and enclave, a call by heir and enclave, and the 130-byte ERC-1271 answer succeed,
  and the client's 65-byte signature alone is refused. On the node, each signed path reaches its signature check.
- Ruled out: the own-key pattern: the compared keys are stored addresses, not the address the code runs at.
- The flag is written only by the initializer; the single-key branch (client alone) is not live here.

### History

- 2026-12-09: scaffolded and judged from a disassembly of the unverified implementation and on-chain calls.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): fd189e10 replaces the client with the
  client's and the enclave's signatures; the 130-byte path needs both client and enclave; rated INFORMATIONAL, impact
  liveness. The team question is dropped (project stays empty). The card said one client signature suffices; it needs
  the enclave's too.
