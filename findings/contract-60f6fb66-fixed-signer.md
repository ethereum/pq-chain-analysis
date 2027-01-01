---
id: contract-60f6fb66-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  code: bytecode
  code_url: https://etherscan.io/address/0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: bytecode
checks:
- id: path-route-ism
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  data: "0xde523cf3"
  is: "0x00000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  data: "0x0e72cc0600000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  from: "0x48404063ce801f30357347dbbc6f8ec8eb7ebf72"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x3878db7177f351ef73454cabf6cc2d9f45365cfc"
  data: "0x0e72cc0600000000000000000000000060f6fb66e83cdb5044dd3dddd5495baaba61eb32"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: code-stub
  code: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  is: contract
  bytes: 278
  says: this address holds 278 bytes of code
  for:
  - evidence-1
- id: stub-impl
  bytecode: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  has: 7343d2b448339a46cd1264c19370962037901fc7045af4
  says: the code pushes the implementation address and delegatecalls it
  for:
  - evidence-1
  - upgradeable
- id: tail
  bytecode: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  has: 000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000ac9508a3fa7b8e5f90dd41133e7059f8a3805aec000000000000000000000000755a36685d226a296ce0ee111d63155195ce9d40000000000000000000000000258154df8479b9e380226a6126e4a337734120d900000000000000000000000000000000000000000000000000000000000000c0
  says: the code ends with the three validators, threshold 2 and the tail's length
  for:
  - evidence-1
  - what
- id: vt
  call: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - '0xac9508a3fa7b8e5f90dd41133e7059f8a3805aec'
    - '0x755a36685d226a296ce0ee111d63155195ce9d40'
    - '0x258154df8479b9e380226a6126e4a337734120d9'
  - 2
  says: the ISM answers with three validators and a threshold of 2
  for:
  - evidence-1
  - justification
  - what
- id: mod
  call: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  fn: moduleType()(uint8)
  is: 5
  says: the ISM reports module type 5, message-id multisig
  for:
  - what
- id: refuse
  call: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  fn: verify(bytes,bytes)(bool)
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000c300000000000000000000000000000000000000000000000000000000000000d400000000ac6a83e90c7eacb3f9dabda0781265a488765b4084a0ffc16d72096abb0d9a6556f96b9d34863a0511d3ad49f7f97c2a1e5bc6b1a455e66518c664ee553913091c'
  - '0x00000000010000000100000000000000000000000000000000000000000000000000000000000000a10000000200000000000000000000000000000000000000000000000000000000000000b2'
  reverts_with: '!threshold'
  says: a well-formed signature from a key outside the set is refused, so verify recovers and matches signatures
  for:
  - justification
  - what
- id: ecdsa-str
  bytecode: '0x43d2b448339a46cd1264c19370962037901fc704'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation carries the ECDSA library's invalid-signature revert text
  for:
  - what
- id: gasfwd
  bytecode: '0x43d2b448339a46cd1264c19370962037901fc704'
  has: 6020604051602081039080840390855afa
  says: the implementation's STATICCALL takes all remaining gas
  for:
  - what
- id: pure-args
  selector: '0x43d2b448339a46cd1264c19370962037901fc704'
  fn: validatorsAndThreshold(bytes)
  says: the implementation answers validatorsAndThreshold
  for:
  - what
- id: noowner
  selector: '0x43d2b448339a46cd1264c19370962037901fc704'
  fn: owner()
  absent: true
  says: the implementation holds no owner function
  for:
  - evidence-1
  - upgradeable
- id: noset
  selector: '0x43d2b448339a46cd1264c19370962037901fc704'
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation holds no function that sets validators
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noupgrade
  selector: '0x43d2b448339a46cd1264c19370962037901fc704'
  fn: upgradeTo(address)
  absent: true
  says: the implementation holds no upgrade function
  for:
  - evidence-1
  - upgradeable
