---
id: contract-26bca502-signed-shortcut-lost
format: 2
title: Signed trade entry stops for an allowed sender whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed entry is lost for a sender that moves to real code; the unsigned entry remains, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  code: bytecode
  code_url: https://etherscan.io/address/0x26bca502346c9f61046f6fcd26dc7ee03d27f012#code
  copies: 2
  family: 0d6337e742a5d2f0d68c511b1fa63eb5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 850
impact: liveness
action: Send trades through the unsigned entry from any allowed sender before that sender's account takes real code.
evidence_level: bytecode
checks:
- id: selsigned
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 8063e8b5901f146100e357
  says: the dispatcher sends selector 0xe8b5901f to the signed entry
  for:
  - what
- id: seldirect
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 8063cd0dd49a146100c357
  says: the dispatcher sends selector 0xcd0dd49a to the unsigned entry
  for:
  - what
- id: ecr
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 600184828585604051600081526020016040526040516113c094939291906150f4565b6020604051602081039080840390855afa
  says: a staticcall to address 1 (ecrecover) forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 5b60006106e632868686866112c9565b9050326001600160a01b0382161461071057
  says: the signature check hashes tx.origin with the arguments, recovers, and continues only if the result equals
    tx.origin
  for:
  - evidence-1
  - justification
  - what
- id: signed
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 5b610273614762565b61027c3261069f56
  says: the signed entry (0x026b) first checks tx.origin against the allowed list
  for:
  - what
- id: signedsig
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 5b6102b585602001518585856106d756
  says: the signed entry then calls the signature check at 0x06d7
  for:
  - justification
  - what
- id: signedtrade
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 8760800151610fd956
  says: the signed entry reaches the trade routine at 0x0fd9
  for:
  - what
- id: direct
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 5b61026061472d565b6101a583838361060e56
  says: the unsigned entry (0x0258) jumps to 0x060e with no signature check
  for:
  - action
  - justification
  - what
- id: directwl
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 5b6106173261069f56
  says: 0x060e checks tx.origin against the allowed list
  for:
  - action
  - what
- id: directtrade
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 61066184848484610fd956
  says: the unsigned path reaches the same trade routine at 0x0fd9
  for:
  - action
  - justification
  - what
- id: wl
  bytecode: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  has: 5b6001600160a01b03811660009081526002602052604090205460ff1661060b57
  says: the allowed-list check reads the mapping at slot 2 for the address and reverts if it is not set
  for:
  - action
  - what
- id: wl506
  storage: '0x26bca502346c9f61046f6fcd26dc7ee03d27f012'
  slot: '0x943fbd443dd346f62641aed52f155942e6be69c3420fd3b9fa78e56db54bea8a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x506a1003c66d943dfee90b1173634ab62c296666 is on the allowed list
  for:
  - evidence-2
- id: code506
  code: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: empty
  says: the allowed sender has no code at the block
  for:
  - evidence-2
- id: nonce506
  nonce: '0x506a1003c66d943dfee90b1173634ab62c296666'
  is: 221
  says: the allowed sender has sent 221 transactions
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26bca502, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading bot (not zkLink, as the old note said): the signed entry requires an ECDSA
    signature from tx.origin; the unsigned entry reaches the same trade routine. PQ-19 INFORMATIONAL candidate.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the signed entry requires ecrecover to return tx.origin and the unsigned entry reaches the same trade routine after the list check; no 1271. Candidate on bytecode; PQ-19 INFORMATIONAL fits."
  claims: "938d16ce2edd33bdcabb7d30481bd3364991d147acda9f9ba271f4ddb88adda8"
related: []
---

## What happens

This unverified trading contract runs trades for senders on an allowed list, by a plain call or by a call that also carries the sender's own ECDSA signature. A sender whose account takes real code loses the signed call; the plain call stays open, and an EIP-7702 delegation keeps both.

## Evidence

- The [bytecode](https://etherscan.io/address/0x26bca502346c9f61046f6fcd26dc7ee03d27f012#code) recovers a signature with the ecrecover precompile and reverts unless it returns the transaction's sender.
- The allowed list holds [0x506a1003…6666](https://etherscan.io/address/0x506a1003c66d943dfee90b1173634ab62c296666), an account without code that has sent 221 transactions.

## Reviewer notes

### Mechanism

Selector 0xcd0dd49a (0x258) jumps to 0x060e, which checks tx.origin against the mapping at slot 2 (0x069f) and runs the trade routine (0x0717, 0x0880, then 0x0fd9 at 0x065d). Selector 0xe8b5901f (0x026b) checks the same mapping for tx.origin (0x0274), requires a deadline not past (0x027d), then calls 0x06d7: it hashes tx.origin with the call's arguments (0x12c9), recovers the signer with the precompile at address 1 (0x139e to 0x13d1, all gas forwarded), and reverts unless the result equals tx.origin (0x06e9 to 0x06f8). It then runs the same routines, reaching 0x0fd9 at 0x0402. The mapping entry for 0x506a1003c66d943dfee90b1173634ab62c296666 (also the address in slot 0) is 1 at the block. The contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: the recovered address is compared directly with tx.origin (0x06e9 to 0x06f8).
- Ruled out: a fixed gas amount: the recovery call passes GAS (0x13d0), so nothing breaks with nobody migrating; the dossier lists no replays, so a sender's gas limit under the higher recovery price is not measured.
- Ruled out: the old note's zkLink ChangePubKey reading: the code is a trading contract (Uniswap getReserves and slot0 selectors), not zkLink; the issue was re-derived from this bytecode.

### Questions

- Which of the two entry functions do the 850 transactions of the last 90 days call, that is, is the signed entry in use?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
