---
id: riceday-42e228f6-rotate-signer-before-migrating
format: 2
title: RiceDay presale signers must rotate keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signer keys are replaceable by the owner, so only rotation before migrating is needed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  name: RiceDay
  code: verified
  code_url: https://etherscan.io/address/0x42e228f69b155ac6a3ff20742e3c24ef38460617#code
  copies: 2
  family: 4f9e0bffeb479baa127b24d5829c2f01
  upgradeable: 'no'
  admin: '0xeec6b676da1e6f8933e8781598899ef4c06cba7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigners with fresh keys before a signer's account takes real code, and before opening the presale.
evidence_level: source
checks:
- id: rec1
  source: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  file: contracts/RiceDay.sol
  lines:
  - 81
  - 89
  has: prepChefSigner ==
  says: prepChefMint requires the recovered address to equal the stored prep signer
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  file: contracts/RiceDay.sol
  lines:
  - 110
  - 118
  has: execChefSigner ==
  says: execChefMint requires the recovered address to equal the stored exec signer
  for:
  - justification
  - what
- id: set
  source: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  file: contracts/RiceDay.sol
  lines:
  - 160
  - 166
  has: onlyOwner
  says: setSigners is owner-only and replaces both keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  fn: owner()(address)
  is: '0xeec6b676da1e6f8933e8781598899ef4c06cba7f'
  says: the owner is the externally owned account 0xeec6
  for:
  - action
  - what
- id: s11
  storage: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: prepChefSigner slot is zero
  for:
  - what
- id: s12
  storage: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: execChefSigner slot is zero
  for:
  - what
- id: phase
  call: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  fn: phase()(uint8)
  is: '0'
  says: the sale phase is Locked
  for:
  - what
- id: supply
  call: '0x42e228f69b155ac6a3ff20742e3c24ef38460617'
  fn: totalSupply()(uint256)
  is: '0'
  says: nothing is minted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42e228f6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RiceDay: the two presale mint functions need a signature from stored signers (unset at the block,
    phase Locked, nothing minted: dormant) that only the owner can replace with setSigners: PQ-17 INFORMATIONAL,
    was LOW. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: prepChefMint/execChefMint (RiceDay.sol:81-118) compare ecrecover to stored signers; setSigners (onlyOwner, l.160) replaces them; slots 11/12 zero, phase Locked, supply 0 at the block"
  claims: "9ae189017cfbc95cd2f5a0e8930bc5de60828a44d3e830933a3e29c610c3495d"
related: []
---

## What happens

Two presale mint functions accept a buyer only with a signature from a stored signer key. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. Both signers are unset, the phase is locked and nothing is minted; the owner can set them and open it.

## Evidence

- [prepChefMint](https://etherscan.io/address/0x42e228f69b155ac6a3ff20742e3c24ef38460617#code) compares the ECDSA-recovered address with the stored prepChefSigner.
- [setSigners](https://etherscan.io/address/0x42e228f69b155ac6a3ff20742e3c24ef38460617#code) lets the owner replace both signer keys.

## Reviewer notes

### Mechanism

prepChefMint and execChefMint recover the signer of the caller's address with ECDSA and require it to equal prepChefSigner or execChefSigner. setSigners (onlyOwner) replaces both. Slots 11 and 12 are zero and phase is Locked at the block, so no mint can pass until the owner sets signers and opens the presale.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the mint functions only call ECDSA recover and have none.
- Ruled out: holdings: the contract's ETH balance is 0 and nothing is minted; unpriced tokens not read, so no claim about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
