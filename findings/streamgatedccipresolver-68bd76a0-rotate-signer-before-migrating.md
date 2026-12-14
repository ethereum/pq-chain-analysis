---
id: streamgatedccipresolver-68bd76a0-rotate-signer-before-migrating
format: 2
title: 'StreamGatedCCIPResolver: replace the gateway signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the gateway signer moves its account to real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  name: StreamGatedCCIPResolver
  code: verified
  code_url: https://etherscan.io/address/0x68bd76a0f7f06e0ba635769016a03884f194f96a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new gateway signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  file: src/StreamGatedCCIPResolver.sol
  line: 116
  has: address recovered = hash.toEthSignedMessageHash().recover(signature);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  file: src/StreamGatedCCIPResolver.sol
  line: 118
  has: if (recovered != signer) revert InvalidSignature();
  says: addrCallback reverts unless the recovered address is the stored signer
  for:
  - evidence-1
  - what
- id: zero-lib
  source: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is turned into the InvalidSignature error
  for:
  - justification
  - what
- id: zero-throw
  source: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover raises that error as ECDSAInvalidSignature
  for:
  - justification
  - what
- id: sim-zero
  call: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  data: '0xac168ac50000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  reverts_with: '0xf645eedf'
  says: an answer whose signature recovers zero is refused with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: sim-lookup
  call: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  fn: addr(bytes32)(address)
  args:
  - '0x231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  reverts_with: '0x556f183000000000000000000000000068bd76a0f7f06e0ba635769016a03884f194f96a'
  says: addr reverts with OffchainLookup, sending the client to the gateway
  for:
  - what
- id: url
  call: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  fn: urls(uint256)(string)
  args:
  - '0'
  is: https://stream-gated-ens.vercel.app/api/gateway/{sender}/{data}
  says: the stored gateway URL
  for:
  - what
- id: no-1271
  bytecode: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: set
  source: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  file: src/StreamGatedCCIPResolver.sol
  lines:
  - 223
  - 230
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  fn: owner()(address)
  is: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  says: the owner is 0x1804…1f38
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: empty
  says: the owner's account has no code
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  fn: signer()(address)
  is: '0x206bd7b33a6548feef1c13a0c3b8dc656507b560'
  says: the stored signer is 0x206b…b560
  for:
  - notes
- id: signer-code
  code: '0x206bd7b33a6548feef1c13a0c3b8dc656507b560'
  is: empty
  says: the signer's account has no code
  for:
  - notes
- id: node
  call: '0x68bd76a0f7f06e0ba635769016a03884f194f96a'
  fn: domainNode()(bytes32)
  is: '0x231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  says: the resolver was built for this ENS node
  for:
  - what
- id: node-name
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: names(bytes32)(bytes)
  args:
  - '0x231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  is: '0x06656c76696a730365746800'
  says: the NameWrapper names that node elvijs.eth
  for:
  - what
- id: nr-set
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0x231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  from: 23397855
  to: 23397855
  has: 68bd76a0f7f06e0ba635769016a03884f194f96a
  says: the registry set elvijs.eth's resolver to this contract at block 23,397,855
  for:
  - evidence-3
  - what
- id: ens-now
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  is: '0x231b0ee14048e9dccd1d247744d114a4eb5e8e63'
  says: at the block elvijs.eth uses another resolver
  for:
  - evidence-3
  - what
- id: nr-log
  logs: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  topic: '0x335721b01866dc23fbee8b6b2c7b1e14d6f05c28cd35a2c934239f94095602a0'
  topics:
  - '0x231a4b67dcb224b87c4ef467c0b5df91fd8fc8abfc7ada324734d84bd4259380'
  from: 23896112
  to: 23896112
  has: 231b0ee14048e9dccd1d247744d114a4eb5e8e63
  says: the registry set elvijs.eth's resolver to 0x231b…8e63 at block 23,896,112
  for:
  - evidence-3
  - what
- id: nr-tx
  tx: '0x2c77c2a09cb6dc203f4348a94e3eec03de4c39048948836115a66aad7724155a'
  to: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  ok: true
  says: the change went through the NameWrapper and succeeded
  for:
  - evidence-3
- id: nw-owner
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: ownerOf(uint256)(address)
  args:
  - '15877408155191065722123188687997902522975738037393454539044075094738924311424'
  is: '0xf9ce34dfcd3cc92804772f3022af27bcd5e43ff2'
  says: elvijs.eth is wrapped and owned by 0xf9ce…3ff2
  for:
  - notes
