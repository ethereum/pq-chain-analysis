---
id: contract-0d9dc764-rotate-signer-before-migrating
format: 2
title: Claim signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop working if the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d9dc764775977d1459744248de297b9d6bd7c81'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d9dc764775977d1459744248de297b9d6bd7c81#code
  proxy_of: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  copies: 2
  family: b0293d97a2dc73e42f2f076e398576b8
  upgradeable: 'yes'
  admin: '0xf43b560652a8fa696b763109c5172dc0ea728ae8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setSigner with a new key before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: claimfn
  selector: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  fn: claim(uint256,bytes)
  says: the code behind the proxy has a claim(uint256,bytes) function
  for:
  - what
- id: name
  call: '0x0d9dc764775977d1459744248de297b9d6bd7c81'
  fn: name()(string)
  is: Seed
  says: the token is named Seed
  for:
  - what
- id: load
  bytecode: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  has: 60fc54604080516020601f88018190048102820181019092528681529293
  says: claim loads the signer from storage slot 0xfc
  for:
  - evidence-1
  - what
- id: ec
  bytecode: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered with the precompile at address 1, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  has: 565b6001600160a01b0316146109155760405162461bcd60e51b8152602060048201526011602482
  says: the recovered address is compared with the signer, and the claim reverts on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: setsig
  bytecode: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  has: 5b6065546001600160a01b03163314610ab75760405162461bcd60e51b815260040161054c90611e49565b60fc80546001600160a01b031916600160
  says: setSigner requires the caller to be the owner (slot 0x65) and overwrites the signer in slot 0xfc
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x0d9dc764775977d1459744248de297b9d6bd7c81'
  fn: owner()(address)
  is: '0xf43b560652a8fa696b763109c5172dc0ea728ae8'
  says: the owner is this account
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xf43b560652a8fa696b763109c5172dc0ea728ae8'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: slot
  storage: '0x0d9dc764775977d1459744248de297b9d6bd7c81'
  slot: '0xfc'
  is: '0x0000000000000000000000005fdf4302b566eacef3783aff1e872224587a2bfc'
  says: the stored signer is this address
  for:
  - what
- id: signercode
  code: '0x5fdf4302b566eacef3783aff1e872224587a2bfc'
  is: empty
  says: the signer's account has no code
  for:
  - what
- id: tx
  tx: '0xbe443e6a975ed7f6ff2cad7265830c4e130cfd9810b5896eab14a358daedff5e'
  to: '0x0d9dc764775977d1459744248de297b9d6bd7c81'
  ok: true
  says: a call to this contract in 2022 succeeded
  for:
  - evidence-2
- id: no1271
  selector: '0x74effdeebdcc13d485775d9616d8a816741f037b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0d9dc764, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the study''s traces show no claim after block 14,977,321 (June 2022) up to block 24.7M,
    and the only call in 90 days is an approve; the card reads as a live claim service and must state that no claim
    has been seen since 2022 (a dormant contract a live owner could restart stays a notice that states the dormancy);
    whose/what: the card never says what a claim gives (it mints SEED, capped 3,000 per claim, one per 7 days per
    user), so a reader cannot tell whose loss it is'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Claim signer key must be replaced before it moves to real code. Seed''s claim function accepts a
    request only if an ECDSA signature recovers to the stored signer key. That key''s account has no code today,
    and the owner can replace it with setSigner. If it moves to real code, its signatures stop counting; an EIP-7702
    delegation keeps working. Have the owner call setSigner with a new key before the signer''s account moves to
    real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the
    reader''s notes, none a failing part: dormancy: the study''s traces show no claim after block 14,977,321 (June
    2022) up to block 24.7M, and the only call in 90 days is an approve; the card reads as a live claim service
    and must state that no claim has been seen since 2022 (a dormant contract a live owner could restart stays a
    notice that states the dormancy); whose/what: the card never says what a claim gives (it mints SEED, capped
    3,000 per claim, one per 7 days per user), so a reader cannot tell whose loss it is.'
related: []
---

## What happens

Seed's claim function accepts a request only if an ECDSA signature recovers to the stored signer key. That key's account has no code today, and the owner can replace it with setSigner. If it moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Contract code](https://etherscan.io/address/0x0d9dc764775977d1459744248de297b9d6bd7c81#code): claim recovers the signature with ECDSA and compares it to the stored signer.
- [A claim call in 2022](https://etherscan.io/tx/0xbe443e6a975ed7f6ff2cad7265830c4e130cfd9810b5896eab14a358daedff5e) succeeded on this contract.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode. claim(uint256,bytes) (0x38926b6d) checks a per-caller cooldown and a limit, loads the signer from storage slot 0xfc, recovers the signature with the ecrecover precompile (all gas forwarded) and reverts 'Invalid signature' unless the recovered address equals the signer. setSigner(address) (0x6c19e783) requires the caller to be the owner (slot 0x65) and overwrites the signer. The signer today is an account with no code; the owner is another account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 path for signers with code: the code has no isValidSignature selector (checked absent) and the recovered address is compared directly.
- Ruled out: Fixed gas: the precompile is called with all remaining gas, so there is no gas-amount finding.
- Ruled out: Unused implementation: the proxy at this address is called (a 2022 claim; an approve in the 90 days to the block).
- Ruled out: Direct path: the owner can also mint with a direct call, but a user's claim needs the signature.
- Ruled out: Signer already has real code: its code is empty at the block.
- Ruled out: A copy runs the same code at another address; this card is about this address only.

### Questions

- Is the claim path still used? The dossier shows one call in the last 90 days (an approve) and recoveries only up to 2022; reads cannot show later claims.
- Who holds the signer key (the owner or a separate service) is not shown by any read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
