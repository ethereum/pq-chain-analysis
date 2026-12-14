---
id: contract-03385d36-rotate-signer-before-migrating
format: 2
title: NFTMAKE sale signer must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed sales stop if the signer's account takes real code; the owner, a live account, can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  code: bytecode
  code_url: https://etherscan.io/address/0x03385d3614c2c07984e6a850dfaedd19e11693f2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signing account moves to real code.
evidence_level: executed
checks:
- id: sigcmp
  bytecode: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  has: 5b8142106111be576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016111b590611fd6565b60405180910390fd5b600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661120e61120889898989898961126d565b836112ac565b73ffffffffffffffffffffffffffffffffffffffff161461
  says: the buy checks the deadline against the block time, then compares the recovered address with storage slot
    4
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  has: 600186848484604051600081526020016040526040516112ea949392919061216c565b6020604051602081039080840390855afa15
  says: the recovery zeroes its output slot, then calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: no1271
  selector: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector in the code
  for:
  - what
- id: no1271-legacy
  selector: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the code
  for:
  - what
- id: signer
  storage: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  slot: '0x4'
  is: '0x000000000000000000000000f1ec035a9fb2beaa1be2ccfffe09cc18cf76c733'
  says: the stored signer is 0xf1ec035a9fb2beaa1be2ccfffe09cc18cf76c733
  for:
  - what
- id: signer-eoa
  code: '0xf1ec035a9fb2beaa1be2ccfffe09cc18cf76c733'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setsigner-store
  bytecode: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  has: 5b80600460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner writes its argument into storage slot 4, the signer
  for:
  - action
  - evidence-1
  - justification
- id: setsigner-owner
  call: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-1
  - justification
- id: setsigner-other
  call: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  reverts_with: must call by owner
  says: anyone else calling setSigner is refused
  for:
  - action
  - evidence-1
- id: owner
  storage: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  slot: '0x3'
  is: '0x000000000000000000000000f256281825d7a1c301d3961a1329456ba31edcc6'
  says: the owner in slot 3 is 0xf256281825d7a1c301d3961a1329456ba31edcc6
  for:
  - action
  - evidence-1
  - justification
- id: owner-live
  nonce: '0xf256281825d7a1c301d3961a1329456ba31edcc6'
  is: 67
  says: the owner account has sent 67 transactions
  for:
  - action
  - justification
- id: mint-call
  bytecode: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  has: 5b6000600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905060008173ffffffffffffffffffffffffffffffffffffffff1663755edd17336040518263ffffffff1660e01b81526004016106359190611aad565b6020604051808303816000875af1158015610654573d6000803e3d
  says: the buy calls mintTo(caller) on the contract in slot 5
  for:
  - what
- id: nft
  storage: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  slot: '0x5'
  is: '0x000000000000000000000000d443936a0c6cc480deaf00c547206b9d6a70a428'
  says: the NFT contract in slot 5 is 0xd443936a0c6cc480deaf00c547206b9d6a70a428
  for:
  - what
- id: nft-proxy
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  fn: proxy()(address)
  is: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  says: the NFT contract names this address as its minter
  for:
  - what
- id: nft-name
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  fn: name()(string)
  is: NFTMAKE
  says: the NFT contract's name is NFTMAKE
  for:
  - what
- id: mint-ok
  call: '0xd443936a0c6cc480deaf00c547206b9d6a70a428'
  fn: mintTo(address)(uint256)
  args:
  - '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  from: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  is: '6'
  says: the NFT contract accepts a mint from this sale at the block
  for:
  - what
- id: sim-ok
  call: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  data: '0x33d3732a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000003385d3614c2c07984e6a850dfaedd19e11693f200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000b6f726465722d78797a2d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004132854b03f0ded770d65e39b6ca720a105e2cee04acc22ebe2a5a34f4e84a9e057ba4cc589c89f04a5c62da1af8d8380378700324bdb321be55c5b0d674bd59201b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  override:
    '0x03385d3614c2c07984e6a850dfaedd19e11693f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: with slot 4 set to a test key, a buy signed by that key goes through
  for:
  - evidence-2
  - justification
  - what
- id: sim-real
  call: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  data: '0x33d3732a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000003385d3614c2c07984e6a850dfaedd19e11693f200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000b6f726465722d78797a2d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004132854b03f0ded770d65e39b6ca720a105e2cee04acc22ebe2a5a34f4e84a9e057ba4cc589c89f04a5c62da1af8d8380378700324bdb321be55c5b0d674bd59201b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  reverts_with: sign is error
  says: 'the same buy without the override is refused: only the stored signer''s signature counts'
  for:
  - evidence-2
  - justification
  - what
