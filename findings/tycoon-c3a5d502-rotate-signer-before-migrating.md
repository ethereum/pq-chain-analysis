---
id: tycoon-c3a5d502-rotate-signer-before-migrating
format: 2
title: TYCOON claims stop if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  name: TYCOON
  code: bytecode
  code_url: https://etherscan.io/address/0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f#code
  copies: 4
  family: 49484bc48feb9cff87b4374f8d02f438
  upgradeable: 'no'
  admin: '0xf1d473299a66c11f5fab32058e21aee63c611902'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before the signer key's account takes real code; an EIP-7702 delegation
  still works.
evidence_level: bytecode
checks:
- id: claim-sel
  selector: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: claim(uint256,bytes)
  says: the contract has a claim function taking a uint256 and a signature
  for:
  - evidence-1
  - what
- id: ec-recover
  bytecode: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  has: 6001888888886040515f815260200160405260405161217c94939291906131d6565b6020604051602081039080840390855afa
  says: claim calls precompile 1 with all remaining gas and reads the address it returns
  for:
  - evidence-1
  - what
- id: cmp-signer
  bytecode: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  has: 600b5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the address claim recovers is compared for equality with the address in storage slot 11
  for:
  - evidence-1
  - what
- id: signer
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: signer()(address)
  is: '0x53feae9e6d992b20d658156a8c18dab5c10e8400'
  says: the stored signing key is 0x53feAe9e6D992b20D658156a8C18DaB5c10E8400
  for:
  - evidence-1
  - what
- id: slot-signer
  storage: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  slot: '0x0b'
  is: '0x00000000000000000000000053feae9e6d992b20d658156a8c18dab5c10e8400'
  says: slot 11 holds that same address, the one claim compares with
  for:
  - notes
- id: signer-code
  code: '0x53feae9e6d992b20d658156a8c18dab5c10e8400'
  is: empty
  says: the signing account has no real code at the block, so its signatures recover today
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: owner()(address)
  is: '0xf1d473299a66c11f5fab32058e21aee63c611902'
  says: the owner that can replace the signing key
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0xf1d473299a66c11f5fab32058e21aee63c611902'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xf1d473299a66c11f5fab32058e21aee63c611902'
  min: 1
  says: the owner has sent transactions, so the owner key is in use
  for:
  - what
- id: setter-gated
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: setSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: setSigner reverts for a caller that is not the owner, so the key is the owner's to set
  for:
  - action
  - what
- id: setter-owner
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: setSigner(address)()
  args:
  - '0x53feAe9e6D992b20D658156a8C18DaB5c10E8400'
  from: '0xf1D473299A66C11F5fAb32058e21aeE63c611902'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: claim-ok
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  data: '0x38926b6d000000000000000000000000000000000000000000000000000000006aa0f607000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418d8f7c30025dae433c0c1e392e577a7790542b7bfdc5e31405070f08ffc4054d3b2402e9198ffb65f7f3d7a53f57891564c2c483effe4dce5ddb545bdff955881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xd5359eCF7321b11D76e7b2A252E85bbDDC1150EE'
  at: 25930718
  is: '0x0000000000000000000000000000000000000000000000000000000000000027'
  says: the signature the signer gave this caller mints token 39 when the real claim is replayed one block before
    it
  for:
  - evidence-2
  - what
- id: claim-bound
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  data: '0x38926b6d000000000000000000000000000000000000000000000000000000006aa0f607000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418d8f7c30025dae433c0c1e392e577a7790542b7bfdc5e31405070f08ffc4054d3b2402e9198ffb65f7f3d7a53f57891564c2c483effe4dce5ddb545bdff955881b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  at: 25930718
  reverts_with: '0x8baa579f'
  says: the same signature presented by another caller is rejected, so the signature names its caller
  for:
  - notes
- id: mint-owner
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: ownerOf(uint256)(address)
  args:
  - 39
  is: '0xd5359ecf7321b11d76e7b2a252e85bbddc1150ee'
  says: token 39 belongs to the caller the signature named
  for:
  - evidence-2
  - what
- id: supply
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: totalSupply()(uint256)
  is: 39
  says: 39 tokens are minted at the block
  for:
  - what
- id: next-id
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: nextTokenId()(uint256)
  is: 40
  says: the next claim mints token 40
  for:
  - notes
- id: tx-claim
  tx: '0x5851ea7893706b065d5997ba37be0f1928e5525289247d7d1d8f1851add0c4a0'
  to: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  ok: true
  says: a claim transaction to this address succeeded at block 25,930,719
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check for a signer with real code
  for:
  - notes
- id: replay-change
  replay: '0xd1eba820b868247d678d7249e23e151a6db0635fed220ff6530994700bee9f41'
  run: eip8151
  ok: true
  says: a claim of this code under the change alone still succeeds, so nothing breaks with nobody migrating
  for:
  - notes
