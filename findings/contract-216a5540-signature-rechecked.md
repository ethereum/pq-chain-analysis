---
id: contract-216a5540-signature-rechecked
format: 2
title: Dispute court recovers two backers' signed receipts when a buyer accuses
status: confirmed
severity: HIGH
justification: "A buyer's accusation fails if a backer takes real code; the proxy admin can upgrade, but the buyer loses without it."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xec5f5abc8c01019a883176b81a9c6098cbcfef72ef951a6904967da0cfa11d8f.sol
  proxy_of: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the receipt check to ask a backer's account code before a backer migrates.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the EIP-1967 admin slot holds 0x4841eb2b
  for:
  - notes
- id: accuse
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 632d60b07d
  says: the court's code pushes the selector 0x2d60b07d
  for:
  - what
  - evidence-1
- id: buyer
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 436f7572743a206f6e6c79207468652072656365697074277320627579657220
  says: 'the code holds the text "Court: only the receipt''s buyer accuses"'
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the court's code holds ECDSA's low-s bound (secp256k1n/2)
  for:
  - what
  - evidence-1
- id: escrow
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: c05fe83f14b319931e36135ec0e79b64c2c1ba96
  says: the court's code holds the address 0xc05fe83f
  for:
  - what
- id: admin-nonce
  nonce: '0x4841eb2b445e1ee2da4d88756f3a08f24f33376f'
  min: 1
  says: the proxy admin's nonce is at least 1
  for:
  - justification
  - action
  - notes
- id: accuse-path
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 80632d60b07d14611bfd57
  says: the selector 0x2d60b07d jumps to pc 0x1bfd
  for:
  - what
  - evidence-1
  - notes
- id: buyer-gate
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 611c78613248565b16330361306857
  says: the 0x1bfd path jumps to the buyer revert at 0x3068 when the caller differs from the address read at 0x3248
  for:
  - what
  - evidence-1
  - notes
- id: buyer-revert
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b60405162461bcd60e51b815260206004820152602760248201527f436f7572743a206f6e6c79207468652072656365697074277320627579657220
  says: 'pc 0x3068 starts a revert whose text begins "Court: only the receipt''s buyer "'
  for:
  - what
  - evidence-1
  - notes
- id: buyer-word
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b6004356001600160a01b0381168103611331
  says: pc 0x3248 reads calldata word 0x04 as an address
  for:
  - what
  - notes
- id: recover-first
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b611ce693506156cc56
  says: the 0x1bfd path jumps to the recovery routine at 0x56cc and returns to 0x1ce6
  for:
  - what
  - evidence-1
  - notes
- id: recover-second
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b611d2493506156cc56
  says: the 0x1bfd path jumps to the recovery routine at 0x56cc a second time and returns to 0x1d24
  for:
  - what
  - evidence-1
  - notes
- id: ecrecover-gas
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b91907f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a08411615777579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa1561246057
  says: after the low-s test, the routine at 0x56cc calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
  - evidence-1
  - notes
- id: two-signers
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b5090916001600160a01b038116915081151580612fee575b80612fdb575b15612f8a57
  says: after the second recovery, the path jumps to the revert at 0x2f8a unless the tests at 0x2fee and 0x2fdb pass
  for:
  - what
  - evidence-1
  - notes
- id: signers-differ
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b506001600160a01b038316821415611d42565b506001600160a01b0383161515611d3c56
  says: 0x2fdb tests that the two recovered addresses differ; 0x2fee tests that the first is not zero
  for:
  - what
  - evidence-1
  - notes
- id: two-backers
  bytecode: '0xb97b13a531caebaa42fc778f156b061eb2c12e5c'
  has: 5b60405162461bcd60e51b815260206004820152602360248201527f436f7572743a2074776f206261636b65727327207369676e656420726563656960448201526270747360e81b
  says: 'pc 0x2f8a reverts with the text "Court: two backers'' signed receipts"'
  for:
  - what
  - notes
- id: admin-gate
  bytecode: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  has: 337f0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f6001600160a01b031614806100ad575b156100645761006261005361004b36366100c8565b8101906100fb565b906001600160a01b031661019d56
  says: the proxy compares the caller with 0x4841eb2b; past the test at 0xad it decodes calldata and jumps to 0x19d
  for:
  - justification
  - action
  - notes
- id: upgrade-selector
  bytecode: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  has: 5b505f356001600160e01b03191663278f794360e11b1461003656
  says: for that caller, pc 0xad tests the selector 0x4f1ef286 (upgradeToAndCall)
  for:
  - justification
  - action
  - notes
- id: impl-write
  bytecode: '0x216a554054c127076a2a3e54b3b9e766a4cae680'
  has: 7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc80546001600160a01b0319166001600160a01b038416908117909155
  says: at pc 0x1a6 the proxy writes an address into the EIP-1967 implementation slot
  for:
  - justification
  - action
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the court recovers the seller's 65-byte receipt signature with ECDSA when the buyer accuses, and the proxy admin is live with nonce 62 so one upgrade fixes it"
  claims: "24b90f9e6ec813f940f99463b9c0218a406c2b3d433a242db80c4bb8b1370994"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show buyer-only 0x2d60b07d recovering two signers with all gas, both nonzero and distinct; eip-amended ref backs that only the signer's code vouches"
  claims: "4d3f47b99c783fc375a3f4286b4de0fb34d450875f73c4ed978b86aa4e59b509"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "d44246c8ebff5fa49d6bb0ccd1507c08c1c4e2f1591e05683005e9870fcc60a6"
related: []
---

## What happens

A receipt's buyer accuses with two receipts; the court recovers both signers with all gas and needs them nonzero and distinct. A signer with real code makes it fail. Neither amended rule helps: only the signer's own code could vouch, which the buyer cannot force; warming changes only the price.

## Evidence

- The [implementation's code](https://etherscan.io/address/0xb97b13a531caebaa42fc778f156b061eb2c12e5c#code) lets only the receipt's buyer call 0x2d60b07d and recovers two distinct signers with all gas.

## Reviewer notes

### Mechanism

The implementation 0xb97b13a5 (EIP-1967 implementation slot) holds the address 0xc05fe83f. Its selector 0x2d60b07d jumps to pc 0x1bfd. That path reverts with "Court: only the receipt's buyer accuses" (0x3068) unless the caller is the address in calldata word 0x04. It then runs the recovery routine at 0x56cc twice (returning to 0x1ce6 and 0x1d24); the routine tests s against secp256k1n/2 and calls the ecrecover precompile with all remaining gas. After the second recovery it reverts with "Court: two backers' signed receipts" (0x2f8a) unless both recovered addresses are nonzero and differ, so a recovery that returns no address ends the accusation.

The EIP-1967 admin slot holds 0x4841eb2b, whose nonce is at least 1. The proxy compares the caller with 0x4841eb2b, tests the selector 0x4f1ef286 (upgradeToAndCall) for it, and writes the implementation slot at pc 0x1a6.

Rated HIGH (R4, the owner, 2026-12-25): the buyer loses the accusation without the update.

### Checks

- Header facts: this address alone, at block 26,590,000.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written for issue #562; confirmed.
- 2026-12-18: #3537: added the amended-text sentence; the title now says two backers, as the bytecode shows (was: seller).
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the buyer loses without the update.

