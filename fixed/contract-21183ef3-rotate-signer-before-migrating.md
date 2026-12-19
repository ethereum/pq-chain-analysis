---
id: contract-21183ef3-rotate-signer-before-migrating
format: 2
title: Staking pool refuses new stakers if its verifier's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier's account takes real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  code: bytecode
  code_url: https://etherscan.io/address/0x21183ef333f7188a119ee5bfe97b7b3494a461c2#code
  copies: 9
  family: 0747c7a0c0ace586220f6a328f9f756b
  upgradeable: 'no'
  admin: '0xd408edf30ddeddea353accb987198129e95b9207'
value:
  usd: 100
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifier key with secondarySetup before the verifier's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: 601a549091506001600160a01b0316611a178285611c14565b6001600160a01b031614
  says: the recovered address is compared with the verifier stored in slot 0x1a
  for:
  - evidence-1
  - justification
  - what
- id: message
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: '33306040516020'
  says: the signed message is built from the caller and the contract's own address
  for:
  - evidence-1
  - what
- id: skip
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: 336000908152600f602052604081205460ff16156119ad575060
  says: a caller already marked verified passes without a signature
  for:
  - what
- id: precompile
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: 60019260a080820193601f1981019281900390910190855afa
  says: the recovery is a static call to the ecrecover precompile with all remaining gas
  for:
  - what
- id: no1271
  selector: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - what
- id: window
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: '6004544211801561074957506005544210'
  says: stake requires the time to be between the start (slot 4) and the finish (slot 5)
  for:
  - what
- id: start
  call: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: stakingStartTime()(uint256)
  is: '1619445300'
  says: staking opened on 2021-04-26 at 13:55 UTC
  for:
  - what
- id: finish
  call: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: stakingFinishTime()(uint256)
  is: '1619449200'
  says: staking closed on 2021-04-26 at 15:00 UTC
  for:
  - what
- id: staked
  call: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: totalStaked()(uint256)
  is: '97500000000'
  says: the total staked
  for:
  - what
- id: limit
  call: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: stakingLimit()(uint256)
  is: '97500000000'
  says: 'the staking limit equals the total staked: the cap is filled'
  for:
  - what
- id: verifier
  call: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: verifyAddress()(address)
  is: '0x1cc7101b37cb2fa65c309b30f3970236aa8763f3'
  says: the stored verifier key
  for:
  - evidence-1
- id: verifierslot
  storage: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  slot: '0x1a'
  is: '0x0000000000000000000000001cc7101b37cb2fa65c309b30f3970236aa8763f3'
  says: slot 0x1a, which the signature is compared with, holds the verifier
  for:
  - evidence-1
- id: setverifier
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: 601a80546001600160a01b0319166001600160a01b03909216919091179055
  says: an owner-only function writes a new address into slot 0x1a, the verifier
  for:
  - action
  - evidence-3
  - justification
- id: selsecondary
  selector: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: secondarySetup(uint256,address)
  says: secondarySetup, the function that writes the verifier, is in the code
  for:
  - action
- id: setup
  bytecode: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  has: 60048a90556005899055600c879055600b889055
  says: an owner-only setup writes the staking start, finish and limit again, with no one-time guard
  for:
  - evidence-3
  - what
- id: selsetup
  selector: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: initialSetup(uint256,uint256,uint256,uint256,uint256,uint256[],uint256,uint256[])
  says: initialSetup, the function that resets the window and the limit, is in the code
  for:
  - what
- id: owner
  call: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  fn: owner()(address)
  is: '0xd408edf30ddeddea353accb987198129e95b9207'
  says: the owner that can call both setup functions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0xd408edf30ddeddea353accb987198129e95b9207'
  is: 1065
  says: the owner is an account that has sent 1,065 transactions
  for:
  - evidence-3
  - justification
- id: tx
  tx: '0x0785e3b093f3d9fba78af5ad9456f20846729cef21cf8e79675b899e7c0e359c'
  to: '0x21183ef333f7188a119ee5bfe97b7b3494a461c2'
  ok: true
  says: a stake call to this pool succeeded in block 12,316,350
  for:
  - evidence-2
- id: verifiercode
  code: '0x1cc7101b37cb2fa65c309b30f3970236aa8763f3'
  is: empty
  says: the verifier's account has no code at the block
  for:
  - evidence-1
- id: verifiernonce
  nonce: '0x1cc7101b37cb2fa65c309b30f3970236aa8763f3'
  is: 0
  says: the verifier key has never sent a transaction
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21183ef3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified staking pool admits a new staker only with the verifier key''s ECDSA signature; the
    live owner can replace the key with secondarySetup: INFORMATIONAL under PQ-17 (was LOW). Bytecode evidence,
    stays a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass; bytecode shows secondarySetup (owner-only, 0x0df7) writes verifier slot 0x1a and initialSetup (owner-only, 0x17d7) rewrites slots 4, 5, 0x0c with no guard"
  claims: "039bfb6f57b68270bdff3f729a927d9873d79d1f910ef7f6b0310a286d5e92d5"
related: []
---

## What happens

This staking pool lets a new address stake only with an ECDSA signature from a stored verifier key. If that key's account takes real code, new stakers are refused; an EIP-7702 delegation keeps working. Staking closed on 26 April 2021 with its cap filled; the owner can reopen it.

## Evidence

- The [contract code](https://etherscan.io/address/0x21183ef333f7188a119ee5bfe97b7b3494a461c2#code) recovers a signature over the caller and the pool, and compares it with the stored verifier.
- A [stake](https://etherscan.io/tx/0x0785e3b093f3d9fba78af5ad9456f20846729cef21cf8e79675b899e7c0e359c) call to this pool succeeded during its staking period.
- The [owner](https://etherscan.io/address/0xd408edf30ddeddea353accb987198129e95b9207) can replace the verifier and reset the staking window and cap.

## Reviewer notes

### Mechanism

stake(uint256,bytes) first requires stakingStartTime (slot 4) < now < stakingFinishTime (slot 5), reverting 'not a staking time'. It then calls an internal check: if isVerified[msg.sender] (slot 0x0f) is set it passes; otherwise it hashes keccak256(msg.sender, address(this)), applies the Ethereum signed-message prefix, decodes the bytes as (r, s, v), calls the ecrecover precompile with all remaining gas, and requires the result to equal verifyAddress (slot 0x1a). On success isVerified[msg.sender] is set, so an address verified once stakes again without a signature. secondarySetup(uint256,address), owner-only, writes harvestStartTime (slot 6) and verifyAddress (slot 0x1a). initialSetup(...), owner-only and with no one-time guard, rewrites stakingStartTime, stakingFinishTime and stakingLimit (slots 4, 5, 0x0c), so the owner can reopen staking. The owner is an account without code with nonce 1,065 at the block. The verifier has no code and nonce 0; it is the address recovered in the pool's stakes of April 2021.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code, and the only comparison is recovered address == slot 0x1a.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: path closed for good: the window ended on 2021-04-26 and totalStaked equals stakingLimit, but initialSetup lets the live owner set new times and a new limit, so the path can reopen.
- Ruled out: function names come from the public selector database, not from verified source; the code is unverified, so the card stays at bytecode evidence.
- Ruled out: 8 other addresses run this code; each has its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
