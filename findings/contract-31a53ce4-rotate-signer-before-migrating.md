---
id: contract-31a53ce4-rotate-signer-before-migrating
format: 2
title: Wegens NFT claims stop if the migration signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only a move of the migration signer to real code stops the signature check, and the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  code: bytecode
  code_url: https://etherscan.io/address/0x31a53ce49c99b0c05085dd76d17669871dacd6c0#code
  proxy_of: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  copies: 2
  family: 06d3918388a179d5f0ad732210be0f40
  upgradeable: 'yes'
  admin: '0x9a1624365327bc41be80ffac25ee272637ca7362'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1840
impact: liveness
action: Set a new migration signer with setMigrationSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: name()(string)
  is: Wegens
  says: the collection is named Wegens
  for:
  - what
- id: signer
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: migrationSigner()(address)
  is: '0x43c2e385792d8c1c30e201132a9a910abae59521'
  says: the stored migration signer
  for:
  - evidence-1
  - what
- id: slot0
  storage: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  slot: '0x0'
  is: '0x43c2e385792d8c1c30e201132a9a910abae59521'
  says: slot 0, which the claim compares the recovered address with, holds the migration signer
  for:
  - evidence-1
  - what
- id: sigcmp
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 5b5f549091506001600160a01b0380831691161461141057604051632057875960e21b815260040160405180910390fd
  says: the claim compares the recovered address with slot 0 and reverts (0x815e1d64) when they differ
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered with the ecrecover precompile, all gas forwarded
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - evidence-1
  - what
- id: caller
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 5b336112a36040850160208601612fb9565b6001600160a01b0316146112ca57604051634e46966960e11b815260040160405180910390fd
  says: the claim's recipient must be the caller
  for:
  - what
  - whose
- id: price
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 5b8260600135341461134f57
  says: the ETH sent must equal the claim's price
  for:
  - what
  - whose
- id: treasury
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 5b6001546001600160a01b031661136b60a0850160808601612fb9565b6001600160a01b031614611392
  says: the claim's treasury must be the stored treasury, which receives the price
  for:
  - what
  - whose
- id: setter
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 5b61160a611864565b6001600160a01b0381166116315760405163d92e233d60e01b815260040160405180910390fd5b5f80546001600160a01b038381166001600160a01b0319831681178455604051919092169283917f112ecfc18b103699862da0e376ca327b204c68ba025e10a7f9c60af8fd1537269190a3505056
  says: setMigrationSigner checks the owner, refuses zero, writes slot 0 and emits MigrationSignerUpdated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x3bdfe8e35e6c879ada528c707e02d28d2728a67a'
  has: 5b3361186d611123565b6001600160a01b031614
  says: the setter's guard compares the caller with the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: owner()(address)
  is: '0x9a1624365327bc41be80ffac25ee272637ca7362'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x9a1624365327bc41be80ffac25ee272637ca7362'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - evidence-2
  - what
- id: paused
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - evidence-2
- id: supply
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: totalSupply()(uint256)
  is: 2761
  says: 2,761 tokens are minted
  for:
  - evidence-2
- id: max
  call: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  fn: maxSupply()(uint256)
  is: 7500
  says: the cap is 7,500, not reached
  for:
  - evidence-2
- id: signercode
  code: '0x43c2e385792d8c1c30e201132a9a910abae59521'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: signernonce
  nonce: '0x43c2e385792d8c1c30e201132a9a910abae59521'
  is: 0
  says: the signer key has never sent a transaction, so it is presumed live
  for:
  - notes
- id: claimtx
  tx: '0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368'
  to: '0x31a53ce49c99b0c05085dd76d17669871dacd6c0'
  ok: true
  says: a claim to this address succeeded at block 26,410,365
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-31a53ce4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/severity: claims already fail under EIP-8151 with no migration (replay of 0x9950...
    reverts, signer is a plain EOA); the card must state this and a rated finding (likely LOW, sender gas limit)
    is missing or the root issue is wrong; what-2: the delegated replay also reverts, so the ''EIP-7702 delegation
    keeps working'' claim cannot rest on a replay until the activation failure is accounted for (the card was edited
    after this answer)'
