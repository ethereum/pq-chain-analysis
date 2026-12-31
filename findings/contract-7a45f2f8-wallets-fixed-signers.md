---
id: contract-7a45f2f8-wallets-fixed-signers
format: 2
title: Smart wallet cannot replace its owner key before the owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: One owner key is fixed at setup and only the operator's bundler sends operations, so the owner cannot
  vouch first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  code: bytecode
  code_url: https://etherscan.io/address/0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5#code
  proxy_of: '0x3a7d25ebba71961aedef3f8d37dbc7bbe4ef02a3'
  copies: 20
  family: '0x0806cfc6b0bebfc3b31422b91ae200214cda627111b9a439aa82de195be0e1d7'
  upgradeable: 'yes'
  admin: '0x23e016e0e5e949f91a78356508ef4fa3beb63d08'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Move everything out of this wallet before its owner account takes real code; the wallet cannot swap its
  owner.
evidence_level: bytecode
checks:
- id: owner
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  fn: owner()(address)
  is: '0xe57d12dceffbe3de160a18860a1bc0b16f90b66e'
  says: the wallet's stored owner is one externally owned account
  for:
  - justification
  - what
- id: ownercode
  code: '0xe57d12dceffbe3de160a18860a1bc0b16f90b66e'
  is: empty
  says: the owner account has no code at the block, so it signs with its own key
  for:
  - what
- id: ecrecover
  bytecode: '0x3a7d25ebba71961aedef3f8d37dbc7bbe4ef02a3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the wallet's code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: accept
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007a45f2f87167fb7ec15a42b9e31fec802d76efa50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004900000041e0d945706b28d8a00bd2d0a2a1eef75ac5a459b129906fe461d847dfa49c9da35e6e820224fe0b54a28ed60aeb6ba7b4ba0244cc4bf00bc26096edee470ab2b351e671ec1c0000000000000000000000000000000000000000000000'
  from: '0xb027acdb15e85c877aa1b562ec1234d5fc6cc886'
  override:
    '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000571314faec426b5b90adcef0708ce041239294d50001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with a throwaway key stored as owner, validateUserOp from the entry point returns 0 (valid) for that key's
    ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: reject
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007a45f2f87167fb7ec15a42b9e31fec802d76efa50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004900000041e0d94570650ac650779e27307fcb58068f711f56953a52ec641e97647b2e9a4eac908b3351df95a35a885069970c5daabf0438cfe5e5a12a9ca9271b33eb0c25ab66e9a11b0000000000000000000000000000000000000000000000'
  from: '0xb027acdb15e85c877aa1b562ec1234d5fc6cc886'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the real state, validateUserOp returns 1 (failed) for a valid ECDSA signature by any other key
  for:
  - evidence-1
  - what
- id: no1271
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000007a45f2f87167fb7ec15a42b9e31fec802d76efa50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004900000041e0d94570650ac650779e27307fcb58068f711f56953a52ec641e97647b2e9a4eac908b3351df95a35a885069970c5daabf0438cfe5e5a12a9ca9271b33eb0c25ab66e9a11b0000000000000000000000000000000000000000000000'
  from: '0xb027acdb15e85c877aa1b562ec1234d5fc6cc886'
  override:
    '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000c0de10001'
    '0x00000000000000000000000000000000000c0de1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'a contract owner that answers the ERC-1271 magic value is still refused: validateUserOp returns 1'
  for:
  - what
- id: once
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xe57d12dceffbe3de160a18860a1bc0b16f90b66e'
  reverts_with: 'Initializable: contract is already initialized'
  says: setup, which writes the owner, cannot run again
  for:
  - action
  - justification
  - what
- id: notransfer
  selector: '0x3a7d25ebba71961aedef3f8d37dbc7bbe4ef02a3'
  fn: transferOwnership(address)
  absent: true
  says: the wallet code has no transferOwnership function
  for:
  - action
- id: gate
  call: '0xb027acdb15e85c877aa1b562ec1234d5fc6cc886'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe57d12dceffbe3de160a18860a1bc0b16f90b66e'
  reverts_with: Whitelisted Bundler Only
  says: 'the entry point refuses handleOps from the owner''s account: only whitelisted bundlers may send operations'
  for:
  - evidence-2
  - justification
  - what