- id: nw-owner-code
  code: '0xf9ce34dfcd3cc92804772f3022af27bcd5e43ff2'
  is: empty
  says: the name's owner has no code
  for:
  - notes
- id: nw-data
  call: '0xd4416b13d2b3a9abae7acd5d6c2bbdbe25686401'
  fn: getData(uint256)(address,uint32,uint64)
  args:
  - '15877408155191065722123188687997902522975738037393454539044075094738924311424'
  is:
  - '0xf9ce34dfcd3cc92804772f3022af27bcd5e43ff2'
  - 196608
  - 1873917767
  says: 'elvijs.eth''s fuses are 196608 (parent cannot control, .eth name): CANNOT_SET_RESOLVER is not burned'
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
- who: r-68bd76a0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StreamGatedCCIPResolver 0x68bd76a0: a CCIP-Read ENS resolver. addrCallback, nameCallback and
    resolveCallback recover the gateway''s signature with OZ 5.1 ECDSA.recover. Each reverts unless the result equals
    the stored signer 0x206b…b560, which has no code. The code has no ERC-1271 path. A zero recovery reverts with
    ECDSAInvalidSignature (simulated at block 26438999). The owner 0x1804…1f38, an account with no code, can replace
    the signer with setSigner. elvijs.eth (domainNode) pointed its resolver here at block 23397855 and moved to
    0x231b…8e63 at block 23896112. The name''s NameWrapper owner 0xf9ce…3ff2 can set it back, because the CANNOT_SET_RESOLVER
    fuse is not burned. Holds no ETH. Rated INFORMATIONAL PQ-17 (migration notice, liveness), whose null. Status:
    confirmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified callbacks require the stored ECDSA signer; pinned reads confirm owner rotation and that elvijs.eth can restore this resolver. No duplicate exists."
  claims: "b281ec08abcc74a976ec737da83499e28f03e08ec816599eb330608f18d88fca"
related: []
---

## What happens

This ENS resolver returns a gateway's answer only if the stored signer signed it with ECDSA. If the signer's account takes real code, answers fail until the owner sets a new one; an EIP-7702 delegation still works. elvijs.eth, the name it was built for, now uses another resolver.

## Evidence

- [addrCallback](https://etherscan.io/address/0x68bd76a0f7f06e0ba635769016a03884f194f96a#code) recovers the gateway's signature with ECDSA and reverts unless it matches the stored signer.
- setSigner lets the [owner](https://etherscan.io/address/0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38), an account with no code, replace the signer.
- elvijs.eth's resolver was set to this contract at block 23,397,855 and [changed](https://etherscan.io/tx/0x2c77c2a09cb6dc203f4348a94e3eec03de4c39048948836115a66aad7724155a) to another at block 23,896,112.

## Reviewer notes

### Mechanism

addr and resolve (StreamGatedCCIPResolver.sol, lines 73-96) always revert with OffchainLookup, sending the client to the stored gateway URL (https://stream-gated-ens.vercel.app/api/gateway/{sender}/{data}). The client then calls addrCallback (lines 104-124), nameCallback (lines 147-167) or resolveCallback (lines 175-214): each hashes the node, the answer and a timestamp, recovers the signer with OpenZeppelin 5.1 ECDSA.recover over the Ethereum signed-message hash, reverts with InvalidSignature unless the result equals the stored signer, and rejects a timestamp older than 300 seconds. resolveCallback returns empty bytes without a signature for any selector but addr. Under EIP-8151 ecrecover returns zero for a signer whose account has real code; ECDSA.recover then reverts with ECDSAInvalidSignature (0xf645eedf), as a signature that recovers zero does at the block. An EIP-7702 delegation still recovers. setSigner (lines 223-230, onlyOwner) replaces the signer with any non-zero address. The immutable domainNode is elvijs.eth's node; the ENS registry pointed that node at this contract at block 23,397,855 and at 0x231b0ee1…8e63 at block 23,896,112, which it still names at the block. The name is wrapped; its NameWrapper owner, 0xf9ce…3ff2, an account with no code, has not burned the fuse that would stop it setting the resolver back.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code; the callbacks only compare the ECDSA recovery with the stored signer (lines 116-118, 159-161, 202-204).
- Ruled out: a failure with nobody migrating: ecrecover gets no fixed gas amount; the callbacks are view calls with no transaction to replay.
- Ruled out: unused implementation code: not a proxy; its constructor set the owner, the signer and the gateway URL.
- Ruled out: an unset or code-holding key: the signer 0x206b…b560 is set and has no code.
- Ruled out: a zero or dead owner: the owner 0x1804…1f38 is a non-zero account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