- who: reader-57, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wegens NFT: claims need an ECDSA signature from the migration signer in slot 0, no ERC-1271 path
    (unverified, read from bytecode, stays a candidate); the owner, a Safe 1.4.1 with threshold 3, can replace it
    with setMigrationSigner. Re-rated LOW to INFORMATIONAL, PQ-17. Refuter''s objection: the claim replays also
    revert under EIP-8151 with the signer a plain account; that is the sender''s gas limit, filed as this address''s
    own sender-gas-limits card (LOW), so the card no longer says nothing breaks without migrating, and the unbacked
    delegation clause was dropped. The replays are not cited. Corrected by reader-57 and resubmitted.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares recovered address with slot 0 signer, no 1271; setMigrationSigner onlyOwner, owner Safe threshold 3; claims open 2,761/7,500"
  claims: "bce56516455f2da7d901a18eea97b1a0b934001e1bb4777bbcfe93466f82cded"
related: []
---

## What happens

This Wegens NFT contract mints a token to a caller who shows a claim signed by one stored migration signer and pays the claim's price to the treasury. If that signer's account takes real code, the signature check fails and claims stop until the owner Safe sets a new signer.

## Evidence

- The [contract code](https://etherscan.io/address/0x31a53ce49c99b0c05085dd76d17669871dacd6c0#code) recovers the claim's signer with ECDSA and reverts unless it is the stored migration signer.
- The [owner](https://etherscan.io/address/0x9a1624365327bc41be80ffac25ee272637ca7362), a Safe that needs 3 signatures, can replace the signer. Claims are open: 2,761 of 7,500 tokens are minted.
- A recent [claim](https://etherscan.io/tx/0x9950c39b07eb8ce70aa8036ad0e732138a9d2e82e5a7b2d35c474a5274bca368) to this address succeeded.

## Reviewer notes

### Mechanism

Read from the disassembled implementation (unverified). The claim function (selector 0xaca828ec) takes a struct and a signature. It checks the deadline at offset 0xa0, that the recipient at 0x20 is the caller (error 0x9c8d2cd2), that the claimed flag for the id at 0x00 is unset, that totalSupply is below maxSupply (slot 2), that msg.value equals the price at 0x60 and that the treasury at 0x80 equals the stored treasury (slot 1). It hashes the struct, recovers the signer with OpenZeppelin ECDSA (ecrecover precompile, all gas forwarded, at 0x2942), and at 0x13e0 compares it with the address in slot 0, reverting with 0x815e1d64 on mismatch. Then it increments nextTokenId (slot 3), marks the id claimed, mints to the recipient, sets the URI and sends the price to the treasury. setMigrationSigner (0xbfc58e1b, body at 0x1602) is onlyOwner (0x1864 compares the caller with the Ownable namespaced slot 0x9016...9300), refuses the zero address, writes slot 0 and emits MigrationSignerUpdated. The owner is a Safe 1.4.1 with threshold 3. The signer 0x43c2...9521 is an EOA with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation, and the comparison at 0x13e0 is the only check of the recovered address.
- Ruled out: a fixed gas amount: the ecrecover call forwards all remaining gas (GAS before STATICCALL at 0x2941).
- Ruled out: a closed path: paused() is false and 2,761 of 7,500 tokens are minted at the block.
- Ruled out: a rated rechecked-signature issue: each claim carries a deadline and only mints to its caller; a new signer can sign fresh claims after rotation.
- Ruled out: the replays: the family's two replays fail under EIP-8151 alone with the signer an EOA (tight gas limits), so the signer-code and delegated runs cannot isolate the signer check and are not cited; that failure belongs to this address's separate sender-gas-limits row.
- Ruled out: the other copy of this code family: not read here; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
