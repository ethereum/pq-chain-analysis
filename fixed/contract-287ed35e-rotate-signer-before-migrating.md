---
id: contract-287ed35e-rotate-signer-before-migrating
format: 2
title: Stored signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Once configured, signatures fail only if a signer's account takes real code; the owner can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  code: bytecode
  code_url: https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code
  copies: 2
  family: deb95db3deae3bbdff69e826d351d6e0
  upgradeable: 'no'
  admin: '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any signer key with setBifrostAddr before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: reg-sel
  selector: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: registerUser(uint32,address[],bytes32[])
  says: the contract exposes registerUser(uint32,address[],bytes32[])
  for:
  - notes
- id: ecrecover
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 6020604051602081039080840390855afa
  says: the bytecode has the ecrecover staticcall sequence, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3a7b8e9b675b503929153bcc6826abcd3095abf7fd7655ffed2b1e5601be2031000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b9'
  is: '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the signature in the call recovers to 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266
  for:
  - what
- id: signer-check
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 6005602052919091205490935015159050610c3d57
  says: the recovered address is looked up in mapping slot 5 and must be nonzero
  for:
  - evidence-1
  - what
- id: reg-revert
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: ecrecover fail
  says: registerUser with a signer not in the mapping reverts ecrecover fail
  for:
  - evidence-1
  - what
- id: reg-ok
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x287ed35ece368ad559ed6e493167c0d69889361a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000001543da6368937d7d377707d8a3663a024fd4ae66'
        '0xa216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the database slot and a signer entry set, registerUser returns true
  for:
  - notes
- id: reg-db-zero
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x287ed35ece368ad559ed6e493167c0d69889361a':
      stateDiff:
        '0xa216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: with a signer entry but the database unset, registerUser reverts
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a signer with real code is not asked
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature selector
  for:
  - what
- id: owner
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: owner()(address)
  is: '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
  says: the owner is 0x570ae8d640c882f1320e5cade5bc8b6224188aef
  for:
  - what
- id: owner-admin
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: admins(address)(uint256)
  args:
  - '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
  is: 1
  says: the owner is an admin on this contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
  is: empty
  says: the owner account has no code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
  is: 110
  says: the owner has sent 110 transactions, so its key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl-db
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: db()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation's database address is zero at the block
  for:
  - evidence-3
  - what
- id: impl-slot4
  storage: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  slot: '0x4'
  is: 0
  says: storage slot 4, the database address, is zero
  for:
  - notes
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x287ed35ece368ad559ed6e493167c0d69889361a'
  is: 0
  says: the implementation holds 0 ETH at the block
  for:
  - notes
- id: setdb-sel
  selector: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: setDB(address)
  says: the contract exposes setDB(address)
  for:
  - notes
- id: setdb-slot4
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 600480546001600160a01b0319166001600160a01b039290921691909117905556
  says: setDB writes the database address to storage slot 4
  for:
  - evidence-3
  - what
- id: setdb-owner-ok
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0x654018820000000000000000000000001543da6368937d7d377707d8a3663a024fd4ae66'
  from: '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
  is: 0x
  says: the owner can call setDB at the block
  for:
  - evidence-3
  - what
- id: setdb-nonowner
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0x654018820000000000000000000000001543da6368937d7d377707d8a3663a024fd4ae66'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only Admin
  says: a caller that is not the owner or an admin is refused
  for:
  - notes
- id: setbifrost-sel
  selector: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  fn: setBifrostAddr(address,uint256)
  says: the contract exposes setBifrostAddr(address,uint256)
  for:
  - action
- id: setbifrost-slot5
  bytecode: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  has: 6001600160a01b0390911660009081526005602052604090205556
  says: setBifrostAddr writes the signer mapping in storage slot 5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setbifrost-owner-ok
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0xd715bb57000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x570ae8d640c882f1320e5cade5bc8b6224188aef'
  is: 0x
  says: the owner can call setBifrostAddr at the block
  for:
  - action
  - evidence-2
  - what
- id: setbifrost-nonowner
  call: '0x287ed35ece368ad559ed6e493167c0d69889361a'
  data: '0xd715bb57000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb922660000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: only Admin
  says: a caller that is not the owner or an admin is refused
  for:
  - notes
- id: proxy-slot3
  storage: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  slot: '0x3'
  is: '0x000000000000000000000000287ed35ece368ad559ed6e493167c0d69889361a'
  says: the proxy's implementation slot 3 holds this address
  for:
  - notes
- id: proxy-delegatecall
  bytecode: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  has: 6003546001600160a01b03163660008037600080366000845af4
  says: the proxy reads slot 3 and delegatecalls it
  for:
  - notes
- id: proxy-db
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  fn: db()(address)
  is: '0x1543da6368937d7d377707d8a3663a024fd4ae66'
  says: the proxy's database is 0x1543da6368937d7d377707d8a3663a024fd4ae66
  for:
  - notes
