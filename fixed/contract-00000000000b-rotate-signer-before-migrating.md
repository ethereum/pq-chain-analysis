---
id: contract-00000000000b-rotate-signer-before-migrating
format: 2
title: Token vault signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; two signatures can replace that signer before then.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000000b88710d85fcd8beaaff0acbd77f79#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with setAddressPermit, signed by the others, before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  has: 60019060a0016020604051602081039080840390855afa
  says: each signature goes to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: perm
  bytecode: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  has: 60009081526001602052604090205490915060ff1661075f
  says: the recovered address must be marked in the permitted map (slot 1), else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  bytecode: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  has: 60025481101561066b
  says: the number of signatures must be at least the stored quorum (slot 2)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: quorum-now
  storage: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  slot: '0x2'
  is: 2
  says: the quorum is two at the block
  for:
  - evidence-1
  - justification
  - what
- id: xfer
  bytecode: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  has: 6323b872dd60e01b8152306004
  says: the signed transfer calls transferFrom with the vault itself as sender
  for:
  - what
- id: permit-sel
  selector: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  fn: setAddressPermit(bytes[],uint256,address,bool)
  says: the code has setAddressPermit
  for:
  - action
- id: permit-write
  bytecode: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  has: 610619565b506001600160a01b0391909116600090815260016020526040902080
  says: after the signature check, setAddressPermit writes the permitted flag of the given address
  for:
  - action
  - justification
- id: no-1271
  selector: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: deploy
  tx: '0xb6825c036b8bba36f54dec30bb27cc5b51f55a5e258f04ae55aba5672d08ceb5'
  ok: true
  says: the deployment, whose constructor arguments are a quorum of 2 and three signer addresses
  for:
  - evidence-2
  - what
- id: s1
  storage: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  slot: '0x8eb5ec27e028334dbe987686eb46d04031d07f028cb01145a68010b9b5ff2d02'
  is: 1
  says: signer 0x0000000000d4075cbdbeed08a867ca1bc343c88c is permitted
  for:
  - evidence-2
  - what
- id: s2
  storage: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  slot: '0xc780a856026eb104399822bdab9bca31dbdf053b2910bb5394f6cf4994619fea'
  is: 1
  says: signer 0x00000000008c7861c5e3735fc58993365f81cbcb is permitted
  for:
  - evidence-2
  - what
- id: s3
  storage: '0x00000000000b88710d85fcd8beaaff0acbd77f79'
  slot: '0x9bb984cc4dc4d52613ddc1e1d451f51349f12dbeea7c5ddcfab78ec48fd5a31b'
  is: 1
  says: signer 0x00000000000388c2b568972ac8aa9fea5430952e is permitted
  for:
  - evidence-2
  - what
- id: c1
  code: '0x0000000000d4075cbdbeed08a867ca1bc343c88c'
  is: empty
  says: the first signer has no code
  for:
  - what
- id: c2
  code: '0x00000000008c7861c5e3735fc58993365f81cbcb'
  is: empty
  says: the second signer has no code
  for:
  - what
- id: c3
  code: '0x00000000000388c2b568972ac8aa9fea5430952e'
  is: empty
  says: the third signer has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cbd77f79-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its disassembly. The three token functions (selectors 0x38f542fe,
    0xbe57e465: transferFrom(this, to, id); 0x862eac1b: ERC-1155 safeTransferFrom from this) build a hash of the
    call, reject a hash already used, and run one verify routine. It requires the number of signatures to be at
    least the stored quorum (slot 2, now 2), recovers each with OpenZeppelin ECDSA through the precompile with all
    remaining gas, and requires the recovered address to be marked in the permitted map (slot 1). INFORMATIONAL
    PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: ECDSA recovery with all remaining gas, the permitted map, quorum 2, three permitted signers with no code (their slots match keccak(signer, 1)), no ERC-1271, and setAddressPermit behind the same signature check. PQ-17 as an INFORMATIONAL migration notice with a liveness impact follows the rules, and the open questions keep it a candidate."
  claims: "11ed557131ecec3bed28da58b33093410f76ec60170acd29898fc9416f6c3a96"
related: []
---

## What happens

This vault sends out tokens it holds when it gets at least two signatures, each recovered with ECDSA from a permitted address. Its three signers named at deployment are still permitted and have no code. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x00000000000b88710d85fcd8beaaff0acbd77f79#code): each signature is recovered with ECDSA, its signer must be permitted, and at least two are required.
- [Deployment](https://etherscan.io/tx/0xb6825c036b8bba36f54dec30bb27cc5b51f55a5e258f04ae55aba5672d08ceb5) set three signers, all still permitted.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. The three token functions (selectors 0x38f542fe, 0xbe57e465: transferFrom(this, to, id); 0x862eac1b: ERC-1155 safeTransferFrom from this) build a hash of the call, reject a hash already used, and run one verify routine. It requires the number of signatures to be at least the stored quorum (slot 2, now 2), recovers each with OpenZeppelin ECDSA through the precompile with all remaining gas, and requires the recovered address to be marked in the permitted map (slot 1). setAddressPermit(bytes[],uint256,address,bool) runs the same verify routine and then writes the permitted flag of any address; setMinimumQuorum(bytes[],uint256,uint256) writes the quorum the same way. The constructor took a quorum of 2 and three signer addresses, which are all marked permitted at the block and have no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the only STATICCALL in the code is the recovery, and the isValidSignature selector is absent.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (GAS STATICCALL).
- Ruled out: a direct path: no function compares the caller with a signer; every state-changing function runs the signature check.

### Questions

- Does the vault hold NFTs or ERC-1155 tokens? The value read counts ETH and priced ERC-20 tokens only, and finds none.
- Has any signed function run since deployment? The used-hash map cannot be listed and no event is emitted; the transaction history would tell.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the setter itself is the quorum-signed function, same gate as the token
  transfers. Holds.