- id: replay-code
  replay: '0xd1eba820b868247d678d7249e23e151a6db0635fed220ff6530994700bee9f41'
  run: eip8151_signer_code
  ok: false
  says: the claim of this code fails once the signer's account has real code (run on the sibling deployment)
  for:
  - justification
  - what
- id: name
  call: '0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f'
  fn: name()(string)
  is: TYCOON
  says: the contract's name is TYCOON
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3a5d502, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TYCOON''s claim path (unverified, bytecode evidence) recovers a signature and compares it with
    one stored signer, which setSigner (onlyOwner, owner a live EOA with nonce 37) replaces, so the key holder rotates
    before its account takes real code. Re-rated LOW to INFORMATIONAL (migration notice, PQ-17), a candidate on
    bytecode. Live at the block (signer has no code, the owner can call setSigner, the last claim succeeded at block
    25,930,719). The only executed break proof is a sibling deployment''s replay, disclosed in the notes. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The claim recovers with ecrecover and compares to the signer in slot 0x0b, which setSigner (onlyOwner, owner a live EOA with nonce 37) replaces; signer has no code; live at the block"
  claims: "06e7e2b7ec75594d3c40af399983cc1a033fd363a9a68098af66678dd518dd44"
related: []
---

## What happens

TYCOON mints its next NFT to a caller with a signature from its stored signing key. The owner can replace that key with setSigner. At the block the path is live: the key has no real code and the owner can rotate it. If the key's account takes real code, claims revert until the key is replaced.

## Evidence

- The [code](https://etherscan.io/address/0xc3a5d5023b9f7b0aebe9dd49b9b4d02c6877061f#code) recovers each claim signature and rejects it unless the recovered address is the stored signer.
- A [claim](https://etherscan.io/tx/0x5851ea7893706b065d5997ba37be0f1928e5525289247d7d1d8f1851add0c4a0) minted token 39 to the caller its signature named, on 2026-09-08.
- The [signer](https://etherscan.io/address/0x53feAe9e6D992b20D658156a8C18DaB5c10E8400) has no real code and setSigner from the owner succeeds.

## Reviewer notes

### Mechanism

claim(uint256 deadline, bytes signature) requires deadline >= block.timestamp (SignatureExpired), rejects a caller that already claimed (AlreadyClaimed), builds an EIP-712 typed-data hash over the caller and the deadline, recovers it through precompile 1 with all remaining gas, and requires the recovered address to equal the address in storage slot 11 (InvalidSignature). It marks the caller claimed, increments slot 9 (nextTokenId) and mints that id to the caller. setSigner(address) is owner-gated, rejects zero and writes slot 11; signer() reads it. At the block: signer 0x53feAe9e6D992b20D658156a8C18DaB5c10E8400 (no real code, nonce 0), owner 0xf1D473299A66C11F5fAb32058e21aeE63c611902 (no real code, nonce 37), 39 tokens minted, nextTokenId 40. The last claim to this address was block 25,930,719 (2026-09-08, token 39 to 0xd5359eCF7321b11D76e7b2A252E85bbDDC1150EE); a claim on a sibling deployment (0x6d722c4819209ab223828b08700bb5267de5883d, same logic, other embedded constants) succeeded at block 26,411,690. The claim path has no cap, pause, ERC-1271 branch or owner gate; claim is the only mint.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: the code has no isValidSignature selector and compares the recovered address with the stored signer directly (checks no-1271, cmp-signer).
- Ruled out: a closed path: the signer is set and has no real code, the owner is a live EOA (nonce 37) from which setSigner succeeds, and claim has no cap, pause or owner gate (checks signer, signer-code, setter-owner, owner-nonce).
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas to the precompile (check ec-recover), so the change costs gas but does not make the call fail.
- Ruled out: a break with nobody migrating: the study's replay of a claim of this code under the change alone succeeds (check replay-change); only the run with real code at the signer fails (check replay-code).
- Ruled out: a direct alternative to the signature: claim is the only function that mints, so nothing else gives a caller a token without the signer's signature.
- Ruled out: the signer already being a contract: 0x53feAe9e6D992b20D658156a8C18DaB5c10E8400 has no real code and nonce 0 at the block (check signer-code).
- Ruled out: this address being an unused implementation or a retired copy: it is not a proxy, 39 tokens were minted through it, and its claim path was called in the 90 days before the block (check tx-claim).
- Ruled out: copies: the dossier says 3 more addresses run this code; this card is this address alone. The replay was run on one of them (0x6d722c4819209ab223828b08700bb5267de5883d, same logic, other embedded constants), so it shows the code path, not this address's own transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
