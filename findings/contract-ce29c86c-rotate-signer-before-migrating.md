---
id: contract-ce29c86c-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the stored signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  code: decompiled
  code_url: code/0x830db596fc74bb00c55ca65e6c9d0becdce0408805ebea173b55c29306650df9.sol
  copies: 3
  family: 3cb6d0db88b28894b761356541a91679
  upgradeable: 'no'
  admin: '0x000438801500c89e225e8d6cb69d9c14dd05e000'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  has: 6002549091506001600160a01b038083169116146104e8576040517f72e1e432
  says: the recovered address is compared with the signer in slot 2 and the call reverts on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  fn: signer()(address)
  is: '0xe33baf9ebb991486881290656dad17673e295333'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xe33baf9ebb991486881290656dad17673e295333'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  has: 600280547fffffffffffffffffffffffff00000000000000000000000000000000000000001660016001
  says: setSigner overwrites the signer address in slot 2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  has: 6104f6610d12565b6001600160a01b038116610536576040517fd92e233d
  says: setSigner first runs the owner check and rejects the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercheck
  bytecode: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  has: 5f546001600160a01b0316331461
  says: the owner check compares the caller with the owner in slot 0
  for:
  - evidence-2
  - what
- id: setsel
  selector: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  fn: setSigner(address)
  says: the code has the setSigner(address) function
  for:
  - evidence-2
  - what
- id: owner
  call: '0xce29c86c9e559eaa10fb824a75566445095d417c'
  fn: owner()(address)
  is: '0x000438801500c89e225e8d6cb69d9c14dd05e000'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x000438801500c89e225e8d6cb69d9c14dd05e000'
  is: 242
  says: the owner has sent 242 transactions, so it is a live key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce29c86c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: its signed function checks one stored ECDSA signer; the live owner can setSigner.
    PQ-17 INFORMATIONAL candidate; whose not established. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the signed function compares ecrecover with the slot-2 signer, no 1271; only the live owner can setSigner. Candidate on bytecode; PQ-17 INFORMATIONAL fits."
  claims: "772a6fb69404826eee39d8cad62361c5cbb2c24e7b7bb8f79c410b88f5197ac2"
related: []
---

## What happens

Its signed function recovers an ECDSA signature and reverts unless it matches the one signer key stored in the contract. If that signer's account takes real code, these calls revert; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [contract's code](https://etherscan.io/address/0xce29c86c9e559eaa10fb824a75566445095d417c#code) is unverified; it compares the recovered address with its stored signer and reverts on a mismatch.
- The stored [signer](https://etherscan.io/address/0xe33baf9ebb991486881290656dad17673e295333) has no code; the [owner](https://etherscan.io/address/0x000438801500c89e225e8d6cb69d9c14dd05e000) can replace it with setSigner.

## Reviewer notes

### Mechanism

Selector 0xd1d60176 enters a reentrancy guard (slot 1), checks a deadline, builds an EIP-712 digest and recovers it with OpenZeppelin-style tryRecover (staticcall to precompile 0x01 with all gas, at 0x19eb). At 0x10af the recovered address is compared with slot 2 (signer(), 0x238ac933) and the call reverts with 0x72e1e432 on a mismatch; no ERC-1271 branch exists. setSigner(address) (0x6c19e783) first calls the owner check at 0x0d12 (slot 0 == CALLER, else OwnableUnauthorizedAccount), rejects zero, writes slot 2 and emits SignerUpdated. The owner is an EOA with nonce 242 at the block. What the signed function does with funds was not established from the bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path: the final selector 0x1626ba7e does not occur in the runtime code, and the only comparison after recovery is with slot 2.
- Ruled out: A fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL at 0x19ea).
- Ruled out: The family replay 0x1fb0c591319c3c448f5d0ce60f983b6f742c6bb0ebddd45ca8e48648d0bb8085 runs on the copy 0xa327783c34d924b2baf3165c55ee4b666b044e97, not this address; it is not cited here. Under EIP-8151 alone it succeeds.
- Ruled out: The three latest calls to this address (blocks 25982052 to 25982061) are owner fee withdrawals (selector 0x9ba372c2) with no recovery; the signed function's recent use here is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