- id: no1271
  selector: '0x43d2b448339a46cd1264c19370962037901fc704'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: owner-call
  call: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  fn: owner()(address)
  reverts: true
  says: this address answers no owner call
  for:
  - notes
- id: v1
  code: '0xac9508a3fa7b8e5f90dd41133e7059f8a3805aec'
  is: empty
  says: the first validator has no code
  for:
  - what
- id: v2
  code: '0x755a36685d226a296ce0ee111d63155195ce9d40'
  is: empty
  says: the second validator has no code
  for:
  - what
- id: v3
  code: '0x258154df8479b9e380226a6126e4a337734120d9'
  is: empty
  says: the third validator has no code
  for:
  - what
- id: w-ism
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  fn: interchainSecurityModule()(address)
  is: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  says: the route names this address as its ISM
  for:
  - evidence-2
  - what
- id: w-mbx
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  fn: mailbox()(address)
  is: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  says: the route's Mailbox
  for:
  - evidence-2
  - what
- id: m-rism
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  fn: recipientIsm(address)(address)
  args:
  - '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  is: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  says: the Mailbox checks the route's messages with this ISM
  for:
  - evidence-2
  - what
- id: m-default
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  fn: defaultIsm()(address)
  is: '0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32'
  says: this ISM is also the Mailbox's default ISM
  for:
  - action
- id: w-owner
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  fn: owner()(address)
  is: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  says: the route's owner is the Safe
  for:
  - action
  - notes
  - justification
  - what
- id: m-owner
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  fn: owner()(address)
  is: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  says: the Mailbox's owner is the same Safe
  for:
  - action
  - notes
- id: safe-thr
  call: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs 2 owner signatures
  for:
  - notes
  - justification
- id: safe-owners
  call: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  fn: getOwners()(address[])
  is:
  - '0x14b2ef19d9a6d77224b619489c4171e503fc4252'
  - '0x54b5568ba56ee89d589e7fe2473058fcfb8027b3'
  - '0xcca9a385d8ffb151a1faad525995713c2611d376'
  says: the Safe has 3 owners
  for:
  - notes
- id: w-set
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  data: '0x0e72cc0600000000000000000000000043d2b448339a46cd1264c19370962037901fc704'
  from: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  is: 0x
  says: setInterchainSecurityModule succeeds when the Safe calls it
  for:
  - action
  - notes
  - justification
  - what
- id: w-set-no
  call: '0x3878db7177f351ef73454cabf6cc2d9f45365cfc'
  data: '0x0e72cc0600000000000000000000000043d2b448339a46cd1264c19370962037901fc704'
  from: '0x1f26a3d1b3c1b21fb9a241e52a394fd3dccbdb53'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller is refused
  for:
  - action
  - justification
- id: m-set
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  data: '0xf794687a00000000000000000000000043d2b448339a46cd1264c19370962037901fc704'
  from: '0x48404063ce801f30357347dbbc6f8ec8eb7ebf72'
  is: 0x
  says: setDefaultIsm on the Mailbox succeeds when the Safe calls it
  for:
  - action
  - notes
- id: m-set-no
  call: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  data: '0xf794687a00000000000000000000000043d2b448339a46cd1264c19370962037901fc704'
  from: '0x1f26a3d1b3c1b21fb9a241e52a394fd3dccbdb53'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller is refused
  for:
  - action
- id: proc-tx
  tx: '0xa059a29f32fcdd4ee5995a64a0feac1af3f6f394903cd8e6bc6b3f1c29acd3e9'
  to: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  ok: true
  says: a process call to the Mailbox succeeded
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: proc-log
  logs: '0x0a7520ae3e228a43ae389da617a78c1af3e5c343'
  topic: '0x0d381c2a574ae8f04e213db7cfb4df8df712cdbd427d9868ffef380660ca6574'
  from: 25968415
  to: 25968415
  has: 3878db7177f351ef73454cabf6cc2d9f45365cfc
  says: at block 25,968,415 the Mailbox processed a message for the route
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: mint-log
  logs: '0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 25968415
  to: 25968415
  has: 14b2ef19d9a6d77224b619489c4171e503fc4252
  says: in that block wSPCTR was minted to the message's recipient
  for:
  - evidence-2
  - what
