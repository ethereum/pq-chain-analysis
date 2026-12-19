---
id: proxy-b57ec7f4-signed-shortcut-lost
format: 2
title: 'Unassigned wallet: an access key with real code would lose relayed signed calls'
status: confirmed
severity: INFORMATIONAL
justification: Only relayed signed calls stop, and only for an access key whose account takes real code; direct
  calls stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0xb57ec7f4c3372d590916d71669346a11c1a1d429#code
  copies: 58303
  family: b780810f91b811484b1617d17a23533a
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an access key call forward, or add a key with cosigner approval, before its account takes real code;
  the assigner picks the first key.
evidence_level: executed
checks:
- id: delegate
  bytecode: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  has: 73a229469fd1eb571d53dea6c7d34f25712f881902
  says: the address is a small proxy whose code names 0xa229469f as the constant code it delegate-calls
  for:
  - notes
- id: ecrec
  bytecode: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  has: 939260019260808083019392601f198301929081900390910190868661646e5a03f1
  says: the routine behind forwardOnBehalf calls the recovery precompile at address 1 with all gas but 25,710
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  bytecode: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  has: 30600160a060020a031663d7f31eb9
  says: after the signer checks pass, the signed routine calls the wallet's own forward function
  for:
  - what
- id: fwd-access
  bytecode: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  has: 600160a060020a03331660009081526020819052604081205460ff1680
  says: forward looks the caller up in the access mapping at slot 0
  for:
  - action
  - evidence-1
  - what
- id: sel-fob
  selector: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  fn: forwardOnBehalf(address,uint256,bytes,uint256,uint8,bytes32,bytes32)
  says: the code has the relayed forwardOnBehalf function
  for:
  - evidence-1
- id: sel-grant
  selector: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  fn: grantAccess(address)
  says: the code has a grantAccess function to add a key to the access list
  for:
  - action
- id: cosigner
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  fn: cosigner()(address)
  is: '0xe6a4f92579facb4026096f017243ee839ff72fd1'
  says: the wallet's cosigner, kept in slot 1, is the contract 0xe6a4f925
  for:
  - action
- id: cosigner-set
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  fn: isCosignerSet()(bool)
  is: true
  says: the wallet reports its cosigner as set
  for:
  - action
- id: grant-consume
  bytecode: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  has: 63809b296d60003660405180838380828437
  says: the cosigner check that grantAccess runs passes the hash of the whole call to the cosigner's consumeOperation(bytes32,uint256)
  for:
  - action
- id: grant-cosigned
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0x0ae5e7390000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xb57ec7f4c3372d590916d71669346a11c1a1d429':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x9a0d98c05d9cc27d3c062af9aa55e086c77e5c20ff21dc9498ac2b150a1d6666': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the listed test key's grantAccess for a second key returns false while the cosigner, as at the block, has
    not approved it
  for:
  - action
- id: grant-approved
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0x0ae5e7390000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xb57ec7f4c3372d590916d71669346a11c1a1d429':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x9a0d98c05d9cc27d3c062af9aa55e086c77e5c20ff21dc9498ac2b150a1d6666': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0xe6a4f92579facb4026096f017243ee839ff72fd1':
      code: '0x600160005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same call succeeds when the cosigner approves (its code replaced by one that answers true)
  for:
  - action
- id: grant-cleared
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0x0ae5e7390000000000000000000000002b5ad5c4795c026514f8317c7a215e218dccd6cf'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xb57ec7f4c3372d590916d71669346a11c1a1d429':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x9a0d98c05d9cc27d3c062af9aa55e086c77e5c20ff21dc9498ac2b150a1d6666': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same call succeeds with the cosigner slot cleared
  for:
  - action
- id: no1271
  selector: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no final ERC-1271 function
  for:
  - notes
- id: no1271-legacy
  selector: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 function
  for:
  - notes
- id: sim-relayed
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0x72262699000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cc720d64601e5b3ceb3b88140c276aa4368c47b2b6a56371f1bc39c4cb78d961b770f43b7097be7e97775c89462c526f7eeace2973e5f6648d92f76c19f25e7830000000000000000000000000000000000000000000000000000000000000004313ce56700000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000bee'
  override:
    '0xb57ec7f4c3372d590916d71669346a11c1a1d429':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x9a0d98c05d9cc27d3c062af9aa55e086c77e5c20ff21dc9498ac2b150a1d6666': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000012'
  says: with a test key listed and slot 3 at 1, as assignment leaves them, its relayed signed call goes through
  for:
  - evidence-1
  - what
