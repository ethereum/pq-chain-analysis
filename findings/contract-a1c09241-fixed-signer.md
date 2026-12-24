---
id: contract-a1c09241-fixed-signer
format: 2
title: NFT mints stop if the fixed mint signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the key takes real code, minters lose the mint and cannot make it vouch; nothing replaces it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: 'Keep the mint signer''s account free of real code: no function replaces that key, so a new signer needs a new deployment.'
evidence_level: bytecode
checks:
- id: mint
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 63e110ec8314610711
  says: the dispatcher routes selector 0xe110ec83, the signed mint function, to its body
  for:
  - what
- id: sigcmp
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 600d546040516001600160a01b03909116906119b59083906119af9061199490879060200161379e565b60405160208183030381529060405280519060200120612498565b906124d3565b6001600160a01b0316146119ff57
  says: the mint path loads slot 13, recovers the signer of the hashed nonce and continues only if the two are equal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 70496e76616c6964205369676e6174757265
  says: the failing branch reverts with the text Invalid Signature
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: slot13
  storage: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  slot: '0xd'
  is: '0x000000000000000000000000daa503bb46582a30cbbb8fa9ac2288744781cf1d'
  says: slot 13, the key the mint compares with, holds 0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: empty
  says: 'the stored signer has no code: an ECDSA key controls it'
  for:
  - evidence-2
- id: no-set
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 600d8054
  absent: true
  says: no code reads slot 13 to rewrite it, as the contract's address setters do for their slots
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-sstore
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 600d55
  absent: true
  says: no code stores directly to slot 13
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - action
- id: no-1271
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: cap
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 600a60070154826014546112449190613786565b111561128f57
  says: the mint reverts when the mint count (slot 20) plus the quantity exceeds slot 17, the maximum
  for:
  - what
- id: cap-slot
  storage: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  slot: '0x11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000d05'
  says: the maximum number of tokens is 3,333
  for:
  - what
- id: root-setter
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 5b610ecb611e6a565b600c5556
  says: updateSaleConfigRoot runs the owner check (0x1e6a) and stores to slot 12, the sale root, not slot 13
  for:
  - what
- id: root-needed
  bytecode: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  has: 5b600c546112d357
  says: the mint goes on only if slot 12, the sale root, is set
  for:
  - what
- id: owner
  call: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  fn: owner()(address)
  is: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  says: the owner who sets the sale root
  for:
  - what
- id: owner-eoa
  code: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
  min: 9
  says: the owner has sent transactions
  for:
  - what
  is: 422
- id: minted-now
  call: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  fn: mintCount()(uint256)
  is: 1080
  says: 1,080 tokens are minted at the block
  for:
  - what
- id: root-set
  storage: '0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc'
  slot: '0xc'
  is: '0x8946d9c42c25ca6831c423a5b9f5526a19984e4c27c961267c6932a6537cd2f'
  says: slot 12, the sale root, is set at the block, and the owner can set another
  for:
  - what
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The mint needs the key in slot 13, which no function writes; not a proxy; 1,080 of 3,333 minted and a sale root is set, which the owner can change, so mints remain; the minter sends the call"
  claims: "09dae56dbacf7d40827a8326a66ae319cf0ed371faad70bba6c989fb1e8380c2"
related:
- contract-345ad4c6-fixed-signer
---

## What happens

This NFT mints only with a signature from one key set at deployment; no function replaces it. If that account takes real code, mints fail. Minters cannot make it vouch. 1,080 of 3,333 tokens are minted; the owner, an account without code, sets the sale.

## Evidence

- [The mint check](https://etherscan.io/address/0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc#code) recovers the signer of a one-time nonce and reverts with "Invalid Signature" unless it is the stored key.
- [The stored key](https://etherscan.io/address/0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d) is an account without code; no function of the contract writes it.

## Reviewer notes

### Mechanism

Same code as the card contract-345ad4c6-fixed-signer; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: cap-slot 0x0000000000000000000000000000000000000000000000000000000000000d05; owner 0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba; owner-nonce 422; minted-now 1080.

### Checks

- eth_getCode at block 26,690,000: 14,966 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba
- Sourcify and Routescan for 0xa1c0924180d8aa798a9d85ca07af06ffe5c246fc: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Copy differs: cap-slot reads 3,333 here where the card reads 300; the text above uses the copy's value.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of contract-345ad4c6-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): the sale root's value added.