- id: tok-name
  call: '0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4'
  fn: symbol()(string)
  is: wSPCTR
  says: the minted token is wSPCTR
  for:
  - evidence-2
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the pinned EIP text: ecrecover returns nothing when the recovered account has real code'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-60f6fb66, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (only clone of Hyperlane ISM 0x43d2b448): 2 of 3 fixed ECDSA validators; Safe 0x48404063ce801f30357347dbbc6f8ec8eb7ebf72
    can set a new ISM on the wSPCTR route and the Mailbox. PQ-17 INFORMATIONAL candidate. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6deeac73f7ba39bab8a4c9c9aa90dc223a03ff2c9286cb10837f4cefbf26c12e"
- who: "skylenet:T-01a2bde8-f984-75f4-bfa1-181262737cc4, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vt returns 3 validators threshold 2; bytecode has no owner/setter/upgrade/ERC-1271, route and Mailbox owned by Safe can switch."
  claims: "339fe28721c8d0a080207144c355619cf0fa84ff0d85da485b142543c171f646"
---

## What happens

This Hyperlane module passes messages from chain 1397769044 only when two of its three fixed validators sign. One token route relies on it alone. If two take real code, tokens sent through it are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [Its code](https://etherscan.io/address/0x60f6fb66e83cdb5044dd3dddd5495baaba61eb32#code) holds 3 validators and threshold 2 and delegates to code with no owner, setter or upgrade.
- [A delivery](https://etherscan.io/tx/0xa059a29f32fcdd4ee5995a64a0feac1af3f6f394903cd8e6bc6b3f1c29acd3e9) to route 0x3878db7177f351ef73454cabf6cc2d9f45365cfc, which uses this ISM, minted wSPCTR.
- [A token route that relies on it](https://etherscan.io/address/0x3878db7177f351ef73454cabf6cc2d9f45365cfc#code) accepts no message from chain 1397769044 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

This address is a 278-byte Hyperlane MetaProxy: it pushes 0x43d2b448339a46cd1264c19370962037901fc704 and delegatecalls it with the calldata plus its own code tail, abi.encode(address[3] validators, uint8 2). The implementation (unverified, a message-id multisig) decodes the set from that tail; it holds no owner, setter, upgrade or ERC-1271 selector. verify recovers each signature (one STATICCALL that forwards all gas, and the OpenZeppelin ECDSA revert string) and walks the validator list, reverting with !threshold when a recovered address does not match. Mailbox 0x0a7520ae3e228a43ae389da617a78c1af3e5c343 (origin domain of the route: 1397769044) uses recipientIsm(route) = this ISM, and it is also its default ISM. Warp route 0x3878db7177f351ef73454cabf6cc2d9f45365cfc stores this ISM; a delivery at block 25,968,415 minted wSPCTR (token 0x3afa0c546c094f03cfe577ee2c21b3e728f08ec4) to its recipient. Safe 1.4.1 0x48404063ce801f30357347dbbc6f8ec8eb7ebf72 (threshold 2 of 3 owners) owns both; it alone can set another ISM on either. The three validators have no code at the block. Amended text: recipients send the key's signature and lose their message when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 1 reaches this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not: 0x3878db71. The owner of it can name another module in one call. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds nothing itself.

### Checks

- Ruled out: unused code: this clone is the route's ISM and the Mailbox's default ISM at the block, and a delivery through it is on chain.
- Ruled out: a key already unset or a contract: threshold 2 of 3 and each validator has no code at the block.
- Ruled out: a signature another party already acted on: signatures are checked in the same call that delivers the message.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
