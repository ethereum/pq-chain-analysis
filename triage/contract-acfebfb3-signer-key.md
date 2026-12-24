---
id: contract-acfebfb3-signer-key
format: 2
title: "Bridge caller runs on two role keys an attacker can derive"
status: candidate
severity: MEDIUM
justification: "Two forged keys send its bridge calls; the admin Safe can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xacfebfb39c6811449c01b9f82c56b448a9d879da#code
  proxy_of: "0x5c55976a6e346d6b55278100a53e461f749714e1"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 4
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum witness signature."
evidence_level: bytecode
checks:
- id: "execgate"
  bytecode: "0x5c55976a6e346d6b55278100a53e461f749714e1"
  has: "5b5f80516020612a3a83398151915261080b81610fc256"
  says: "the signed bridge function first checks the caller against the role stored as a code constant (EXECUTOR_ROLE)"
  for: [what]
- id: "recover"
  bytecode: "0x5c55976a6e346d6b55278100a53e461f749714e1"
  has: "5f6108788286610ffb565b9050610884818561102356"
  says: "the function recovers the signer from the digest and signature, then checks the recovered address"
  for: [what, evidence-1, justification, action]
- id: "ecdsa"
  bytecode: "0x5c55976a6e346d6b55278100a53e461f749714e1"
  has: "7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: "OpenZeppelin ECDSA's upper bound on s, before the call to the ecrecover precompile"
  for: [what, evidence-1]
- id: "witness"
  bytecode: "0x5c55976a6e346d6b55278100a53e461f749714e1"
  has: "5b61104d7f01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7836117af56"
  says: "the recovered address must hold the witness role (checkRole with the role id 0x01e3…b1a7)"
  for: [what, evidence-1]
- id: "witnessrole"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  fn: "WITNESS_ROLE()(bytes32)"
  is: "0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7"
  says: "the witness role id the check uses"
  for: [evidence-1]
- id: "typehash"
  bytecode: "0x5c55976a6e346d6b55278100a53e461f749714e1"
  has: "7f427269646765286279746573206761746577617943616c6c2c75696e74323536"
  says: "the signed message is the EIP-712 type Bridge(bytes gatewayCall,uint256 nonce)"
  for: [evidence-1]
- id: "roleadmin"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the witness role is administered by the default admin role"
  for: [evidence-3]
- id: "haswitness"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7", "0x3f03f469c8cb1ede015f282a219e84016c850c8b"]
  is: true
  says: "0x3f03…0c8b holds the witness role at the block"
  for: [what]
- id: "tx1"
  tx: "0xc3663fbe5d6f6ee5ae2f8c2d50da0249a05b72dc67c6c342c82adf78877a834b"
  to: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  ok: true
  says: "a signed bridge call to this proxy that succeeded"
  for: [evidence-2]
- id: "digest1"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  data: "0x0a6885900000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000001a0170836920cf00000000000000000000000000000000000000000000000000000000000002a4000001ad792ebcb90000000000000000000000000000000000000000000000000000001b995b1440000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000004d4c2700000000000000000000000000000000000000000000000000000000000008d50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000acfebfb39c6811449c01b9f82c56b448a9d879da000000000000000000000000acfebfb39c6811449c01b9f82c56b448a9d879da0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda0291300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000001b990dc8190000000000000000000000000000000000000000000000000000000000002105000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000675f8ea300000000000000000000000000000000000000000000000000000000675fe2a9d00dfeeddeadbeef765753be7f7a64d5509974b0d678e1e3149b02f400000000000000000000000000000000000000000000000000000000"
  is: "0xbf22a8357203db9495b51e778fec3a11c151d2e430a95b27211ef7d612387189"
  says: "the EIP-712 digest of that transaction's gateway call and nonce"
  for: [notes]
- id: "rec1"
  call: "0x0000000000000000000000000000000000000001"
  data: "0xbf22a8357203db9495b51e778fec3a11c151d2e430a95b27211ef7d612387189000000000000000000000000000000000000000000000000000000000000001bca0bc7ec3238b6ac04dbc72c1507ab1ff4c51dce55f6fd77881adc314b6001042b2461e7eba4544a225497f5b2ae090fa04de5b36bdbf0428f073ed24b66b8a7"
  is: "0x0000000000000000000000003f03f469c8cb1ede015f282a219e84016c850c8b"
  says: "that transaction's signature over the digest recovers to 0x3f03…0c8b"
  for: [evidence-2]
- id: "safeadmin"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe"]
  is: true
  says: "the Safe 0x74ed…4abe holds the default admin role at the block"
  for: [evidence-3, justification]
- id: "safethreshold"
  call: "0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the admin Safe needs two signatures"
  for: [evidence-3]
- id: "safeowners"
  call: "0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe"
  fn: "getOwners()(address[])"
  is: ["0xe2febd80f198f8daac35daf409a979b098755616", "0xc2fcf6df3ac4c579f3a05a5c1e37ee2bb65c8328", "0xb4ad366b30433fafc4b8086e478c1bb8a062435e"]
  says: "the admin Safe has three owners"
  for: [evidence-3]
- id: "hasexecutor"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xd57f10d96a1b153768f6f6282c5578d09416d7ac"]
  is: true
  says: "0xd57f…d7ac holds the executor role at the block"
  for: [what]
- id: "do-upgrade"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  data: "0x4f1ef2860000000000000000000000005c55976a6e346d6b55278100a53e461f749714e100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe"
  is: "0x"
  says: "an upgrade passes when 0x74ed…4abe calls it"
  for: [evidence-3, justification, action, notes]
- id: "do-upgrade-other"
  call: "0xacfebfb39c6811449c01b9f82c56b448a9d879da"
  data: "0x4f1ef2860000000000000000000000005c55976a6e346d6b55278100a53e461f749714e100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-3, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-acfebfb3-rotate-signer-before-migrating
---

## What happens

This contract makes bridge calls for its operator. A call needs an account with the executor role to send it and an ECDSA signature from one with the witness role. A quantum attacker who derives both keys can make calls that spend what the contract holds.

## Evidence

- [The signed call](https://etherscan.io/address/0x5c55976a6e346d6b55278100a53e461f749714e1#code) recovers the witness with ECDSA and requires its role.
- [A signed bridge call](https://etherscan.io/tx/0xc3663fbe5d6f6ee5ae2f8c2d50da0249a05b72dc67c6c342c82adf78877a834b) went through in this way.
- The [admin Safe](https://etherscan.io/address/0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe) of two of three owners can upgrade the code and move the roles.

## Reviewer notes

### Mechanism

The proxy runs unverified code. 0x1318cf37 (gatewayCall, signature, nonce) requires EXECUTOR_ROLE of the caller, recovers the signer of the EIP-712 Bridge digest with OpenZeppelin ECDSA, requires WITNESS_ROLE, marks the nonce and passes the call on. The Safe holds the default admin role, which grants both roles, gates execute(address,uint256,bytes) and authorises upgrades. The executor last sent a call in block 22,188,332. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 163 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x5c55976a6e346d6b55278100a53e461f749714e1
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xacfebfb39c6811449c01b9f82c56b448a9d879da: not verified
- Sourcify and Etherscan for 0x5c55976a6e346d6b55278100a53e461f749714e1: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $4
- Ruled out: a witness signature sent by anyone: the caller needs the executor role.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
