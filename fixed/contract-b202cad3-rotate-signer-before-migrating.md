---
id: contract-b202cad3-rotate-signer-before-migrating
format: 2
title: Relay approval signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored relay signer moves its account to real code; the owner can replace that
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  code: bytecode
  code_url: https://etherscan.io/address/0xb202cad3965997f2f5e67b349b2c5df036b9792e#code
  copies: 1
  admin: '0x10db6bce3f2ae1589ec91a872213dae59697967a'
value:
  usd: 29
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the relay signer with setGsnTrustedSigner before moving that signer's account to real code.
evidence_level: bytecode
checks:
- id: accept-sel
  selector: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  fn: acceptRelayedCall(address,address,bytes,uint256,uint256,uint256,uint256,bytes,uint256)
  says: the code has the GSN v1 acceptRelayedCall function
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  has: 606d546020601f8a018190048102850181019093528884529093506001600160a01b0316916114b391899089908190840183828082843760009201919091525050855160208701206114a792509050612d6a565b9063ffffffff612d9b16565b6001600160a01b0316146114d5576114cb6000612e77565b92509250506114fd565b606d546001600160a01b03166114ef576114cb6001612e77565b
  says: acceptRelayedCall recovers the approval signature and rejects unless it equals the address in slot 0x6d,
    which must be non-zero
  for:
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  has: 60018682858560405160008152602001604052604051612e409493929190615064565b6020604051602081039080840390855afa
  says: the recovery calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: ethmsg
  bytecode: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash is wrapped as an Ethereum signed message
  for:
  - what
- id: no1271
  selector: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  slot: '0x6d'
  is: '0x0000000000000000000000006beaaac7c5c094fd2a6e9f498bd8431b22b548d5'
  says: the stored relay signer
  for:
  - what
- id: signer-code
  code: '0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5'
  is: empty
  says: the signer has no code
  for:
  - what
- id: setter-dispatch
  bytecode: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  has: 5b34801561023657600080fd5b50610184610245366004613824565b61120f56
  says: setGsnTrustedSigner's entry decodes an address and jumps to its body at 0x120f
  for:
  - action
  - evidence-2
  - justification
- id: setter
  bytecode: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  has: 6112176115fe565b6112335760405162461bcd60e51b815260040161017b906151cb565b606d80546001600160a01b0319166001600160a01b0383161790556040517feb58b3605dc4b57dbf9dbd3db2d10cea4dd28005a4d8310f298e16d63b204761
  says: setGsnTrustedSigner requires the owner, writes the new signer to slot 0x6d and emits GsnTrustedSignerSet
  for:
  - action
  - evidence-2
  - justification
- id: only-owner
  bytecode: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  has: 5b6033546000906001600160a01b0316611615612eb3565b6001600160a01b031614905090565b
  says: the owner check compares the sender with slot 0x33
  for:
  - action
  - evidence-2
  - justification
- id: owner-slot
  storage: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  slot: '0x33'
  is: '0x00000000000000000000000010db6bce3f2ae1589ec91a872213dae59697967a'
  says: slot 0x33 holds the owner
  for:
  - evidence-2
- id: owner
  call: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  fn: owner()(address)
  is: '0x10db6bce3f2ae1589ec91a872213dae59697967a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x10db6bce3f2ae1589ec91a872213dae59697967a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x10db6bce3f2ae1589ec91a872213dae59697967a'
  is: 406
  says: the owner has sent transactions
  for:
  - notes
- id: hub
  call: '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: the relay hub it trusts
  for:
  - what
- id: hub-balance
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb202cad3965997f2f5e67b349b2c5df036b9792e'
  is: 0
  says: the contract's balance at the relay hub is zero
  for:
  - what
- id: hub-charge
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1597
  has: <= balances[recipient], "Recipient balance too low");
  says: the hub pays relays from the recipient's balance
  for:
  - what
- id: hub-deposit
  source: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  file: RelayHub.sol
  line: 1461
  has: function depositFor(address target) public payable {
  says: anyone can add to a recipient's balance
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b202cad3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified GSN v1 relay recipient: relayed calls are accepted only when ECDSA (2.x-style, all
    gas, no ERC-1271) recovers the signer in slot 0x6d (no code); the owner (no code, 406 transactions) can replace
    it with setGsnTrustedSigner. LOW -> INFORMATIONAL PQ-17, a candidate on bytecode evidence; the relay path is
    idle (relay hub balance 0) and anyone can refill it. Holds 29.11 USDC. The refuter agrees; no correction to
    the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the recovered signer compared with slot 0x6d, the owner-only setGsnTrustedSigner and the owner a live plain account. PQ-17 INFORMATIONAL fits; candidate on bytecode evidence."
  claims: "e56b92ec0a54e247fbed28949122141241ade026272dd144c20449676cb0c9eb"
related: []
---

## What happens

This contract approves gas-relayed calls only when the signer it stores signs them with ECDSA. If that signer's account takes real code, every relayed call is refused; an EIP-7702 delegation keeps working. Its relay hub balance, which pays relays, is zero; anyone can refill it.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0xb202cad3965997f2f5e67b349b2c5df036b9792e#code) recovers the approval with ecrecover and accepts only the stored signer; it never asks an account with code.
- [setGsnTrustedSigner](https://etherscan.io/address/0xb202cad3965997f2f5e67b349b2c5df036b9792e#code) replaces the signer; only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

Unverified bytecode of a GSN v1 recipient (relay hub 0xd216153c06e857cd7f72665e0af1d7d82172f494, version 1.0.0). acceptRelayedCall (selector 0x83947ea0) hashes the relay request, wraps it as an Ethereum signed message, recovers the approvalData signature (0x2d9b: v must be 27 or 28, then STATICCALL to precompile 1 with all remaining gas, 0x2e51) and compares the result with slot 0x6d (0x14b3-0x14cb): a mismatch returns a rejection; a zero slot also rejects (0x14d6). Slot 0x6d holds 0x6beaaac7c5c094fd2a6e9f498bd8431b22b548d5, an account without code and with nonce 0. setGsnTrustedSigner (0x4434ac3d, body at 0x120f) checks onlyOwner (0x15fe: slot 0x33 equals the GSN-aware sender) and writes slot 0x6d, emitting GsnTrustedSignerSet. The owner in slot 0x33 is 0x10db6bce3f2ae1589ec91a872213dae59697967a, an account without code that has sent 406 transactions. The relay hub refuses a relayed call when the maximum charge exceeds the recipient's balance (RelayHub line 1597); this contract's balance there is zero, and anyone can add to it with depositFor (line 1461). Under EIP-8151 a signer whose account has real code recovers to nothing, so every relayed call is rejected; users can still call the contract's functions directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code; the recovery is an OpenZeppelin 2.x-style ECDSA routine (no revert strings), not SignatureChecker.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards all remaining gas; the GSN v1 hub's 50,000-gas budget for acceptRelayedCall leaves room for the higher recovery cost.
- Ruled out: the signer already on code or unset: slot 0x6d holds an account without code.
- Ruled out: a proxy: the dossier reads no proxy, and the owner can replace the signer without an upgrade.
- Ruled out: the code is unverified, so the card stays a candidate until a second check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