- id: sim-zero
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0x72262699000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004313ce56700000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000bee'
  override:
    '0xb57ec7f4c3372d590916d71669346a11c1a1d429':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x9a0d98c05d9cc27d3c062af9aa55e086c77e5c20ff21dc9498ac2b150a1d6666': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same relayed call with a signature that recovers nothing is refused and forwards nothing
  for:
  - justification
  - what
- id: sim-direct-code
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0xd7f31eb9000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000004313ce56700000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xb57ec7f4c3372d590916d71669346a11c1a1d429':
      stateDiff:
        '0x4f3023ab66ce27b62950d9c11c45cdaffd2f3d837fccc21313b89f9d93d20dd1': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x9a0d98c05d9cc27d3c062af9aa55e086c77e5c20ff21dc9498ac2b150a1d6666': '0x0000000000000000000000000000000000000000000000000000000000000000'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000012'
  says: the same key calling forward directly goes through with real code placed at its account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sim-today
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  data: '0x72262699000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cc720d64601e5b3ceb3b88140c276aa4368c47b2b6a56371f1bc39c4cb78d961b770f43b7097be7e97775c89462c526f7eeace2973e5f6648d92f76c19f25e7830000000000000000000000000000000000000000000000000000000000000004313ce56700000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000bee'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'without that state the same signed call is refused: the test key is not on the list today'
  for:
  - evidence-1
  - what
- id: unassigned
  storage: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 3, which assignment raises and the signed calls use as their nonce, is zero
  for:
  - evidence-2
  - what
- id: init-guard
  bytecode: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  has: '6003541561136157'
  says: init proceeds only while slot 3 is zero
  for:
  - evidence-2
  - what
- id: init-swap
  bytecode: '0xa229469fd1eb571d53dea6c7d34f25712f881902'
  has: '6003805460010190556113743384'
  says: init raises slot 3 and passes its caller and the named key to the routine that swaps them on the list
  for:
  - what
- id: factory-granted
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  fn: granted(address)(bool)
  args:
  - '0x5e3b08cd8a3b909e4396eda0818d5b1e4f43d4da'
  is: true
  says: the factory that deployed the wallet is still on its access list
  for:
  - evidence-2
  - what
- id: assign-sim
  call: '0x5e3b08cd8a3b909e4396eda0818d5b1e4f43d4da'
  data: '0x57202bfd000000000000000000000000b57ec7f4c3372d590916d71669346a11c1a1d4290000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6c15291028d082e1b9358e19f15c83b9c54f2ba1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the assigner's call to the factory to hand this wallet to a key succeeds at the block
  for:
  - action
  - evidence-2
  - what
- id: assign-other
  call: '0x5e3b08cd8a3b909e4396eda0818d5b1e4f43d4da'
  data: '0x57202bfd000000000000000000000000b57ec7f4c3372d590916d71669346a11c1a1d4290000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same call from an account without the role does nothing
  for:
  - what
- id: role
  call: '0x48681684ffcc808c10e519364d31b73662b3e333'
  fn: hasRole(address,bytes32,address)(bool)
  args:
  - '0x5e3b08cd8a3b909e4396eda0818d5b1e4f43d4da'
  - '0x61737369676e0000000000000000000000000000000000000000000000000000'
  - '0x6c15291028d082e1b9358e19f15c83b9c54f2ba1'
  is: true
  says: 0x6c152910 holds the factory's assign role in its role registry
  for:
  - action
  - evidence-2
  - what
- id: assigner-code
  code: '0x6c15291028d082e1b9358e19f15c83b9c54f2ba1'
  is: empty
  says: the assigner's account has no code
  for:
  - evidence-2
  - what
- id: secure
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  fn: alwaysRequireCosignature()(bool)
  is: false
  says: 'secure mode is off: forward does not ask the cosigner'
  for:
  - what
- id: proxy
  call: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  fn: proxy()(address)
  is: '0xe889e54a05e410991e120173b635e73257bf5e9d'
  says: the forwarder this wallet sends calls through
  for:
  - evidence-3
  - what
- id: proxy-owner
  call: '0xe889e54a05e410991e120173b635e73257bf5e9d'
  fn: contractOwner()(address)
  is: '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  says: this wallet owns the forwarder
  for:
  - evidence-3
  - what
- id: eth-w
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb57ec7f4c3372d590916d71669346a11c1a1d429'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: eth-p
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe889e54a05e410991e120173b635e73257bf5e9d'
  is: '0'
  says: the forwarder holds no ETH
  for:
  - notes