- id: sim-zero
  call: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  data: '0x33d3732a0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000222222222222222222222222222222222222222200000000000000000000000003385d3614c2c07984e6a850dfaedd19e11693f200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000b6f726465722d78797a2d31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004132854b03f0ded770d65e39b6ca720a105e2cee04acc22ebe2a5a34f4e84a9e057ba4cc589c89f04a5c62da1af8d8380378700324bdb321be55c5b0d674bd59201d00000000000000000000000000000000000000000000000000000000000000'
  from: '0x66fd47b1c3630a76fe1e122da35b7376d7d2efbe'
  override:
    '0x03385d3614c2c07984e6a850dfaedd19e11693f2':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: sign is error
  says: a signature that recovers nothing is refused even with the test key stored
  for:
  - evidence-2
  - what
- id: order-used
  bytecode: '0x03385d3614c2c07984e6a850dfaedd19e11693f2'
  has: 600160008760405161076b9190611932565b908152602001604051809103902060006101000a81548160ff0219169083151502179055
  says: the buy stores true for the order id in the mapping at slot 0
  for:
  - notes
- id: other-sale
  code: '0x943c6aa707bb05e7c11eca3797a0d71e57017170'
  is: contract
  bytes: 7804
  says: the earlier sale runs 7,804 bytes of code, not this 8,679-byte code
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
- who: r-03385d36, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFTMAKE sale 0x03385d36 (unverified, 8,679 bytes). The buy (0x33d3732a) checks a deadline, recovers
    a packed-order hash with ecrecover using all gas, and needs the result to equal slot 4, the signer 0xf1ec035a,
    which has no code. If the recovery returns zero, the buy reverts with ''sign is error''. There is no ERC-1271
    selector. setSigner writes slot 4. Only the owner in slot 3 can call it: 0xf256281825, an account with no code
    and nonce 67. The sale is live at block 26438999: the NFT 0xd443936a has proxy() set to this address and accepts
    a mint from it. A simulated buy passed with slot 4 overridden to a test key. The same buy without the override
    failed, and so did a signature that recovers nothing. Rated INFORMATIONAL, rotate-signer-before-migrating. The
    earlier sale 0x943c6aa7 runs other code. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Bytecode and pinned-block checks establish a live signer-gated mint, failed recovery rejection, and owner-controlled signer rotation; no duplicate is filed."
  claims: "e5fbd793a06e44f7203d5e88e620f40ca5785922b470c80d35f416dbb563d2be"
related: []
---

## What happens

This sale mints an NFTMAKE token for a buyer who brings an ECDSA signature from one stored signer, an account without code. The NFT accepts its mints at the block. If the signer's account takes real code, signed sales stop; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x03385d3614c2c07984e6a850dfaedd19e11693f2#code) compares the recovered address with the stored signer, which the owner can replace with setSigner.
- A simulated buy against the [contract's code](https://etherscan.io/address/0x03385d3614c2c07984e6a850dfaedd19e11693f2#code) passes with the stored signer's signature and fails with any other.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly and tested by simulation. Selector 0x33d3732a (the buy; three addresses, three numbers, an order id and a signature) first requires the signed deadline to be later than the block time ('sign is expire'), hashes the packed order id, second and third address and the three numbers, recovers it with the ecrecover precompile (all gas forwarded, output slot zeroed first) and requires the result to equal storage slot 4, the signer ('sign is error'). A recovery that returns nothing leaves zero, which does not match the nonzero signer, so the buy reverts. Later it calls mintTo(caller) on the NFT contract in slot 5 and sets the order id as used in a mapping at slot 0. setSigner (0x6c19e783) writes slot 4; it refuses callers other than the owner in slot 3 ('must call by owner'). With slot 4 overridden to a test key, a buy signed by that key passed; the same calldata without the override, and a signature that recovers nothing, reverted with 'sign is error'.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the bytecode has neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile forwards all remaining gas.
- Ruled out: a signature another party holds and relies on: a signature only lets a buyer pay for a mint before its deadline, and the buy marks the order id used.
- Ruled out: the earlier sale 0x943c6aa707bb05e7c11eca3797a0d71e57017170 for the same NFT runs other code (7,804 bytes) and has its own card; the NFT now names this address as its minter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
