---
id: contract-33b41fe1-signer-upgrade-only
format: 2
title: Six order-signing keys fixed in this contract's code need an upgrade first
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signing key's account takes real code; the live admin multisig swaps keys by upgrade,
  as it has done.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  code: bytecode
  code_url: https://etherscan.io/address/0x33b41fe18d3a39046ad672f8a0c8c415454f629c#code
  proxy_of: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  copies: 2
  family: 77c8091b246880df8258db058535f6d4
  upgradeable: 'yes'
  admin: '0x3305184a01049d7c1e850c6be565bc447212e976'
value:
  usd: 850523
  whose: operator
  basis: held
activity:
  txs_90d: 45031
impact: liveness
action: Before any of the six keys' accounts takes real code, upgrade through the ProxyAdmin to an implementation
  with a new key.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e9be12fd7e00bda01299f46afb2e63c33a707d87'
  says: the proxy runs implementation 0xe9be12fd
  for:
  - notes
- id: admin
  storage: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000003305184a01049d7c1e850c6be565bc447212e976'
  says: the proxy's admin is the ProxyAdmin 0x3305184a
  for:
  - action
  - what
- id: pa-src
  source: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 42
  has: ) public payable virtual onlyOwner {
  says: the ProxyAdmin's owner upgrades the proxy with upgradeAndCall
  for:
  - action
  - what
- id: pa-owner
  call: '0x3305184a01049d7c1e850c6be565bc447212e976'
  fn: owner()(address)
  is: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  says: the ProxyAdmin is owned by the Safe 0x9f8102b1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-th
  call: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs three signatures
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  data: '0xa0e67e2b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004000000000000000000000000c2cce431123b3afd5b7f5183fab5f544e30cacd40000000000000000000000008822b82da9f9f02b99055d62226d59e4faaf4a3c000000000000000000000000d6970196ff8cef3cdd61256c1841a085eecd3ae8000000000000000000000000223c0ef36fee905a40175d92704b1d3624218ee7'
  says: the Safe has four owners
  for:
  - evidence-2
- id: old-impl
  storage: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  at: 26434398
  is: '0x000000000000000000000000da8151d903cd1d4f3572bb16794214b538f35607'
  says: one block before the upgrade the proxy ran implementation 0xda8151d9
  for:
  - evidence-2
- id: up-log
  logs: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 26434399
  to: 26434399
  count: 1
  says: the proxy emitted Upgraded at block 26,434,399
  for:
  - evidence-2
  - justification
- id: up-tx
  tx: '0x05985734f8b314ac8a311a991daa9f51a12d21d2a7cbc58f390c6f58ef50e828'
  to: '0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
  ok: true
  says: the upgrade was a transaction executed by the admin Safe
  for:
  - evidence-2
  - justification
- id: old-lacks
  bytecode: '0xda8151d903cd1d4f3572bb16794214b538f35607'
  has: 7f000000000000000000000000c2896016249ac195b0127a02b20192147f777fad
  absent: true
  says: the previous implementation did not hold key 0xc2896016
  for:
  - evidence-2
  - justification
- id: old-has
  bytecode: '0xda8151d903cd1d4f3572bb16794214b538f35607'
  has: 7f000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb93
  says: the previous implementation held key 0x924465cf
  for:
  - evidence-2
- id: sel
  selector: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers ERC-1271 requests
  for:
  - evidence-1
  - what
- id: isv
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f000000000000000000000000111111125421ca6dc452d289314280a0f8842a651633145f14611a6b575050602094611a1592611a1092613026565b612ab356
  says: isValidSignature hashes with this address when the router 0x111111125421 calls, then recovers (3026) and
    checks the signer (2ab3)
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 6080915f935282805260015afa
  says: the recovery is a staticcall with all gas to the ecrecover precompile
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 16817f000000000000000000000000c2896016249ac195b0127a02b20192147f777fad168114
  says: the recovered address is compared with code constants, starting with key 0xc2896016; no storage is read
  for:
  - action
  - evidence-1
  - justification
  - what
- id: k1
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f000000000000000000000000c2896016249ac195b0127a02b20192147f777fad
  says: key 0xc2896016249ac195b0127a02b20192147f777fad is a constant in the implementation
  for:
  - evidence-1
  - evidence-2
  - what
- id: k2
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f000000000000000000000000e684311f0767e4b5376596c9543ba35c80d684f1
  says: key 0xe684311f0767e4b5376596c9543ba35c80d684f1 is a constant in the implementation
  for:
  - evidence-1
  - what
- id: k3
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f00000000000000000000000038f038b7b6de627e61d81fdb26402a5a4ae51b0c
  says: key 0x38f038b7b6de627e61d81fdb26402a5a4ae51b0c is a constant in the implementation
  for:
  - evidence-1
  - what
- id: k4
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb93
  says: key 0x924465cf8cfc56b56539a5c59f2a85bfd64adb93 is a constant in the implementation
  for:
  - evidence-1
  - what
- id: k5
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f0000000000000000000000003eb5ba7f608609cdc9375c8f8f93861af0b69b1b
  says: key 0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b is a constant in the implementation
  for:
  - evidence-1
  - what
- id: k6
  bytecode: '0xe9be12fd7e00bda01299f46afb2e63c33a707d87'
  has: 7f0000000000000000000000009d56e8efd23dc2e554766842fff09d7c50e0b258
  says: key 0x9d56e8efd23dc2e554766842fff09d7c50e0b258 is a constant in the implementation
  for:
  - evidence-1
  - what
- id: k1-code
  code: '0xc2896016249ac195b0127a02b20192147f777fad'
  is: empty
  says: key 0xc2896016249ac195b0127a02b20192147f777fad has no code
  for:
  - what
- id: k2-code
  code: '0xe684311f0767e4b5376596c9543ba35c80d684f1'
  is: empty
  says: key 0xe684311f0767e4b5376596c9543ba35c80d684f1 has no code
  for:
  - what
- id: k3-code
  code: '0x38f038b7b6de627e61d81fdb26402a5a4ae51b0c'
  is: empty
  says: key 0x38f038b7b6de627e61d81fdb26402a5a4ae51b0c has no code
  for:
  - what
- id: k4-code
  code: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  is: empty
  says: key 0x924465cf8cfc56b56539a5c59f2a85bfd64adb93 has no code
  for:
  - what
- id: k5-code
  code: '0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b'
  is: empty
  says: key 0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b has no code
  for:
  - what
- id: k6-code
  code: '0x9d56e8efd23dc2e554766842fff09d7c50e0b258'
  is: empty
  says: key 0x9d56e8efd23dc2e554766842fff09d7c50e0b258 has no code
  for:
  - what
- id: k1-nonce
  nonce: '0xc2896016249ac195b0127a02b20192147f777fad'
  is: 0
  says: key 0xc2896016249ac195b0127a02b20192147f777fad has nonce 0
  for:
  - notes
- id: k2-nonce
  nonce: '0xe684311f0767e4b5376596c9543ba35c80d684f1'
  is: 0
  says: key 0xe684311f0767e4b5376596c9543ba35c80d684f1 has nonce 0
  for:
  - notes
- id: k3-nonce
  nonce: '0x38f038b7b6de627e61d81fdb26402a5a4ae51b0c'
  is: 0
  says: key 0x38f038b7b6de627e61d81fdb26402a5a4ae51b0c has nonce 0
  for:
  - notes
- id: k4-nonce
  nonce: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  is: 28589
  says: key 0x924465cf8cfc56b56539a5c59f2a85bfd64adb93 has nonce 28589
  for:
  - notes
- id: k5-nonce
  nonce: '0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b'
  is: 28660
  says: key 0x3eb5ba7f608609cdc9375c8f8f93861af0b69b1b has nonce 28660
  for:
  - notes
- id: k6-nonce
  nonce: '0x9d56e8efd23dc2e554766842fff09d7c50e0b258'
  is: 28613
  says: key 0x9d56e8efd23dc2e554766842fff09d7c50e0b258 has nonce 28613
  for:
  - notes
- id: arb-op
  call: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb9300000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000'
  from: '0x924465cf8cfc56b56539a5c59f2a85bfd64adb93'
  is: 0x
  says: key 0x924465cf moves 1 USDC out through arbitraryCalls with no signature
  for:
  - what
  - whose
- id: arb-dead
  call: '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  data: '0x1f3177ba000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000924465cf8cfc56b56539a5c59f2a85bfd64adb9300000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5fc483c5'
  says: any other caller is refused
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33b41fe18d3a39046ad672f8a0c8c415454f629c'
  is: '608403776251'
  says: the proxy holds 608,403.78 USDC
  for:
  - what
- id: fill-tx
  tx: '0x7c826086bc6f5cae43dd74682e8834b33d3d2e2ee791ed6c059e297f3d909d8f'
  to: '0x000000000004444c5dc75cb358380d2e3de08a90'
  ok: true
  says: a real transaction whose callback has the router fill an order with this proxy as maker (fillContractOrderArgs
    0x56a75868)
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-33b41fe1, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified market-maker contract (EIP-1967 proxy of 0xe9be...7d87; bytecode evidence, candidate;
    operator''s 608,403.78 USDC, ~$851k). isValidSignature answers for an ECDSA recovery (all gas) equal to one
    of six keys written into the code, never asking the signer; it gates 1inch router fills of this contract''s
    orders by any taker. Re-rated LOW -> INFORMATIONAL PQ-17, impact liveness: a key that takes real code fails
    only its own signatures, the other five keep working; only an upgrade replaces keys, and the ProxyAdmin 0x3305...e976''s
    owner, a live 3-of-4 Safe, upgraded it at block 26,434,399 (adding three of the six keys). PQ-17 rather than
    PQ-19: the keys can move funds directly with arbitraryCalls, but a direct call cannot make a counterparty take
    a signed order (reader asked the refuter to test this). Refuter agreed with no objection.'
related: []
---

## What happens

This contract confirms signatures for its orders (ERC-1271) only from six keys fixed in its code, by ECDSA; the same keys move its 608,403 USDC by direct calls. A key whose account takes real code stops counting until the admin multisig upgrades; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation](https://etherscan.io/address/0xe9be12fd7e00bda01299f46afb2e63c33a707d87#code) answers isValidSignature by ecrecover, then compares the signer with six addresses fixed in its code.
- The admin Safe (3 of 4) upgraded this proxy in [tx 0x05985734](https://etherscan.io/tx/0x05985734f8b314ac8a311a991daa9f51a12d21d2a7cbc58f390c6f58ef50e828); three of the six keys came with it.
- Orders made by this proxy are filled in real transactions such as [tx 0x7c826086](https://etherscan.io/tx/0x7c826086bc6f5cae43dd74682e8834b33d3d2e2ee791ed6c059e297f3d909d8f).

## Reviewer notes

### Mechanism

Unverified; read from the disassembly. Proxy 0x33b41fe1 (TransparentUpgradeableProxy) runs implementation 0xe9be12fd. isValidSignature (0x1626ba7e, dispatcher to 0x1966): when the caller is the router 0x111111125421ca6dc452d289314280a0f8842a65 the hash is first bound to this address (keccak of hash and address(this)); either way the 65- or 64-byte signature goes to the recovery at 0x3026 (low-s check, staticcall with all gas to 0x01) and the result to 0x2ab3, which compares it with six PUSH32 constants: 0xc2896016, 0xe684311f, 0x38f038b7, 0x924465cf, 0x3eb5ba7f, 0x9d56e8ef. A match returns 0x1626ba7e; no ERC-1271 call goes to the key itself and no storage holds a key, so only an upgrade replaces one. The same 0x2ab3 check gates the operator functions (arbitraryCalls, batchTransfer, batchApprove, rescueEther), so the keys also move the funds directly; an account with real code can still call them. The ProxyAdmin 0x3305184a is owned by Safe 0x9f8102b1 (3 of 4), which upgraded the proxy at block 26,434,399 from 0xda8151d9 (keys 0x924465cf, 0x3eb5ba7f, 0x9d56e8ef) to the current code that adds 0xc2896016, 0xe684311f and 0x38f038b7. All six keys are accounts without code: three have nonce about 28,600, three nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 route for a key with code: 0x2ab3 is a plain equality on code constants; the implementation calls no isValidSignature on the key.
- Ruled out: a setter that replaces a key: the comparison reads PUSH32 constants (immutables) and no storage; the only way to change them is the ProxyAdmin upgrade, which the admin Safe used at block 26,434,399.
- Ruled out: signed-shortcut-lost: the signature gates the router filling this proxy's order for a taker, someone else's act; the keys' direct calls (arbitraryCalls) move funds but do not let a taker fill an order.
- Ruled out: signature-rechecked: the order signature is checked in the same call that fills it.
- Ruled out: funds-locked: arbitraryCalls from a key moves USDC with no signature (arb-op), and a key whose account has real code can still call it, so nothing locks.
- Ruled out: breaks-by-itself: the family replay 0x73ea1803391601b5e48f46dd71b3baaef04ef3062cc07837f70bc8cb365ccecb succeeds under EIP-8151 alone as in its receipt; it ran on the previous implementation 0xda8151d9, and its run with code at the signer is not cited (test code returns 42 by construction, and other steps of that transaction were not checked).
- Ruled out: the old card (findings/33b41fe1-signer-upgrade-only.md) rated LOW; a key holder moving its own account to code is a notice, INFORMATIONAL.
- Ruled out: copies: the dossier names no other address running this implementation; the row notes two addresses share the proxy code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
