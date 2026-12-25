---
id: contract-00000000f7e6-signer-quorum
format: 2
title: "Message bridge accepts messages on four of five guardian keys"
status: confirmed
severity: MEDIUM
justification: "Four forged guardian keys fake any message; the owner can install new guardians, not a new scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000f7e60051a19fa7de385bbb13101b2939#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2ec4719c42a81196be5055a5594a125f6b22a947"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the contracts that trust it to one that checks post-quantum guardian signatures."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  has: "6001888360400151845f015185602001516040515f815260200160405260405161067d9493929190611d61565b6020604051602081039080840390855afa15"
  says: "the signature check calls precompile 1 (ecrecover) with all remaining gas"
  for:
  - evidence-1
  - what
- id: "zero-init"
  bytecode: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  has: "6040515f8152602001604052"
  says: "the recovery's output buffer is set to zero before the call, so an empty answer reads as the zero address"
  for:
  - evidence-1
- id: "compare"
  bytecode: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  has: "5050506020604051035190505f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614806107525750865f01826060015160ff16815481106106fa576106f9611d25565b5b"
  says: "the recovered address must be non-zero and equal the stored guardian at the signature's index, otherwise the call reverts"
  for:
  - evidence-1
  - what
- id: "set"
  call: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  data: "0xfb3ac7a10000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000050000000000000000000000008db547a839181a80a273678f7a5e0778adefdb50000000000000000000000000e9dd5fc36e611eeb089aa7984d09183b64133121000000000000000000000000aa0dd7155cf107d6cb90fe7b27b9e39e8133170000000000000000000000000058e39035071c1abc5da13ebc3f168e32f8c12bf400000000000000000000000030399b02734f99d57b4f52e43c0891b48d8a2e03"
  says: "guardian set 0 holds five addresses and never expires"
  for:
  - evidence-2
- id: "owner-only"
  bytecode: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  has: "610d81610f26565b73ffffffffffffffffffffffffffffffffffffffff16610d9f610959565b73ffffffffffffffffffffffffffffffffffffffff1614610dfe57610dc2610f26565b6040517f118cdaa7000000000000000000000000000000000000000000000000000000008152600401610df591906115de565b60405180910390fd5b"
  says: "the owner-only check (Ownable) compares the caller with owner() and reverts with OwnableUnauthorizedAccount; updateGuardianSet runs it first"
  for:
  - evidence-2
  - justification
  - action
- id: "sel-verify"
  selector: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  fn: "parseAndVerifyVAA(bytes)"
  says: "the contract has a function that verifies signed messages"
  for:
  - what
- id: "quorum"
  call: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  data: "0xf8ce560a0000000000000000000000000000000000000000000000000000000000000005"
  is: "0x0000000000000000000000000000000000000000000000000000000000000004"
  says: "quorum for five guardians is four"
  for:
  - what
- id: "owner"
  call: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  fn: "owner()(address)"
  is: "0x2eC4719C42A81196be5055a5594a125F6b22a947"
  says: "the owner is an account"
  for:
  - justification
  - action
- id: "sel-update"
  selector: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  fn: "updateGuardianSet(address[])"
  says: "the contract has a function that installs a new guardian set"
  for:
  - notes
  - justification
  - evidence-2
- id: "quorum-check"
  bytecode: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  has: "905080856020015151101561056d57846020015151816040517f2694e19e000000000000000000000000000000000000000000000000000000008152600401610564929190611cfe565b60405180910390fd5b"
  says: "the number of signatures must reach quorum(guardian count), otherwise the call reverts"
  for:
  - notes
  - justification
  - evidence-2
- id: "owner-eoa"
  code: "0x2ec4719c42a81196be5055a5594a125f6b22a947"
  is: "empty"
  says: "the owner holds no code: it is a key, which sent transactions (21 so far)"
  for:
  - notes
  - justification
  - evidence-2
- id: "owner-nonce"
  nonce: "0x2ec4719c42a81196be5055a5594a125f6b22a947"
  says: "the owner has sent 21 transactions"
  for:
  - notes
  - justification
  - evidence-2
  min: 21
- id: "init-tx"
  tx: "0x1ed118589d6b07341da8385a757aa58b23979cbb1fe17c659e278522e440900a"
  to: "0x00000000f7e60051a19fa7de385bbb13101b2939"
  ok: true
  says: "the owner called initialize with the five guardian keys"
  for:
  - notes
  - justification
  - evidence-2
- id: "g1"
  code: "0x8db547a839181a80a273678f7a5e0778adefdb50"
  is: "empty"
  says: "guardian 1 holds no code at the block"
  for:
  - notes
  - justification
  - evidence-2
- id: "g2"
  code: "0xe9dd5fc36e611eeb089aa7984d09183b64133121"
  is: "empty"
  says: "guardian 2 holds no code at the block"
  for:
  - notes
  - justification
  - evidence-2
- id: "g3"
  code: "0xaa0dd7155cf107d6cb90fe7b27b9e39e81331700"
  is: "empty"
  says: "guardian 3 holds no code at the block"
  for:
  - notes
  - justification
  - evidence-2
- id: "g4"
  code: "0x58e39035071c1abc5da13ebc3f168e32f8c12bf4"
  is: "empty"
  says: "guardian 4 holds no code at the block"
  for:
  - notes
  - justification
  - evidence-2
- id: "g5"
  code: "0x30399b02734f99d57b4f52e43c0891b48d8a2e03"
  is: "empty"
  says: "guardian 5 holds no code at the block"
  for:
  - notes
  - justification
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: 4-of-5 guardian keys, set never expires, owner key installs new sets only; MEDIUM per step 3."
  claims: "be9ed6d6addb047c16a40954821c5ddcb953032dbf19a329e9b7e4110cb9d568"
related:
- contract-00000000-rotate-signer-before-migrating
---

## What happens

This contract accepts a message from another chain when four of its five guardians have signed it with ECDSA. A quantum attacker who derives four keys can fake a message to every contract that trusts it.

## Evidence

- [Contract code](https://etherscan.io/address/0x00000000f7e60051a19fa7de385bbb13101b2939#code) recovers each signature with ecrecover and reverts unless it matches the guardian stored for that index.
- The [guardian set](https://etherscan.io/address/0x00000000f7e60051a19fa7de385bbb13101b2939) has five keys, and only the owner can replace it.

## Reviewer notes

### Mechanism

The code is unverified; read from bytecode. parseAndVerifyVAA parses the message, loads the guardian set named by its index, requires at least quorum(set size) signatures, then for each signature calls precompile 1 (ecrecover) and requires the result to be non-zero and equal to the guardian stored at the signature's index, else it reverts. updateGuardianSet(address[]) is onlyOwner, installs the new set and gives the old one a one-day grace period; the owner is a key with 21 transactions. Rated MEDIUM (exposure rubric, step 3): the contracts that trust it have to switch to a new one. At the block guardian set 0 holds five key accounts without code and never expires; the owner, a key account that has sent 21 transactions, installed them with initialize.

### Checks

- eth_getCode at block 26,700,000: 8,870 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x2ec4719c42a81196be5055a5594a125f6b22a947
- Sourcify and Etherscan for 0x00000000f7e60051a19fa7de385bbb13101b2939: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the guardian set, the quorum, the guardian accounts and the owner read at the block; MEDIUM kept (exposure rubric, step 3: guardians can only be other keys, so readers switch to a new contract).