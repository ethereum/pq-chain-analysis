---
id: contract-e2fa1bde-rotate-signer-before-migrating
format: 2
title: Token claim signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then set a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  code: bytecode
  code_url: https://etherscan.io/address/0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setMaster with a new signer key before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claim
  bytecode: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  has: 6000546105aa906001600160a01b03166105a461059f87873388610481565b6113e3565b8361151256
  says: the ERC-20 claim function loads the stored key in slot 0 and passes it with the signed hash to the signature
    check
  for:
  - evidence-1
  - what
- id: verify
  bytecode: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  has: 5b6000836001600160a01b03166115288484611604565b6001600160a01b031614
  says: the signature check requires the recovered address to equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  has: 5b6000600186868686604051600081526020016040526040516116dd949392919061211a565b6020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: fee
  bytecode: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  has: 5b60035434101561058057600080fd
  says: a claim must pay at least the fee stored in slot 3
  for:
  - evidence-2
  - what
  - whose
- id: setmaster
  bytecode: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  has: 5b6001546001600160a01b031633146104ea57600080fd5b600080546001600160a01b0319166001600160a01b039290921691909117905556
  says: setMaster lets the owner in slot 1 write a new key into slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rescue
  bytecode: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  has: 6001546001600160a01b031633146111965760
  says: rescueFunds is callable only by the owner in slot 1, which receives the ETH balance
  for:
  - whose
- id: signer
  storage: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  slot: '0x0'
  is: '0x00000000000000000000000000a398272d212afa9cdc71d2695a70febf8d0e4d'
  says: the stored signer key is 0x00a398272d212afa9cdc71d2695a70febf8d0e4d
  for:
  - action
  - evidence-1
- id: owner
  storage: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  slot: '0x1'
  is: '0x00000000000000000000000000a398272d212afa9cdc71d2695a70febf8d0e4d'
  says: the owner is the same address as the signer
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x00a398272d212afa9cdc71d2695a70febf8d0e4d'
  is: empty
  says: the owner and signer account has no code today
  for:
  - justification
- id: ownernonce
  nonce: '0x00a398272d212afa9cdc71d2695a70febf8d0e4d'
  min: 13
  says: the owner and signer account has sent transactions, so its key is live
  for:
  - notes
- id: paused
  call: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: no1271
  selector: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: claimtx
  tx: '0xab1186dff9fda7ae04f0b27450b835d9eb961a8ddc5e196e622ac4b4cd166444'
  to: '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  ok: true
  says: a signed ERC-20 claim with the fee attached succeeded
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7'
  is: 1624000000000000
  says: the contract holds 0.001624 ETH, which only the owner's rescueFunds or destruct moves out
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2fa1bde, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: four paid claim functions check ECDSA against the signer in slot 0;
    the owner (slot 1, same EOA) replaces it with setMaster, which checks the caller. Candidate on bytecode. PQ-17,
    INFORMATIONAL (re-rated from LOW). Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result with slot 0 and has no 0x1626ba7e; setMaster writes slot 0 for the slot-1 owner; not paused; tx 0xab11 paid the 14,000 gwei fee and got a gTTT Transfer"
  claims: "5b03aa2f242981a6a30e0aba0a381aaaedfc0c95d812cc29c353760110a0c962"
related: []
---

## What happens

This contract sends tokens to a caller who pays a small fee and shows an ECDSA signature from one stored signer key; it is not paused. If that key's account takes real code, every claim fails; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [The code](https://etherscan.io/address/0xe2fa1bde1eb2b1d5d13db2c3a39aabc15e7928f7#code) compares the address each claim signature recovers with one stored key, which the owner sets with setMaster.
- [A claim](https://etherscan.io/tx/0xab1186dff9fda7ae04f0b27450b835d9eb961a8ddc5e196e622ac4b4cd166444) paid the fee and released tokens on such a signature.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. Four payable functions (selectors 0x31508515, 0x54df7f8b, 0x5f1f9d94, 0xca3c43c3) require the contract not paused (slot 5) and msg.value at least the fee in slot 3, build a hash of the arguments, the caller, slot 2 and the caller's nonce (mapping at slot 4) with the Ethereum signed message prefix, and pass slot 0 with it to a helper (0x1512) that recovers the 65-byte signature through the ecrecover precompile with all remaining gas (0x16b8-0x16ee, reverting on a zero result) and requires it to equal slot 0. The ERC-20 path then transfers from the balance, or mints when the balance is short. setMaster (0x26fae0d3, body at 0x04d3) writes slot 0 when the caller is slot 1. Slot 0 and slot 1 both hold 0x00a398272d212afa9cdc71d2695a70febf8d0e4d, an account with no code and nonce 13. No runtime path writes slot 1, so the owner is fixed; the owner checks compare CALLER, so the owner can still call setMaster after its own account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code, and the helper only compares the recovered address.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas, so nothing here breaks under the change with nobody migrating.
- Ruled out: A closed path: paused() is false at the block and the fee is 14,000 gwei; the owner can pause and unpause.
- Ruled out: A user exit without the signer: none found; the owner's rescueFunds sends the ETH balance to the owner with a 2,300-gas transfer, and destruct self-destructs to the owner, so the ETH fees are not locked if the owner's account takes real code.
- Ruled out: The contract also holds 688,563 of the unpriced token gTTT (0x7f38f20f2c1eca6caab7ece9be35d93692857454); it is not counted in the value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
