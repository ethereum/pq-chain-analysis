---
id: contract-7f060652-rotate-signer-before-migrating
format: 2
title: YneraX Pass claims stop if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  code: decompiled
  code_url: code/0x012f3e872210058998e3e3823080d1c3a7620f223a3020fdc93d5abe2d9be59a.sol
  copies: 2
  family: 6c67d648ce60ff6c8c77ddcf3b17afd0
  upgradeable: 'no'
  admin: '0x5e9947da8ce2b6629c9589f93561e399d7fe43f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5251
impact: liveness
action: Have the owner replace the claim signer with setSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  fn: name()(string)
  is: YneraX Pass
  says: the token's name on chain
  for:
  - what
- id: recover
  bytecode: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  has: 6001888888886040515f81526020016040526040516135aa9493929190614e00565b6020604051602081039080840390855afa
  says: a staticcall to precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  has: 600a5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415
  says: the recovered address is compared with the address in storage slot 0x0a
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  slot: '0x0a'
  is: '0x00000000000000000000000062380c6573fe4a12bf488556fd95043a7db1ca4d'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x62380c6573fe4a12bf488556fd95043a7db1ca4d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setsigner
  bytecode: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  has: 5b611c1961262d565b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603611c7e576040517fd92e233d
  says: setSigner checks the caller is the owner and refuses the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setwrite
  bytecode: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  has: 5b80600a5f6101000a815481
  says: setSigner then writes the new signer into slot 0x0a
  for:
  - notes
- id: selector
  selector: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  fn: setSigner(address)
  says: setSigner is in the code
  for:
  - evidence-2
- id: owner
  call: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  fn: owner()(address)
  is: '0x5e9947da8ce2b6629c9589f93561e399d7fe43f6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x5e9947da8ce2b6629c9589f93561e399d7fe43f6'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x5e9947da8ce2b6629c9589f93561e399d7fe43f6'
  is: 92
  says: the owner has sent 92 transactions
  for:
  - notes
- id: paused
  call: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: pausecheck
  bytecode: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  has: 5b6116916129ab565b61169961296f56
  says: the claim entry first runs the paused check
  for:
  - what
- id: unpause
  bytecode: '0x7f06065230a58f6d2e53a01ef77c114f711b0756'
  has: 5b61149061262d565b61149861290d56
  says: unpause checks the owner, then clears the paused flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f060652, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YneraX Pass (unverified): claim 0x5eddd157 accepts only an ECDSA signature from the signer in
    slot 0x0a, with no ERC-1271 check. The contract is paused; the owner, an account without code, can unpause it
    and replace the signer with setSigner. A PQ-17 migration notice, INFORMATIONAL (was LOW); a candidate because
    the evidence is bytecode. The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim(uint256,uint256,bytes) recovers via precompile 1 and compares with slot 0x0a (EOA signer); owner-only setSigner writes slot 0x0a; owner is a live EOA, no ERC-1271 selector"
  claims: "c7f42336802d858a9d2db0e60c45627ec46e4f0a94b34fc0cab682184da683f1"
related: []
---

## What happens

This YneraX Pass contract lets an account claim a pass only with an ECDSA signature from one stored signer key. If that key's account takes real code, claims are refused until the owner sets a new signer; an EIP-7702 delegation keeps working. Claims are paused at the block; the owner can unpause.

## Evidence

- The [contract code](https://etherscan.io/address/0x7f06065230a58f6d2e53a01ef77c114f711b0756#code) recovers the claim signature with the ecrecover precompile and compares it with the stored signer.
- An owner-only [setSigner](https://etherscan.io/address/0x7f06065230a58f6d2e53a01ef77c114f711b0756#code) replaces the signer; the owner is an account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode with a decompiler as a lead. The claim entry (selector 0x5eddd157, body at 0x1689) first requires not paused (0x29ab reads the paused flag in slot 7 and reverts EnforcedPause), checks claimedBy[msg.sender] is empty, hashes a typed message with the claim typehash 0x59275ba2... and the caller, recovers the signature with a staticcall to precompile 1 forwarding all remaining gas (0x3587-0x35bb), and reverts unless the recovery succeeded and the address equals slot 0x0a (0x18d3). setSigner (0x6c19e783, body 0x1c11) is onlyOwner, refuses zero and the owner's address, and writes slot 0x0a. unpause (0x3f4ba83a) is onlyOwner and clears the paused flag.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the staticcall to the precompile passes GAS, all remaining gas.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the bytecode.
- Ruled out: an unset or migrated key: slot 0x0a holds 0x62380c6573fe4a12bf488556fd95043a7db1ca4d, an account without code.
- Ruled out: a closed path: claims are paused, but the owner 0x5e9947da...43f6 (no code, 92 transactions) can unpause.
- Ruled out: a signature another party already acted on: nothing read shows a claimant gives anything up before the claim is checked; the voucher is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
