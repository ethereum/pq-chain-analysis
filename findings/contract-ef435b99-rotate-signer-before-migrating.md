---
id: contract-ef435b99-rotate-signer-before-migrating
format: 2
title: Native RFQ pool rejects quotes once a signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed signer's account moves to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  project: native
  code: bytecode
  code_url: https://etherscan.io/address/0xef435b99c2108d0309211d0cc05b70d202c0b5df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 94119
impact: liveness
action: Add a new signer with setSigner and remove the old one before any listed signer's account moves to real
  code.
evidence_level: bytecode
checks:
- id: wl
  bytecode: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  has: 6008909152604090205460ff16611c37576040517f815e1d
  says: the quote's signer field is looked up in the signer mapping at slot 8, and the call reverts if it is not
    listed
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  has: 611d7d81836102e00151612419565b73ffffffffffffffffffffffffffffffffffffffff16826020015173ffffffffffffffffffffffffffffffffffffffff1614611de5576040517f8baa57
  says: the recovered address is compared with the quote's signer field, and the call reverts on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: ec
  bytecode: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - what
- id: setsel
  selector: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  fn: setSigner(address,bool)
  says: the pool has a setSigner function
  for:
  - action
  - evidence-2
- id: setter
  bytecode: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  has: 5b610791611b54565b73ffffffffffffffffffffffffffffffffffffffff82166107de576040517fd92e23
  says: setSigner's entry (0x789) first jumps to the owner check at 0x1b54, then rejects the zero address
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  bytecode: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  has: 5b5f5473ffffffffffffffffffffffffffffffffffffffff163314610e0d576040517f08
  says: the routine at 0x1b54 requires the caller to equal the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: setstore
  bytecode: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  has: 5f8181526008602090815260409182902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0016851515908117909155
  says: setSigner writes the given bool into the signer mapping at slot 8
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  fn: owner()(address)
  is: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  says: the owner at the block is a Safe
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 signatures
  for:
  - action
  - evidence-2
- id: listed
  call: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  fn: rfqSigners(address)(bool)
  args:
  - '0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1'
  is: 'true'
  says: the signer recovered in real calls is on the list at the block
  for:
  - evidence-2
- id: sigcode
  code: '0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1'
  is: empty
  says: that signer's account has no code at the block
  for:
  - evidence-2
- id: signonce
  nonce: '0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1'
  is: 1118
  says: that signer's account has sent transactions, so its key is live
  for:
  - evidence-2
- id: name
  call: '0xef435b99c2108d0309211d0cc05b70d202c0b5df'
  fn: name()(string)
  is: Native RFQ Pool
  says: the contract names itself a Native RFQ pool on chain
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef435b99, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An unverified Native RFQ pool that fills a quote only if the named signer is on its signer list and
    ECDSA recovers it, with no ERC-1271 path; its owner, a 3-of-5 Safe, swaps signers with setSigner. Kept as an
    INFORMATIONAL PQ-17 migration notice on bytecode evidence, a candidate; the project slug rests on the pool''s
    on-chain name() call. The study''s replay fails only with code at the signer and passes under EIP-8151 alone
    or with a 7702 delegation. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: All node checks ok: the fill needs a listed signer and an ecrecover match with no ERC-1271 path, and setSigner lets the live Safe owner rotate first, matching PQ-17."
  claims: "aa53d828e5710b2c155cd9728758e89cd24db167ea08561f4a200db0cde48bd7"
related: []
---

## What happens

This Native RFQ pool fills a quote only when the signer it names is on its owner-set signer list and the quote's ECDSA signature recovers to that signer. If that signer's account moves to real code, its quotes stop passing; an EIP-7702 delegation keeps working.

## Evidence

- The pool's [bytecode](https://etherscan.io/address/0xef435b99c2108d0309211d0cc05b70d202c0b5df#code) checks the quote's signer against its list, recovers the signature with ecrecover, and reverts unless they match.
- [setSigner](https://etherscan.io/address/0xef435b99c2108d0309211d0cc05b70d202c0b5df#code) lets the owner, a 3-of-5 Safe, add or remove signers; the listed signer seen in use has no code.

## Reviewer notes

### Mechanism

Disassembly at block 26,438,999. At 0x1bd4 the pool reads the quote's signer field (offset 0x20), looks it up in the mapping at slot 8 (rfqSigners, selector 0x95fa3bd9) and reverts with 0x815e1d64 if it is not set. It then builds the EIP-712 digest, calls the recovery routine at 0x2419 (an OpenZeppelin-style tryRecover whose STATICCALL at 0x2cd9 goes to precompile 0x01 with all gas), compares the result with the quote's signer and reverts with 0x8baa579f on a mismatch. setSigner (0x31cb6105) enters at 0x789, runs the owner check at 0x1b54 (slot 0 must equal the caller) and writes the bool into the slot-8 mapping. The owner is a Safe 1.3.0 with threshold 3 of 5 owners. The signer recovered in real calls, 0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1, is listed and is an account with no code and nonce 1118.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode, and the only check is equality with the recovered address.
- Ruled out: A rated finding (signature checked later on chain): the signed quote is checked when the taker's trade runs; if it fails nothing has been paid and no one loses funds, so this is a notice.
- Ruled out: A fixed gas amount: the recovery STATICCALL forwards GAS, and the replay of 0x60222fbf... and 0xe2ed2637... under EIP-8151 alone succeeds (dossier).
- Ruled out: The replay 0xe2ed2637... (fails with code at the signer) is not cited: the transaction also passes through the Native router 0x4777a6b3..., whose bytecode has its own ecrecover call, so the revert is not shown to come from this pool alone.
- Ruled out: Funds: the pool itself holds nothing at the block (value 0); it is a credit pool (isCreditPool true) whose treasury() is 0xe3d41d19564922c9952f692c5dd0563030f5f2ef; whose funds a fill moves is left as a question.

### Questions

- Who holds the signer key 0x129b3d9a0a6e4beab88f5cb1e57995d72a6e24f1 (Native's own quoting service or a market maker)? The action assumes the pool's owner can coordinate the rotation.
- Whose funds does a fill move: does this credit pool pay takers from the treasury 0xe3d41d19564922c9952f692c5dd0563030f5f2ef, as the verified sibling pool 0xc419e673... does? That would set whose.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
