---
id: contract-0219388f-7702-own-key-only
format: 2
title: Claim-and-swap logic accepts only the account's own key, which real code voids
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  code: bytecode
  code_url: https://etherscan.io/address/0x0219388f7c072d10117f73c5a18a50c9ffc3265b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before an account takes this logic
  as real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  has: 3560e01c8063b07c411f14610049578063d39522bf146100445763fe1d3c260361000e576101a956
  says: the code dispatches only used(bytes32), d39522bf and fe1d3c26; other calldata falls to a revert
  for:
  - evidence-2
  - what
- id: domain
  bytecode: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  has: 70434c41494d5f414e445f535741505f563160781b6020820190815246
  says: the signed message starts with CLAIM_AND_SWAP_V1 and the chain id
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  has: 039060015afa156108a057
  says: the signature is recovered by the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  has: 5b6104df309560018060a01b0395519020610a13565b610a6a565b160361051357
  says: the recovered address is compared with ADDRESS, the account the code runs in, and a mismatch reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: junk
  call: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xfe1d3c2600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000180000000000000000000000000111111111111111111111111111111111111111100000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000070000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05312688'
  says: a signature that does not recover this address is refused with 0x05312688
  for:
  - evidence-1
  - what
- id: selfonly
  bytecode: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  has: 303303610288576100989a61062156
  says: the unsigned function runs only when the caller is the account itself
  for:
  - evidence-2
  - what
- id: stranger
  call: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xd39522bf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: not self
  says: any other caller of the unsigned function is refused with 'not self'
  for:
  - evidence-2
  - what
- id: no1271
  selector: '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - action
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0219388f7c072d10117f73c5a18a50c9ffc3265b'
  is: '0'
  says: this address holds no ETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0219388f, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified EIP-7702 claim-and-swap logic: the signed request (fe1d3c26) runs only when ECDSA
    recovers the address the code runs at; the unsigned twin needs the account itself; no ERC-1271. INFORMATIONAL
    PQ-20 migration notice on the logic, as on the SDADelegate card; bytecode evidence, so a candidate, with delegating
    accounts and deployer open. Corrections before refuting: impact funds-locked to liveness (the address holds
    nothing), title and action reworded, and a sentence about what signatures do as real code dropped, as no check
    built one. Refuter agreed.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks and calls show fe1d3c26 refuses any signer but ADDRESS (0x05312688), d39522bf reverts 'not self' for others, no 1271: matches PQ-20 as a migration notice"
  claims: "2bc834698b8584b617b31f26a860eb7d552da5a13e42520646c0e756e97fb0d5"
related: []
---

## What happens

This EIP-7702 logic lets anyone submit a signed claim-and-swap for an account, and runs it only if the ECDSA signature recovers the account's own address. Otherwise only the account itself can call it.

## Evidence

- [The code](https://etherscan.io/address/0x0219388f7c072d10117f73c5a18a50c9ffc3265b#code) recovers a signed CLAIM_AND_SWAP_V1 request and refuses it unless it recovers the account's own address.
- [The code](https://etherscan.io/address/0x0219388f7c072d10117f73c5a18a50c9ffc3265b#code) has no ERC-1271 answer; its unsigned twin runs only when the account calls itself.
- [This address](https://etherscan.io/address/0x0219388f7c072d10117f73c5a18a50c9ffc3265b) holds no ETH.

## Reviewer notes

### Mechanism

Unverified, 3,574 bytes, not a proxy. The dispatcher has three selectors: b07c411f (used(bytes32), a nonce map), d39522bf and fe1d3c26; empty calldata accepts ETH and anything else reverts. fe1d3c26 checks a deadline against the block time, that the nonce is unused and that the addresses given are nonzero, then hashes a CLAIM_AND_SWAP_V1 message with the chain id and ADDRESS, wraps it as an eth_sign message, and recovers a 65-byte signature with the ecrecover precompile, forwarding all gas. It reverts with 0x05312688 unless the recovered address equals ADDRESS, marks the nonce used, then calls the claim contract with the given data, approves a router, calls it, and sends the output tokens or ETH to the recipient. d39522bf runs the same body without a signature, only when CALLER equals ADDRESS (revert 'not self'). Run as an EIP-7702 delegation, ADDRESS is the account, so only the account's own key signs; EIP-8151 still recovers a delegated account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the code has no isValidSignature selector, and the recovered address is compared with ADDRESS only.
- Ruled out: direct-path: the unsigned function d39522bf runs only for a call from the account itself (revert 'not self' for any other caller); there is no owner, admin or generic execute.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS before STATICCALL to 0x01); no fixed gas amount, and a delegated account still recovers under EIP-8151.
- Ruled out: old rating LOW: a loss that needs the account to take real code is a migration notice, INFORMATIONAL.

### Questions

- Which accounts hold an EIP-7702 delegation to 0x0219388f7c072d10117f73c5a18a50c9ffc3265b at block 26,438,999, and what do they hold? Listing them needs type-4 authorizations or logs; the dossier has no activity data.
- Which team deployed this logic? The code is unverified and names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