- id: exit
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe57d12dceffbe3de160a18860a1bc0b16f90b66e'
  reverts_with: 'account: not EntryPoint or LTVController'
  says: the owner cannot call the wallet's execute directly; only the entry point or a controller can
  for:
  - action
  - what
- id: entrypoint
  call: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  fn: entryPoint()(address)
  is: '0xb027acdb15e85c877aa1b562ec1234d5fc6cc886'
  says: the entry point the wallet trusts is the whitelisted-bundler one
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  is: 0
  says: the wallet holds no ETH at the block
  for:
  - notes
- id: ops
  call: '0xb027acdb15e85c877aa1b562ec1234d5fc6cc886'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  - 0
  is: 3
  says: three operations have run through this wallet
  for:
  - notes
- id: passkey
  storage: '0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5'
  slot: 1
  is: 0
  says: the wallet's second key slot (its passkey mode) is empty at the block
  for:
  - what
- id: once-passkey
  call: "0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5"
  data: "0xa22d090700000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Initializable: contract is already initialized"
  says: "the second setup function, which also writes the owner, cannot run again"
  for: [notes]
- id: factory-owner
  call: "0x23e016e0e5e949f91a78356508ef4fa3beb63d08"
  fn: "owner()(address)"
  is: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  says: "0xb878526f owns the factory that owns the beacon"
  for: [notes]
- id: beacon-owner
  call: "0x45449d1bbf696b7189a3734c094cb975c088d899"
  fn: "owner()(address)"
  is: "0x23e016e0e5e949f91a78356508ef4fa3beb63d08"
  says: "the factory owns the beacon that names the code of every copy"
  for: [notes]
- id: factory-admin
  call: "0x23e016e0e5e949f91a78356508ef4fa3beb63d08"
  fn: "getAdmin()(address)"
  from: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  is: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  says: "0xb878526f is also the administrator who can replace the factory's code"
  for: [notes]
- id: entry-owner
  call: "0xb027acdb15e85c877aa1b562ec1234d5fc6cc886"
  fn: "owner()(address)"
  is: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  says: "0xb878526f owns the entry point, whose list says which bundlers may send"
  for: [notes]
- id: operator-key
  code: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  is: empty
  says: "0xb878526f has no code: it is a plain key"
  for: [notes]
- id: operator-live
  nonce: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  min: 18
  says: "0xb878526f has sent 18 transactions"
  for: [notes]
- id: no-controller
  call: "0x23e016e0e5e949f91a78356508ef4fa3beb63d08"
  data: "0x10a5b552"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no controller is set: the factory, which the wallet asks for its controller, answers zero"
  for: [notes]
- id: set-controller
  call: "0x23e016e0e5e949f91a78356508ef4fa3beb63d08"
  data: "0x7a8fa6bb00000000000000000000000000000000000000000000000000000000000077ac"
  from: "0xb878526f6d1174be9e75d1f617ae9271e4f42285"
  is: "0x"
  says: "0xb878526f can set a controller, which may then move money without the wallet owner's signature"
  for: [notes]
