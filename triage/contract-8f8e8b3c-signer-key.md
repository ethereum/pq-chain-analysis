---
id: contract-8f8e8b3c-signer-key
format: 2
title: "Loom-style gateway pays tokens out on one validator's forgeable signature"
status: candidate
severity: CRITICAL
justification: "One forged key withdraws the tokens the gateway holds; its code cannot change."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x620118ad98f2f2c02c823edf96555f8c6494c163"
value:
  usd: 46
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks a post-quantum validator signature and sign the tokens over to it."
evidence_level: bytecode
checks:
- id: "wsig"
  bytecode: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  has: "5b600160a060020a03811660009081526003602052604090205490915060ff161515610535576040805160e560020a62461bcd02815260206004820152602160248201527f4d657373616765206e6f74207369676e656420627920612076616c696461746f60448201"
  says: "withdrawERC20 requires the recovered address to be set in the validator mapping (slot 3), else reverts"
  for:
  - what
  - evidence-1
  - justification
- id: "wpay"
  bytecode: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  has: "7fa9059cbb00000000000000000000000000000000000000000000000000000000815233"
  says: "after the check, withdrawERC20 calls the token's transfer to the caller"
  for:
  - what
  - evidence-1
- id: "ecall"
  bytecode: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  has: "60019360a0808501949193601f19840193928390039091019190865af1"
  says: "the withdrawal signature is recovered by calling precompile 1 with all remaining gas"
  for:
  - what
  - evidence-1
  - action
- id: "thr"
  bytecode: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  has: "60045460055460ff610100830481169216028115156112c457fe5b04885110151515"
  says: "a validator change needs at least numValidators (slot 5) times the two threshold bytes of slot 4 signatures"
  for:
  - evidence-2
- id: "each"
  bytecode: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  has: "82600160a060020a031681600160a060020a03161180156114c05750600160a060020a03811660009081526003602052604090205460ff165b151561"
  says: "each signature of a validator change must recover, in ascending order, to an address set in the validator mapping"
  for:
  - evidence-2
  - justification
- id: "nvalid"
  call: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  fn: "numValidators()(uint256)"
  is: "1"
  says: "the gateway has one validator"
  for:
  - what
  - evidence-2
- id: "vslot"
  storage: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  slot: "0xbe53b25f8adc1be288f3aa8d92594aa4ebd57f760e4b0a4a102f2ac784b7c210"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "0x8efd82f00b86702186d7ce5849de1d565ad2ec75 is set in the validator mapping (slot 3)"
  for:
  - evidence-2
- id: "bnb"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"]
  is: "100000000000000000"
  says: "the gateway holds 0.1 BNB"
  for:
  - evidence-3
- id: "bnb-noret"
  call: "0xb8c77482e45f1f44de1745f52c74426c631bdd52"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"
  is: "0x"
  says: "BNB's transfer, called by the gateway, succeeds but returns no data"
  for:
  - evidence-3
- id: "held-a4e8"
  call: "0xa4e8c3ec456107ea67d3075bf9e3df3a75823db0"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8f8e8b3c4de76a31971fe6a87297d8f703be8570"]
  says: "the gateway holds 378 LOOM"
  is: 378238784441298126377
  for:
  - what
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-8f8e8b3c-rotate-signer-before-migrating
---

## What happens

This gateway holds tokens users deposited for another chain. It pays a withdrawal that its one validator signed with ECDSA. A quantum attacker who derives that key can withdraw them, 378 LOOM today.

## Evidence

- [The code](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570#code) recovers a withdrawal's signature with ecrecover and refuses a signer that isn't a validator.
- The gateway lists [one validator](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570), and changing it needs that validator's signature.
- It holds [378 LOOM](https://etherscan.io/address/0x8f8e8b3c4de76a31971fe6a87297d8f703be8570); its 0.1 BNB can't leave this way, since BNB's transfer returns no value.

## Reviewer notes

### Mechanism

Unverified. withdrawERC20 hashes the caller, its nonce, the gateway and the amount, recovers a 66-byte signature, requires the validator mapping and transfers to the caller. addValidator and removeValidator need the validators' votes. The contract isn't a proxy. Rated CRITICAL (exposure rubric, steps 2 and 4): nobody can change the check, users leave only on these signatures, and nothing shows that the signers still sign.

### Checks

- eth_getCode at block 26,700,000: 5,589 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x620118ad98f2f2c02c823edf96555f8c6494c163
- Sourcify and Etherscan for 0x8f8e8b3c4de76a31971fe6a87297d8f703be8570: not verified
- value at block 26,700,000: 0.00 ETH + 1 priced token = $46
- Ruled out: an owner path that replaces the validator.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
