---
id: contract-79ba0d5c-rotate-signer-before-migrating
format: 2
title: Bitverse red packet claim key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims fail once the claim key's account takes real code; the root account can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  project:
  code: bytecode
  code_url: https://etherscan.io/address/0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f#code
  proxy_of: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2565874221878ea6f97540bcf0397789273fdd57'
value:
  usd: 77
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the claim key with setBitversePublicKey before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: claimverify
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 6003546114149087906001600160a01b031661191e56
  says: claim passes the key in the low 160 bits of slot 3 to the signature routine
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a323000000000815250905060008133
  says: the routine hashes the signed-message prefix for 20 bytes with the caller's address
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 6001600160a01b0390811690861614
  says: the recovered address is compared for equality with the key
  for:
  - evidence-1
  - justification
  - what
- id: noerc1271
  selector: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: stopcheck
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 600354600090600160a01b900460ff161561132557
  says: claim reverts when bit 160 of slot 3, the stop flag, is set
  for:
  - what
- id: slot3
  storage: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  slot: '0x3'
  is: '0x0000000000000000000000005ebacac108d665819398e5c37e12b0162d781398'
  says: the key is set and the stop flag is clear at the block
  for:
  - evidence-2
  - what
- id: keycode
  code: '0x5ebacac108d665819398e5c37e12b0162d781398'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 5b600380546001600160a01b0319166001600160a01b038316908117909155
  says: setBitversePublicKey writes the new key into the low 160 bits of slot 3
  for:
  - action
  - justification
  - what
- id: rootcheck
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 5b60006104df8183610fa556
  says: the setter's guard checks the caller for role 0, DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: root
  call: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa0e9e9a9eb2ca03740a508f6e5ec1fcdc28f7fa8'
  is: true
  says: 0xa0e9e9a9 holds the root role at the block
  for:
  - action
  - justification
  - what
- id: rootlive
  nonce: '0xa0e9e9a9eb2ca03740a508f6e5ec1fcdc28f7fa8'
  is: 16
  says: the root account has sent transactions
  for:
  - what
- id: team
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 5265737472696374656420746f20626974766572736520726f6f742e
  says: the code names its roles 'bitverse root'
  for:
  - what
- id: refund
  tx: '0x687386d3851a8fd415738f96731dfdb5314c9df9e69e8f59784137b9d51339a7'
  to: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  ok: true
  says: a creator's refund call succeeded
  for:
  - evidence-3
  - what
- id: creator-only
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 6001600160a01b0316338114610d7d57
  says: refund compares the caller with the packet's stored creator, else 'Creator Only'
  for:
  - evidence-3
  - what
- id: not-expired
  bytecode: '0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8'
  has: 5b42610d8f836000015160e060206118a3565b1115610dcf57
  says: refund reverts while the packet's expiry time is after the block's timestamp
  for:
  - evidence-3
  - what
- id: create
  tx: '0x32c717ad4d5c488d4d4a501207d702391581478e32ed53d610ed33c08290874e'
  to: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  ok: true
  says: an outside account funded a packet in 2026
  for:
  - whose
- id: creator-norole
  call: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xaedb538468a8b9a1cdb602571719a7029a8d0ed2'
  is: false
  says: that creator holds no root role
  for:
  - whose
- id: creator-noadmin
  call: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xbf65eb9e9358a1e4aa5b2929b739fdfec1017c58b552f2e8576d77289230ad03'
  - '0xaedb538468a8b9a1cdb602571719a7029a8d0ed2'
  is: false
  says: that creator holds no admin role
  for:
  - whose
- id: admin-role
  call: '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xbf65eb9e9358a1e4aa5b2929b739fdfec1017c58b552f2e8576d77289230ad03'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the root role administers the admin role
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  is: 41233456960568620
  says: ETH held at the block
  for:
  - notes
- id: bit
  call: '0x1a4b46696b2bb4794eb3d4c26f1c55f9170fa4c5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  is: 203007561906641647282
  says: BIT held at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f'
  is: 2380000
  says: USDT held at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-79ba0d5c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-17; claim path live on one key, the root
    account can setBitversePublicKey.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claim recovers the caller's address signed by the slot-3 key; slot 3 shows key set, stop flag clear; root holds role 0 to call setBitversePublicKey"
  claims: "4cdbd5be8bcc25257c909c18c5de245bce23828ac6be04c209886f16cca5bc40"
- who: "reader-41, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show claim recovers the caller's address signed by the slot-3 key; slot 3 has the key set and stop flag clear (live); root holds role 0 for setBitversePublicKey"
  claims: "4d883ad2575c793a3fdbcd6884f563816f7940f14516592c4dd0bb0fcb9e5aa9"
related: []
---

## What happens

Bitverse's red packet pays a claim only if a stored key signed the claimer's address with ECDSA. It is not stopped (its admins can stop it) and the key is set; the root account can replace the key. If the key's account takes real code, claims fail; creators refund expired packets.

## Evidence

- [The claim code](https://etherscan.io/address/0x521dcb66cb144d6761bf4d516caf9bfd03b2efd8#code) recovers who signed the caller's address and compares it with the stored key.
- [The contract](https://etherscan.io/address/0x79ba0d5cd7f2ea63d1741856c01836345bcbce3f) stores key 0x5ebacac108d665819398e5c37e12b0162d781398, an account without code, and its stop flag is unset.
- [A creator took back an expired packet](https://etherscan.io/tx/0x687386d3851a8fd415738f96731dfdb5314c9df9e69e8f59784137b9d51339a7) with refund, which needs no signature.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x521dcb66. claim(bytes32,address,bytes) (selector 0xf7820de6) reverts when bit 160 of slot 3 (the stop flag) is set, then checks the packet's expiry and remaining count, then calls a routine with the low 160 bits of slot 3 (the key). That routine hashes the prefix 'Ethereum Signed Message:\n20' with the caller's address, recovers the signer with the precompile (all gas forwarded) and requires it to equal the key, else 'Verification failed'. setBitversePublicKey (0x7b68cd1c) writes a new key into the low 160 bits of slot 3; it requires DEFAULT_ADMIN_ROLE ('Restricted to bitverse root.'), held at the block by the account 0xa0e9e9a9eb2ca03740a508f6e5ec1fcdc28f7fa8, which has sent 16 transactions. stopContract and resumeContract set and clear the stop flag; they require the role keccak256('BITVERSE_ADMIN'), whose admin role is DEFAULT_ADMIN_ROLE. refund(bytes32) pays the packet's creator after expiry ('Creator Only', 'Not expired yet') with no signature, while the contract is not stopped. At the block the contract holds 0.041233456960568620 ETH, 203.007561906641647282 BIT and 2.38 USDT, the tokens its transfer history shows.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a key with code: the implementation has no isValidSignature selector, and the compare is a plain equality after recovery.
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS, so the higher EIP-8151 price breaks nothing by itself.
- Ruled out: the implementation 0x521dcb66 as the address in use: its own row was settled as removed; this proxy is initialized and holds the state.
- Ruled out: the latest packet created before the block (tx 0x32c717ad..., one-day window) has expired with its 0.0001 ETH unclaimed, so its creator can refund it.

### Questions

- Is any packet still open (unexpired, with claims left) at the block? Listing them needs the creation event logs of this address.
- Which accounts besides 0xa0e9e9a9eb2ca03740a508f6e5ec1fcdc28f7fa8 hold the root or admin role? That needs the RoleGranted logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
