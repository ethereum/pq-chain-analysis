---
id: contract-fa2d3013-rotate-signer-before-migrating
format: 2
title: ENS resolver signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code is refused, and the live owner can replace the signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  code: bytecode
  code_url: https://etherscan.io/address/0xfa2d301313d87c1896dce3c3bb867528e10f4162#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20eb49c2ce603f809e44180aaf9ff1829f39eca9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace a signer key with setSigners before that key's account takes real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas (GAS before STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  data: '0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'SignatureVerifier: Invalid signature'
  says: a response whose signature recovers no signer is refused with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: noerc1271
  selector: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: there is no ERC-1271 isValidSignature in the code
  for:
  - what
- id: supports
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x9061b923'
  is: 'true'
  says: it declares the ENS extended resolver interface (resolve(bytes,bytes))
  for:
  - what
- id: url
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  fn: url()(string)
  is: https://api.kykylabs.com/v1/ens/{sender}/{data}.json
  says: it points lookups at an off-chain gateway URL
  for:
  - what
- id: setter
  selector: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  fn: setSigners(address[],bool)
  says: the owner function setSigners(address[],bool) is in the code
  for:
  - action
  - justification
  - what
- id: ownercall
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  data: '0x135aa6fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x20eb49c2ce603f809e44180aaf9ff1829f39eca9'
  is: 0x
  says: the owner can call setSigners without a revert
  for:
  - action
  - justification
  - what
- id: stranger
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  data: '0x135aa6fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: not owner
  says: any other caller gets 'not owner' from setSigners
  for:
  - what
- id: zerosigner
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  data: '0x135aa6fd0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x20eb49c2ce603f809e44180aaf9ff1829f39eca9'
  reverts_with: zero signer
  says: setSigners takes a list of signer addresses and refuses the zero address
  for:
  - what
- id: owner
  call: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  fn: owner()(address)
  is: '0x20eb49c2ce603f809e44180aaf9ff1829f39eca9'
  says: the owner is 0x20eb49c2
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x20eb49c2ce603f809e44180aaf9ff1829f39eca9'
  min: 32
  says: the owner has sent 32 transactions
  for:
  - action
- id: ownercode
  code: '0x20eb49c2ce603f809e44180aaf9ff1829f39eca9'
  is: empty
  says: the owner is a plain account with no code
  for:
  - action
  - evidence-2
- id: lastcall
  tx: '0xdd4699f561df4d93336c3d9e3d5a29ff365187b22746d75fd0565e38ec3338dd'
  to: '0xfa2d301313d87c1896dce3c3bb867528e10f4162'
  ok: true
  says: the one call in the 90 days to the block succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ENS resolver signers must be replaced before moving to real code. This ENS offchain resolver returns
    data that a gateway signs, and accepts it only if the ECDSA signer is in a stored set. A signer whose account
    takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signers. Have
    the owner replace a signer key with setSigners before that key''s account takes real code. INFORMATIONAL PQ-17
    (candidate), kept from the old entry. Refuter unsure, objections kept as the reader''s notes, none a failing
    part: key-state: the stored signer set cannot be enumerated at the pinned block (mapping, no log scan allowed),
    so whether any current signer exists or is already a contract is unchecked.'
related: []
---

## What happens

This ENS offchain resolver returns data that a gateway signs, and accepts it only if the ECDSA signer is in a stored set. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the signers.

## Evidence

- [Runtime code](https://etherscan.io/address/0xfa2d301313d87c1896dce3c3bb867528e10f4162#code) recovers the signature with ecrecover and reverts with "Invalid signature" unless the signer is in the stored set.
- [Ownership transfer](https://etherscan.io/tx/0xdd4699f561df4d93336c3d9e3d5a29ff365187b22746d75fd0565e38ec3338dd): on 2026-08-25 a transferOwnership to the current owner, a plain account, succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. resolveWithProof (0xf4d4d2f8) decodes (result, expires, signature) from the response, hashes 0x1900, this address, expires and keccak of request and result (makeSignatureHash, 0x1dcfea09), recovers with one STATICCALL to precompile 1 that forwards all gas (offset 0x950), then requires the recovered address to be non-zero and flagged in mapping slot 1 (message 'SignatureVerifier: Invalid signature'). Slot 2 is the owner. setSigners(address[],bool) (0x135aa6fd) is owner-only and writes the flag for each non-zero address (loop at 0x699-0x75b). There is no ERC-1271 call, no CALL or DELEGATECALL in the code. A recovery that EIP-8151 empties gives address 0 and the lookup reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for signers with real code: the only external call is the ecrecover STATICCALL, and the selector 0x1626ba7e is absent.
- Ruled out: A fixed gas amount for the recovery: the call is given GAS (all remaining), so it is not a gas finding.
- Ruled out: Value at risk: the address holds no ETH or priced token at the block (scaffold), so nothing here can be taken; the harm is failed lookups.
- Ruled out: Proxy or admin upgrade: no proxy slots, no DELEGATECALL; the owner address equals the tool's admin.

### Questions

- Which addresses are in the signer set, and are any of them accounts that could take real code? Only the owner's setSigners events (topic 0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7) show it; the reader reads those logs.
- Which ENS names use this contract as their resolver, and who holds the gateway signing key? Lookups are eth_calls, so the chain shows no use; only the ENS registry's NewResolver logs and the team can say. The action is addressed to the owner for that reason.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
