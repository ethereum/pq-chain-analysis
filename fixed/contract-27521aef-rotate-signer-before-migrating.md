---
id: contract-27521aef-rotate-signer-before-migrating
format: 2
title: Wallet stops accepting an owner that moves its account to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code, and the owners can replace that owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  code: bytecode
  code_url: https://etherscan.io/address/0x27521aef4c748292199bab57ce0aecb60a6c448a#code
  proxy_of: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  copies: 2
  family: bbd834b8a601e842d46c325408bfc8d2
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an owner via add and remove, and an upgrade signer via an upgrade that rewrites its list, before
  it moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  says: the proxy runs the code at 0xdc08…f1b9
  for:
  - what
- id: ecdsa
  bytecode: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  has: 600060018d86868660405160008152602001604052604051612b7d94939291906157b4565b6020604051602081039080840390855afa
  says: the implementation's signature routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notowner
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0x283d8d240000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000082144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer is not owner
  says: two well-formed signatures from non-owners are recovered and refused because the recovered addresses are
    not owners
  for:
  - evidence-1
  - what
- id: addsig
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0x283d8d240000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not enough signatures provided
  says: 'the owner-add function (0x283d8d24) checks owner signatures and refuses one signature: it needs the threshold
    of two'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rmsig
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0x19db1e340000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not enough signatures provided
  says: 'the owner-remove function (0x19db1e34) checks owner signatures and refuses one signature: it needs the
    threshold of two'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: caller
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x19db1e340000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid caller address
  says: owner changes are sent by an owner or by the contract itself; another caller is refused
  for:
  - action
  - evidence-2
- id: dupowner
  bytecode: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  has: 4475706c6963617465206f776e6572
  says: the implementation holds the add path's error text 'Duplicate owner'
  for:
  - evidence-2
  - justification
- id: notanowner
  bytecode: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  has: 4e6f7420616e206f776e6572
  says: the implementation holds the remove path's error text 'Not an owner'
  for:
  - evidence-2
  - justification
- id: withdraw
  bytecode: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  has: 5769746864726177616c206661696c6564
  says: 'the implementation pays out funds: it holds the error text ''Withdrawal failed'''
  for:
  - what
- id: threshold
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: 5
  is: 2
  says: the signature threshold the implementation reads from slot 5 is 2
  for:
  - evidence-2
  - what
- id: owners
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: 6
  is: 2
  says: the owner count the add and remove functions keep in slot 6 is 2
  for:
  - evidence-2
  - what
- id: inited
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: 7
  is: 1
  says: the initializer has run at this address (its flag in slot 7 is set)
  for:
  - notes
- id: no1271
  selector: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0xdc0826005ce5a76479ee619190d96da707def1b9'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation never asks a signer through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: nonce1
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0xd087d288'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the nonce in slot 1, bumped by the signed payment functions, is zero
  for:
  - what
- id: nonce2
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0x002d9349'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the nonce in slot 2, bumped by the signed withdrawal functions, is zero
  for:
  - what
- id: nonce3
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0xbbc99001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the nonce in slot 3, bumped by owner and setting changes, is zero
  for:
  - what
- id: upnonce
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  data: '0xee482528'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the proxy's own signed-execution nonce is zero
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  is: 0
  says: the proxy holds no ETH
  for:
  - what
- id: proxyecdsa
  bytecode: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  has: 600060018d86868660405160008152602001604052604051610c569493929190611b04565b6020604051602081039080840390855afa
  says: the proxy's own signed execution also recovers signatures with the ecrecover precompile
  for:
  - evidence-3
- id: upgonly
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x3659cfe6000000000000000000000000dc0826005ce5a76479ee619190d96da707def1b9'
  reverts_with: Only callable from within contract
  says: upgradeTo accepts a call only from the proxy itself
  for:
  - action
  - evidence-3
- id: upgsig1
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xd4fa453400000000000000000000000027521aef4c748292199bab57ce0aecb60a6c448a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000dc0826005ce5a76479ee619190d96da707def1b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not enough signatures provided
  says: the proxy's signed execution of an upgrade refuses one signature
  for:
  - action
  - evidence-3
- id: upgsig2
  call: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xd4fa453400000000000000000000000027521aef4c748292199bab57ce0aecb60a6c448a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000243659cfe6000000000000000000000000dc0826005ce5a76479ee619190d96da707def1b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Signature validation failure
  says: two signatures from addresses not on the proxy's signer list do not pass the proxy's signed execution
  for:
  - evidence-3
- id: proxythreshold
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: '0x1f71be69acaa5df5987e50b91490798dd3eff1b2ddec8c46b73c371070a2c588'
  is: 2
  says: the proxy's own signature threshold, kept in a hashed slot, is 2
  for:
  - action
  - evidence-3
- id: deploy
  tx: '0xf5bd0ab36846be27c24af6dcb5d140f525be5c817ef4949e4adf543f29ae5d51'
  ok: true
  says: the deployment transaction succeeded; its constructor arguments name the two keys
  for:
  - evidence-3
- id: owner1
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: '0xe846ef434e62413da142b63c7a2906576518f2abba7ee6fc1d0ba034334c6ddc'
  is: 1
  says: 0x00554ccc… is set in the owner mapping (slot 0)
  for:
  - what
