---
id: contract-896b7be9-rotate-signer-before-migrating
format: 2
title: Operator keys must be rotated before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until an operator takes real code; the owner Safe can then replace that operator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  code: bytecode
  code_url: https://etherscan.io/address/0x896b7be94eff7ec7e57e375a556fd53931269f18#code
  copies: 1
  admin: '0x9b47d63fd901fc03d0c1213431ac6ea0bd3f9137'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner Safe replace an operator's address with setOperator before that operator's account takes
  real code.
evidence_level: bytecode
checks:
- id: isvalid
  selector: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the ERC-1271 isValidSignature function
  for:
  - what
- id: recover
  bytecode: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  has: 60019060a0016020604051602081039080840390855afa
  says: the precompile at address 1 (ecrecover) is called with all remaining gas
  for:
  - evidence-1
  - what
- id: accept
  bytecode: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  has: 5b5f5473ffffffffffffffffffffffffffffffffffffffff828116911614806105f7575073ffffffffffffffffffffffffffffffffffffffff81165f9081526002602052604090205460ff165b156106295750
  says: the recovered address passes if it equals the owner in slot 0 or its flag in the mapping at slot 2 is set
  for:
  - evidence-1
  - justification
  - what
- id: setop
  bytecode: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  has: 5b5f5473ffffffffffffffffffffffffffffffffffffffff163314610804576040517f30cd747100000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b
  says: the setter that writes the slot 2 mapping (selector 0x558a7297) reverts unless the caller is the owner in
    slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop-sel
  selector: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  fn: setOperator(address,bool)
  says: the code has setOperator(address,bool)
  for:
  - action
  - what
- id: owner
  call: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  fn: owner()(address)
  is: '0x9B47D63fd901FC03d0C1213431Ac6Ea0Bd3F9137'
  says: the owner at the block is this Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x9b47d63fd901fc03d0c1213431ac6ea0bd3f9137'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-set
  call: '0x896b7be94eff7ec7e57e375a556fd53931269f18'
  fn: operators(address)(bool)
  args:
  - '0x607e1A0988602Dd1136E4DB3ced152d20D8E6fad'
  is: true
  says: 0x607e1a09...8e6fad is an operator at the block
  for:
  - what
- id: operator-plain
  code: '0x607e1a0988602dd1136e4db3ced152d20d8e6fad'
  is: empty
  says: that operator's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-896b7be9, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Operator keys must be rotated before their accounts take real code. The contract answers ERC-1271
    signature queries: it recovers the signer with ECDSA and accepts an address its owner marked as operator. An
    operator account that takes real code stops counting; an EIP-7702 delegation keeps working. Its owner, a 2-of-3
    Safe, can replace operators. Have the owner Safe replace an operator''s address with setOperator before that
    operator''s account takes INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
related: []
---

## What happens

The contract answers ERC-1271 signature queries: it recovers the signer with ECDSA and accepts an address its owner marked as operator. An operator account that takes real code stops counting; an EIP-7702 delegation keeps working. Its owner, a 2-of-3 Safe, can replace operators.

## Evidence

- The [unverified code](https://etherscan.io/address/0x896b7be94eff7ec7e57e375a556fd53931269f18#code) recovers a signer and accepts it only if it is the owner or marked as operator.
- [The owner](https://etherscan.io/address/0x9B47D63fd901FC03d0C1213431Ac6Ea0Bd3F9137) is a Safe with threshold 2; only it can call setOperator.

## Reviewer notes

### Mechanism

Bytecode read, no verified source. isValidSignature(bytes32,bytes) (selector 0x1626ba7e) requires a 65-byte signature, recovers the signer with the ecrecover precompile (all gas forwarded, so no fixed-gas fault) and returns the ERC-1271 magic value if the recovered address equals the owner (slot 0) or operators[recovered] (mapping at slot 2) is true; otherwise it returns 0xffffffff. setOperator(address,bool) (0x558a7297) is guarded by msg.sender == slot 0, the owner, and writes that mapping. The owner at the block is a Safe 1.4.1 proxy, 2 of 3. The caller of the contract's main function in its last call (0x7c4914aa, block 25917304) was operator 0x607e1a09...8e6fad, an account without code at the block. That call did not use the signature path (dossier: no recovery by this address).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Operator calls are by msg.sender, not by signature: an operator that takes real code could still call the contract directly; only the ERC-1271 answer changes.
- Ruled out: Fixed gas: the staticcall to the precompile uses the GAS opcode, so EIP-8151's higher price does not fail it.
- Ruled out: Owner path: recovered == owner can never match a Safe, which has real code; it is not a way to sign for the owner today.
- Ruled out: Use of the signature path: no recovery by this address in the dossier's traced call; no one is shown to rely on the answer. The contract holds under one US dollar (WETH).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