- id: proxy-owner
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  fn: owner()(address)
  is: '0x9f29f2f4d2b243c11c094ae98f84775fb6659037'
  says: the proxy's owner is 0x9f29f2f4d2b243c11c094ae98f84775fb6659037
  for:
  - notes
- id: proxy-reg-ok
  call: '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7'
  data: '0x549349f5000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000000a200000000000000000000000000000000000000000000000000000000000000a300000000000000000000000000000000000000000000000000000000000000a40000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001bee309330789c959f2809495c53f2e433a625bb4e1dd1a3881dabef5b1ade594c4495a86227c2e207682231d10d6c897aa7232f15ad7852c4ac4a34c0c00694b900000000000000000000000000000000000000000000000000000000000000b4'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0xab6af9a773f9cba6b15db625ac51daa2f1a894e7':
      stateDiff:
        '0xa216b631070bf6f9317435cc754a1c420aa67da33584785a0fc287e179d88794': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a signer entry, registerUser on the proxy returns true against its database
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
- who: r-287ed35e-5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This implementation is a dormant PQ-17 notice: its signer mapping is checked with ECDSA and replaced
    by an owner-or-admin setter, its database is unset at the block, and its live owner 0x570ae8d640c882f1320e5cade5bc8b6224188aef
    can set the database and a signer and reopen the path. The study filed the row LOW; a migration notice is INFORMATIONAL.
    Refuters split on whether an implementation never used alone is not affected, so a fresh refuter was asked to
    settle it and found the owner path live here, which makes it a dormant notice rather than a locked unused implementation.
    The proxy 0xab6af9a773f9cba6b15db625ac51daa2f1a894e7 has its own row. The code is unverified, so the card stays
    a candidate.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds on the bytecode: registerUser recovers with ecrecover and checks the signer mapping, the live owner can set the database and replace a signer, and the path is dormant."
  claims: "6aae9e8b9b007dcb44f7789fb6f5f7909b7fbc6d50f45dc5b2a636e448119287"
related: []
---

## What happens

registerUser recovers an ECDSA signer and requires it in the signer mapping. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. This implementation is dormant: its database is unset, so registerUser reverts; its live owner can set it and replace signers.

## Evidence

- [The bytecode](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) recovers a signer with ecrecover and requires it in the signer mapping.
- [setBifrostAddr](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) lets the live owner 0x570ae8…8aef, an account without code, replace a signer key.
- [setDB](https://etherscan.io/address/0x287ed35ece368ad559ed6e493167c0d69889361a#code) lets the live owner set the unset database; until then registerUser reverts.

## Reviewer notes

### Mechanism

The code is unverified; this is read from the runtime bytecode (disassembled) and eth_calls at the block. registerUser (selector 0x549349f5, arguments uint32, address[], bytes32[]) hashes three of the addresses with msg.sender, recovers a signer with the ecrecover precompile (a staticcall to address 1 forwarding all gas) and requires a nonzero entry for the recovered address in mapping slot 5; a zero entry reverts with 'ecrecover fail'. It then loops over the four addresses and calls the database contract in slot 4; with slot 4 unset the call reverts. setBifrostAddr (0xd715bb57, address and uint256) and setDB (0x65401882, address) require msg.sender to be the owner in slot 0 or an admin in mapping slot 2, and write mapping slot 5 and slot 4 respectively. At the block the owner is 0x570ae8d640c882f1320e5cade5bc8b6224188aef (no code, nonce 110), admins(owner) is 1, db() is zero, and with slot 4 set to 0x1543da6368937d7d377707d8a3663a024fd4ae66 and a slot 5 entry for signer 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 registerUser returns true. The proxy 0xab6af9a773f9cba6b15db625ac51daa2f1a894e7 runs this code and is in use; it has its own row.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: unused implementation and closed path: the implementation's database slot 4 is zero and db() reads zero, so registerUser reverts; its owner 0x570ae8d640c882f1320e5cade5bc8b6224188aef is a live EOA (no code, nonce 110) and an admin (admins(owner)=1), and setDB and setBifrostAddr succeed from it, so the owner can set the database and a signer entry and registerUser then returns true; dormant, not closed.
- Ruled out: an ERC-1271 path for signers with real code: neither isValidSignature selector is in the bytecode, and the only recovery is the ecrecover staticcall inside registerUser.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards all gas (GAS before STATICCALL), so there is no fixed-gas issue.
- Ruled out: the proxy 0xab6af9a773f9cba6b15db625ac51daa2f1a894e7 that runs this code is the address in use: its slot 3 holds this address, its code reads slot 3 and delegatecalls it, its database is 0x1543da6368937d7d377707d8a3663a024fd4ae66 and its owner is 0x9f29f2f4d2b243c11c094ae98f84775fb6659037, and registerUser returns true there with a signer entry; it has its own row.
- Ruled out: other copies: the row counts 2 addresses on this code; this card is about this address alone.
- Ruled out: the implementation holds 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