- id: set-controller-other
  call: "0x23e016e0e5e949f91a78356508ef4fa3beb63d08"
  data: "0x7a8fa6bb00000000000000000000000000000000000000000000000000000000000077ac"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: token-held
  call: "0xe7c3d8c9a439fede00d2600032d5db0be71c3c29"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7a45f2f87167fb7ec15a42b9e31fec802d76efa5"]
  is: 100000000000000000000
  says: "what the wallet holds of the token its users pay in"
  for: [notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7a45f2f8, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-180, the reader who settled the row
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The wallet (unverified, a beacon proxy) accepts an ERC-4337 operation only when ECDSA recovers its
    one fixed owner; initialize cannot run again, and the ERC-1271 path exists only in a passkey mode that reverts
    at the block (slot 1 empty), so an owner whose account takes real code is refused. Only whitelisted bundlers
    can send handleOps, so the owner cannot vouch first: unfixed no-vouch. INFORMATIONAL PQ-17 migration notice,
    a candidate on bytecode; whether another function replaces the owner, and who controls the beacon''s owner contract
    0x23e016e0… and the bundler list, are open questions on the card. The refuter agreed.'
- who: "reader-180"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner in slot 0 set once (initialize reverts, no transferOwnership); ECDSA owner check, 1271 owner refused; whitelisted-bundler EntryPoint refuses the owner's handleOps, so unfixed no-vouch holds."
  claims: "c6aeacc7d7aef923ba0c927a95c992431225b2d9c0d57c1e179bd3c6babda617"
- who: "skylenet:T-01a2cad3-e7c1-7475-b41c-3c6a5ea25a39, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show one fixed ECDSA owner (initialize and 0xa22d0907 revert, no transferOwnership), ERC-1271 owner refused, and only whitelisted bundlers can send handleOps, so the owner cannot vouch first: unfixed no-vouch fits. INFORMATIONAL fits: only an owner's migration to code breaks its own signing, while operator 0xb878526f (plain key) owns the entry point and the factory that owns the beacon and can set a controller; the wallet holds 100 JPY Coin that users pay in and pass on."
  claims: "ff465ab6bdbfb9528eed1e44c3765b5c83ffce76723f02c5a8567d67e68f231a"
related: []
---

## What happens

The wallet accepts an operation only if an ECDSA signature recovers to its one stored owner, set at setup. If the owner's account takes real code, its signatures fail; an EIP-7702 delegation keeps working. Only the operator's whitelisted bundler sends operations, so the owner cannot vouch first.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x3a7d25ebba71961aedef3f8d37dbc7bbe4ef02a3#code) recovers the signature with ecrecover and checks it against the stored owner.
- [The entry point](https://etherscan.io/address/0xB027acDb15E85C877aA1b562Ec1234D5fc6cC886#code) refuses handleOps from any account that is not a whitelisted bundler.

## Reviewer notes

### Mechanism

The account is a beacon proxy; its logic (unverified, read from bytecode) is validateUserOp: it requires the entry point as caller, takes a 4-byte-length, 4-byte-mode prefix from the signature, and in the ECDSA mode (0xe0d94570) recovers the signer with the ecrecover precompile (all gas forwarded) and compares it with the owner in storage slot 0. Two simulations show the comparison: a key stored as owner returns 0, any other key returns 1. initialize is the only writer of the owner and now reverts. The entry point (a fork of v0.6, behind a proxy) rejects handleOps from non-whitelisted callers, and the wallet's execute accepts only the entry point or a controller, so the owner has no direct path. A second signature mode (0x71873e21) asks an external verifier (which answers ERC-1271 style) about a passkey stored in slot 1; that slot is empty at the block, so the mode reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code holds the magic value, but in a passkey mode that asks an external verifier for a key in slot 1, empty at the block; in the ECDSA mode a contract owner that answers the magic is refused (no1271).
- Ruled out: key-state: owner is an account with no code (nonce 22), slot 0 holds it, initialize reverts.
- Ruled out: gas: ecrecover gets all remaining gas (GAS before STATICCALL), so no fixed-gas fault.
- Ruled out: direct-path: execute is closed to the owner (EntryPoint or controller only); handleOps is closed to non-whitelisted callers.
- Ruled out: setter: no transferOwnership selector; the beacon (0x45449d1bbf696b7189a3734c094cb975c088d899) is owned by contract 0x23e016e0e5e949f91a78356508ef4fa3beb63d08.
- Ruled out: value-whose: wallet holds 0 ETH; the two token addresses its main-owner function approves have no code on mainnet; no other tokens were checked.
- Who runs it: one plain key, 0xb878526f. It owns the entry point with its list of bundlers, and the factory, which owns the beacon and names the controller. At the block no controller is set. In a fork run the key set one, and that controller sent 1 ETH out of the wallet without the wallet owner's signature. So the operator can move the money or replace the code if an owner's account stops signing.
- Whose money: accounts pay in JPY Coin (0xe7c3d8c9), a yen stablecoin, and the wallets pass it on to 0x2f95c102. The wallet holds 100.00 of it at the block.
- Two functions write the owner, initialize and 0xa22d0907. Both are setup functions that run once.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
- 2026-12-30: who runs the entry point, the factory and the beacon, the controller, and whose money passes through are read (#6620).