- id: tx-deploy
  tx: '0xcd35770efb7236b42301418f54a7771aac62df69adddea2f1ef914bf1e9a20ff'
  to: '0x5e3b08cd8a3b909e4396eda0818d5b1e4f43d4da'
  ok: true
  says: the factory deployed this wallet and its forwarder at block 4,110,137
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b57ec7f4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy 0xb57ec7f4 delegate-calls unverified code 0xa229469f. forwardOnBehalf recovers a relayed call''s
    signer and requires it on the access list at slot 0. The direct forward checks the caller on the same list.
    Neither has an ERC-1271 path. The wallet is unassigned: slot 3 is 0 and the factory 0x5e3b08cd is still listed.
    Its assigner 0x6c152910 has no code and holds the assign role, and its simulated assign succeeds. The cosigner
    is set: cosigner() = 0xe6a4f925 and isCosignerSet() = true. grantAccess sends the call''s hash to the cosigner''s
    consumeOperation. Simulated with a listed test key, its grantAccess returns false. It returns true with slot
    1 cleared or with a cosigner that approves. The action now says: an access key calls forward, or adds a key
    with cosigner approval, before its account takes real code; the assigner picks the first key. Dormant, holds
    no ETH. INFORMATIONAL, PQ-19 signed-shortcut-lost, at block 26438999. A refuter objected; the author corrected
    the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: brief.md confirms assignment remains available, recovery gates relayed calls, and direct calls survive signer code; the dormant path fits PQ-19 and no duplicate is listed."
  claims: "5343f39afdff9ef4030106acf6335acdbad238b6634796f33a99d1cad73e8aa6"
related: []
---

## What happens

This wallet has not been handed to a user; its factory's assigner can do so today. A key on its access list can then send calls through the wallet, directly or signed and relayed. If that key's account takes real code, its signed calls fail; direct calls and an EIP-7702 delegation still work.

## Evidence

- [The code](https://etherscan.io/address/0xa229469fd1eb571d53dea6c7d34f25712f881902#code) recovers a relayed call's signer and requires it on the access list; a direct forward checks the caller on the same list.
- Its [factory](https://etherscan.io/address/0x5e3b08cd8a3b909e4396eda0818d5b1e4f43d4da) is still on the access list and the assignment step has not run; the factory's assigner can still run it.
- [The factory created](https://etherscan.io/tx/0xcd35770efb7236b42301418f54a7771aac62df69adddea2f1ef914bf1e9a20ff) this wallet and its forwarder at block 4,110,137.

## Reviewer notes

### Mechanism

The address is a 131-byte proxy that delegate-calls the constant code 0xa229469f, which has no verified source. forwardOnBehalf recovers the signer of a call (to, value, data, nonce) with a call to precompile 1 that forwards all gas but 25,710, refuses a signature that recovers nothing, compares the nonce with slot 3, requires the signer in the access mapping at slot 0 and then calls the wallet's own forward. forward admits a caller in the same mapping or the wallet itself and, with secure mode off as at the block, has the forwarder 0xe889e54a, which this wallet owns, send the call. init(address,bool) proceeds only while slot 3 is zero; it raises slot 3 and swaps its caller for the named key on the list. The factory 0x5e3b08cd deployed the wallet and is still on its list, and slot 3 is zero, so init has not run. The factory's 0x57202bfd(address,address,bool) runs init for a holder of its assign role; 0x6c152910, without code, holds it and its simulated call succeeds. grantAccess admits a listed key or the wallet itself, then asks the cosigner 0xe6a4f925 (slot 1, set) to consume the call's hash and grants nothing unless it approves. Simulated with a test key listed and slot 3 at 1: its signed relayed call goes through, one recovering nothing is refused, its direct forward works with real code at its account; its grantAccess returns false, true with slot 1 cleared or an approving cosigner.

### Checks

- Header facts: this address alone, at block 26,438,999; 58,303 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas but 25,710, so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 path for a key with real code: the code holds neither the final nor the legacy ERC-1271 selector.
- Ruled out: a closed path: the assignment step can still run; its assigner holds the role and has no code.
- Ruled out: the row's earlier reading (a stored signer replaced by setCosignerAddress): the recovered address is compared with the access list, and a key on it keeps the direct forward.
- Ruled out: funds at stake now: the wallet and its forwarder hold no ETH.
- Ruled out: other addresses that run this code have their own access lists and forwarders; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
