---
id: contract-248038fd-rotate-signer-before-migrating
format: 2
title: Vault's round validator must rotate before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: no validator is set; one whose account takes real code stops counting until the owner replaces
  it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  code: bytecode
  code_url: https://etherscan.io/address/0x248038fdb6f00f4b636812ca6a7f06b81a195ab8#code
  copies: 7
  family: 1ef1d982abf86968b06752195fa15f81
  upgradeable: 'no'
  admin: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a validator key without real code, and replace it with setValidator before that account moves to real
  code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code calls the recovery precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: validator-check
  bytecode: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  has: 600f549091506001600160a01b03166124f76124bb836040517f19457468657265756d205369676e6564204d6573736167653a0a3332000000006020820152603c8101829052600090605c01604051602081830303815290604052805190602001209050919050565b86868080601f01602080910402602001604051908101604052809392919081815260200183838082843760009201919091525061339092505050565b6001600160a01b0316146125465760405162461bcd60e51b815260206004820152601660248201527515985b1a59185d1bdc8810da1958dac811985a5b1959
  says: the recovered signer of the signed-message hash is compared with slot 15 and a mismatch reverts with 'Validator
    Check Failed'
  for:
  - evidence-1
  - justification
  - what
- id: maker-path
  bytecode: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  has: 600f546001600160a01b031615610fc357600b54600c5414610fbe5760405162461bcd60e51b81526020600482015260146024820152730e6d2cedccac88af0e0d2e4f29ad2e6dac2e8c6d60631b60448201526064016108d6565b611012565b600d546001600160a01b0316331461101257
  says: the round start requires the signed expiry when a validator is set, else a call from the maker in slot 13
  for:
  - what
- id: setter
  bytecode: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  has: 5b600e546001600160a01b03163314610b655760405162461bcd60e51b81526004016108d690613c5c565b600f80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setValidator requires the owner in slot 14 as caller and writes the new validator to slot 15
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: unset
  call: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  fn: validator()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: never-signed
  storage: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  slot: '0xc'
  is: 0
  says: 'lastSignedExpiry is zero: the signed round start has never succeeded'
  for:
  - evidence-3
- id: maker
  storage: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  slot: '0xd'
  is: '0x8fe565bc6aa7408ff1db2a31e3005d93016d723a'
  says: a designated maker is set
  for:
  - what
- id: owner
  call: '0x248038fdb6f00f4b636812ca6a7f06b81a195ab8'
  fn: owner()(address)
  is: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  says: the owner is the contract 0xb5d3...afb7
  for:
  - action
  - evidence-2
- id: owner-forward
  bytecode: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  has: 5b6002546001600160a01b0316331461113e5760405162461bcd60e51b815260040161045c90611c59565b604051630264fa7b60e31b81526001600160a01b038281166004830152831690631327d3d89060240161048e56
  says: the owner contract lets the key in its slot 2 call setValidator on a vault
  for:
  - action
  - evidence-2
- id: team-key
  storage: '0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7'
  slot: '0x2'
  is: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  says: the owner contract's team key is 0x4a4c...9cc7
  for:
  - action
  - evidence-2
- id: team-key-live
  nonce: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: 9435
  says: the team key has sent 9,435 transactions
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-248038fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault, judged from bytecode (candidate): once a validator is set, a round starts only
    on its ECDSA signature, no ERC-1271. No validator is set at the block and the signed start never ran (dormant);
    the owner contract, driven by a live team key, can set one with setValidator. A migration notice for a future
    validator: INFORMATIONAL PQ-17 (was LOW). Holds nothing. The 6 other copies are not covered. No corrections
    by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Round start recovers an ECDSA signer and requires stored validator (validator-check, maker-path); unset but settable via owner contract by live team key (setter, owner-forward, team-key-live)"
  claims: "8e729906275e13bf545515297f08174a04c630f7804c876b4de5bd81bc2ceb52"
related: []
---

## What happens

This vault can require a validator's ECDSA signature to start each round. No validator is set at this block, so rounds start by the designated maker's direct call. A validator whose account takes real code blocks round starts until replaced; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0x248038fdb6f00f4b636812ca6a7f06b81a195ab8#code) recovers the round signature with ECDSA and reverts unless it is the stored validator.
- Only the owner, a [contract](https://etherscan.io/address/0xb5d33324ff6985f5cd76d5f16d3a1a707e9bafb7#code) whose team key has sent 9,435 transactions, can call setValidator.
- The [validator](https://etherscan.io/address/0x248038fdb6f00f4b636812ca6a7f06b81a195ab8#readContract) is the zero address, and the signed round start has never run.

## Reviewer notes

### Mechanism

Selector 0xe46831b4 (code at 0x237b) requires the validator (slot 15, validator()) to be set ('Validator Not Set') and the signed expiry to exceed lastSignedExpiry (slot 12). It hashes the arguments with the vault's address, wraps the hash as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (the call to precompile 0x01 at 0x376b forwards all gas) and reverts with 'Validator Check Failed' unless the result equals slot 15. It then stores the maker (slot 13) and the expiry (slot 12) and runs the round start (0x0d79), which 0x40777f07 also reaches directly. There, with a validator set, the new expiry must equal slot 12 ('signedExpiryMismatch'), so a round needs the signature; with none set, the caller must be the maker in slot 13 ('NotDesignatedMaker'). setValidator(address) (0x1327d3d8, code at 0x0b3b) lets the owner (slot 14) write slot 15, zero included. The owner is a contract whose function 0xbee83f39 requires its slot 2 (the team key) as caller and calls setValidator on a given vault.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: the selector 0x1626ba7e is not in the code.
- Ruled out: a gas amount fixed in the code: the recovery call forwards all remaining gas, and the dossier lists no recoveries or replays for this code.
- Ruled out: a direct path that does the same while a validator is set: the round start then requires the signed expiry, so only the signed call starts a round.
- Ruled out: the path closed for good: the validator is unset, but a live team key can set one through the owner contract.
- Ruled out: six other addresses run this code (the row's family); each is its own row with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
