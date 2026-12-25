---
id: contract-0eeb3852-signer-quorum
format: 2
title: "HelloBridge copy with no withdraw signer set yet"
status: confirmed
severity: LOW
justification: "No signer is stored, so no claim passes; the owner can set them, and their ECDSA keys would then decide."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  name: "HelloBridge"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code"
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Don't set signers here; use a bridge that checks post-quantum signatures."
evidence_level: source
checks:
- id: "sig1"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 1
  is: "0x0"
  says: "the first withdraw signer slot is empty"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "sig2"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 2
  is: "0x0"
  says: "the second withdraw signer slot is empty"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "set1-owner"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0"
  from: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  is: "0x"
  says: "the owner can set the first withdraw signer"
  for:
  - evidence-1
- id: "set1-other"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  data: "0x7ccbfe7c0000000000000000000000002b68b27f36b1c44ec6c878a83c8a3f919c1d07e0"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: "any other caller is refused by the owner check"
  for:
  - evidence-1
- id: "cmp1"
  bytecode: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  has: "6001549093906112e6906001600160a01b031661"
  says: "withdraw loads the first signer from slot 1 to compare with the recovered address"
  for:
  - what
- id: "cmp2"
  bytecode: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  has: "5b600254829061131c906001600160"
  says: "withdraw loads the second signer from slot 2 to compare with the second recovered address"
  for:
  - what
- id: "store"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 3
  is: "0x0"
  says: "the store address that withdraw calls is empty"
  for:
  - what
- id: "owner"
  storage: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  slot: 0
  is: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  says: "the owner is 0xd2d6...2df0"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  fn: "owner()(address)"
  is: "0xd2d63724c69cd40d16ef6503a00a79702b3e2df0"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "src-sig"
  source: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  file: "contracts/HelloBridge.sol"
  lines: [338, 344]
  has: "if (recoverSigner(ethSignedHash, signature2) != withdrawSigner2) {"
  says: "claimFromChain needs both stored withdraw signers to have signed"
  for:
  - what
  - evidence-1
  - name
- id: "src-zero"
  source: "0x0eeb3852f67e6391454df07c7ebda9b30da444e3"
  file: "contracts/HelloBridge.sol"
  lines: [221, 224]
  has: "if (signer == address(0)) {"
  says: "a recovery that yields zero reverts, so an empty signer slot matches nothing"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFromChain needs both stored withdraw signers (HelloBridge.sol 338-344); a zero recovery reverts, both slots and the store are empty: dormant"
  claims: "a7596bad2bcff7d9f38be1e3eac6b0b9201c1bac904c055f3c729c0b6e9e1dca"
related:
- hellobridge-0eeb3852-rotate-signer-before-migrating
---

## What happens

This bridge pays HELLO claims on the ECDSA signatures of two stored signers. Neither is set at the block, and neither is the contract that keeps its records. Once the owner sets them, a quantum attacker who derives both keys can claim what it holds.

## Evidence

- The owner replaces each signer with [setWithdrawSigner and setWithdrawSigner2](https://etherscan.io/address/0x0eeb3852f67e6391454df07c7ebda9b30da444e3#code); both are empty at the block.

## Reviewer notes

### Mechanism

claimFromChain (selector 0xebc6ff9d, four arguments: two numbers and two signatures) checks a pause flag in slot 5, calls the store address in slot 3, hashes the caller, the arguments, the chain id and this address, recovers the first signature with the ecrecover precompile (PUSH1 1, GAS, STATICCALL at 0x1630) and reverts unless it equals the address in slot 1 (0x12cf-0x12f3), then does the same for the second signature against slot 2 (0x1305-0x1320), then calls the store (0x97b6cb91) and transfers a token to the caller. The setters 0x7ccbfe7c and 0xa717640b overwrite slots 1 and 2 (SSTORE at 0x0e3a and 0x0f76) and 0x1a82bd59 sets slot 3; each is guarded by the Ownable check (OwnableUnauthorizedAccount 0x118cdaa7 for any other caller). At the block only the constructor state is set: owner in slot 0, 0xdead in slot 7, 200 in slot 8. Rated LOW (exposure rubric): no key can sign at the block, and one known operator decides whether one can. The path is dormant at the block: a recovery that yields zero reverts, so two empty signer slots refuse every claim, and the store it calls first is empty too. The owner can set all three.

### Checks

- eth_getCode at block 26,700,000: 6,207 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd2d63724c69cd40d16ef6503a00a79702b3e2df0
- Routescan for 0x0eeb3852f67e6391454df07c7ebda9b30da444e3: verified, name HelloBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: its source is now verified, so the name and code fields follow it; the signer and store slots read at the block; LOW kept (exposure rubric, step 3).