- id: owner2
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: '0xb54ac6a88b33ce7358a6dd5b777f90bcd7a739b9e59ea25432acb4c52a131da2'
  is: 1
  says: 0x618bccf8… is set in the owner mapping (slot 0)
  for:
  - what
- id: psigner1
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: '0x8f1a78e5dd8a70d4cc57e365ff42182f03f2d1434a4b06c8c00f81d237773da3'
  is: 1
  says: 0x00554ccc… is set in the proxy's upgrade signer mapping
  for:
  - action
  - evidence-3
- id: psigner2
  storage: '0x27521aef4c748292199bab57ce0aecb60a6c448a'
  slot: '0xb6c1c7a87d79bd721528c13310f321210105136879f59684e0189d81e6d77b48'
  is: 1
  says: 0x618bccf8… is set in the proxy's upgrade signer mapping
  for:
  - action
  - evidence-3
- id: key1-code
  code: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: empty
  says: the first key has no code at the block
  for:
  - notes
- id: key2-code
  code: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: empty
  says: the second key has no code at the block
  for:
  - notes
- id: key1-nonce
  nonce: '0x00554cccb9737e644e2f487548de72c6f8e25e09'
  is: 429
  says: the first key, the deployer, has sent 429 transactions
  for:
  - notes
- id: key2-nonce
  nonce: '0x618bccf83ae79039692af47733d3cd5f48f6850a'
  is: 0
  says: the second key has sent no transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: "reader-16"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle every claim: ECDSA-only owner checks (no 1271), threshold 2 of 2 owners, owner and proxy signer slots set; deploy tx input names the same two keys in both lists"
  claims: "b6a86b34c204d486dde3ba804b87789ec327025097d03ab54b20e5b7d1dccecf"
related: []
---

## What happens

This wallet proxy runs signed operations, owner changes included, only when its owners sign with ECDSA; it has two owners and owner changes need both. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working. Nothing has been signed here yet; it holds no ETH.

## Evidence

- The [code](https://etherscan.io/address/0x27521aef4c748292199bab57ce0aecb60a6c448a#code) recovers each signature with ECDSA and rejects a signer not on its owner list; it never asks a signer with code.
- [Owners](https://etherscan.io/address/0x27521aef4c748292199bab57ce0aecb60a6c448a#code) are added and removed by functions that need the current owners' signatures; two owners are set and owner changes need both.
- Upgrades of the [proxy](https://etherscan.io/address/0x27521aef4c748292199bab57ce0aecb60a6c448a#code) need both ECDSA signatures from a second list, set at [deployment](https://etherscan.io/tx/0xf5bd0ab36846be27c24af6dcb5d140f525be5c817ef4949e4adf543f29ae5d51) to the same two keys.

## Reviewer notes

### Mechanism

EIP-1967 proxy; its implementation 0xdc0826005ce5a76479ee619190d96da707def1b9 is unverified. Each signed function of the implementation (owner add 0x283d8d24, owner remove 0x19db1e34, withdrawals, settings) checks its nonce, hashes the request and calls a routine that splits the signatures into 65-byte pieces, requires at least the threshold in slot 5, recovers each with the ecrecover precompile (all gas forwarded), requires ascending addresses and requires each to be set in the owner mapping at slot 0 ('Signer is not owner'). Two functions use a variant that needs one owner signature. Add and remove accept a call from an owner or the contract itself, need the threshold of owner signatures, write the owner mapping, the owner count (slot 6) and the threshold, and bump the nonce in slot 3. At the block: initialized (slot 7 = 1), two owners, threshold 2, nonces in slots 1, 2 and 3 zero, no ETH. The proxy has its own execute(target, data, signatures) (0xd4fa4534): it only calls the proxy itself, checks two or more ECDSA signatures against a second signer mapping in a hashed slot of the proxy (threshold 2, nonce zero), and is the only way to reach upgradeTo and upgradeToAndCall, which accept calls only from the proxy itself. No function writes that second mapping; only an upgrade can replace it. The deployment transaction set both lists to the same two keys, the deployer 0x00554cccb9737e644e2f487548de72c6f8e25e09 and 0x618bccf83ae79039692af47733d3cd5f48f6850a.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: neither the proxy nor the implementation holds either isValidSignature selector; the signature loop only recovers with ECDSA.
- Ruled out: A fixed gas amount: both recoveries forward all remaining gas to the precompile, so nothing breaks with nobody migrating.
- Ruled out: Implementation-only code: this address is a proxy initialized with its own state (slot 7 is 1, two owners, threshold 2); its implementation is a separate address.
- Ruled out: The row's old root issue (a signer list only an upgrade can replace) fits the proxy's own upgrade signer list, not the owners, whom the add and remove functions replace. Both are the same pattern on this address; this card covers the owners and states the upgrade list in its evidence and questions.
- Ruled out: A direct path without signatures: every state-changing function of the implementation found here checks owner signatures.
- Ruled out: An unset or dead key: the deployment transaction sets the same two addresses as owners and as the proxy's upgrade signers, 0x00554cccb9737e644e2f487548de72c6f8e25e09 (the deployer, 429 transactions sent) and 0x618bccf83ae79039692af47733d3cd5f48f6850a (none sent); both are set in both lists and have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
