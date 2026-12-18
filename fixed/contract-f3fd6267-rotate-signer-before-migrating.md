---
id: contract-f3fd6267-rotate-signer-before-migrating
format: 2
title: Mint and redeem requests stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  code: bytecode
  code_url: https://etherscan.io/address/0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710#code
  proxy_of: '0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d'
  copies: 2
  family: 6ea572f9b4dd80774a44b9cedf61af07
  upgradeable: 'yes'
  admin: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: read-signer
  bytecode: '0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d'
  has: 7fbb7dec041b496148f6d6ee96ff3d907a72dbf0a86f48c78867bd8d63fd1adc0254
  says: the code loads the stored signer from its slot
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d'
  has: 1461113d57604051638baa579f
  says: the recovered address is compared with the signer and a mismatch reverts with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: set-store
  bytecode: '0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d'
  has: 60020180546001600160a01b0319166001600160a01b0392909216919091179055
  says: setSigner writes the new address into the signer slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-selector
  selector: '0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d'
  fn: setSigner(address)
  says: the implementation has setSigner
  for:
  - evidence-2
- id: not-owner
  call: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000002'
  says: setSigner reverts with OwnableUnauthorizedAccount for anyone but the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  fn: owner()(address)
  is: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: 211
  says: the owner key has sent 211 transactions
  for:
  - evidence-2
- id: owner-code
  code: '0xee7b429ea01f76102f053213463d4e95d5d24ae8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: signer-call
  call: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  fn: signer()(address)
  is: '0x20bb15690935b999efa3c8940b8f8c537d5ce3b8'
  says: the stored signer at the block
  for:
  - evidence-3
- id: signer-slot
  storage: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  slot: '0xbb7dec041b496148f6d6ee96ff3d907a72dbf0a86f48c78867bd8d63fd1adc02'
  is: '0x00000000000000000000000020bb15690935b999efa3c8940b8f8c537d5ce3b8'
  says: the slot the check reads holds the signer
  for:
  - evidence-3
  - what
- id: signer-code
  code: '0x20bb15690935b999efa3c8940b8f8c537d5ce3b8'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-3
- id: req-tx
  tx: '0xf4f9dd96fddfa4514fd6fa1d6b0199665d1e5d3476b048b78de750b30f6f3f10'
  to: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  ok: true
  says: a signed request to this address succeeded
  for:
  - evidence-3
- id: usde
  call: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  fn: usde()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: the contract points at the USDe token
  for:
  - what
- id: domain
  call: '0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f3fd6267266bf9b3e356bc5bda6bc05c0e213710000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000015457468656e614d696e7452656465656d50726f78790000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: its EIP-712 domain is named EthenaMintRedeemProxy
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f3fd6267, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy naming itself EthenaMintRedeemProxy (unverified implementation): mint and redeem requests need
    an ECDSA signature from one stored signer, compared directly (its own isValidSignature is the only ERC-1271
    code, never asked of the signer); the live owner can replace it with setSigner. PQ-17, INFORMATIONAL; a candidate
    on bytecode evidence, with project open. Kept; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation disassembly: stored signer vs ECDSA.recover, EQ else InvalidSignature at 0x1e89; owner-only setSigner, live EOA owner; paused() false and a signed request succeeded"
  claims: "734ea1f4a998a18be154ff23e6483a3e32c6363e3d5b4a257024e3ad71aaa772"
related: []
---

## What happens

Users submit USDe mint and redeem requests here; each needs an ECDSA signature from one signer key stored in the contract. If that key's account takes real code, new requests fail; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [code](https://etherscan.io/address/0xfd4ac72b3ad4546573c5945600a98f3e3ef2b47d#code) reads the stored signer, recovers the signature with ECDSA and reverts with InvalidSignature unless they match.
- [setSigner](https://etherscan.io/address/0xf3fd6267266bf9b3e356bc5bda6bc05c0e213710#code) replaces the key; only the owner can call it, and the owner is a key that has sent 211 transactions.
- [A request](https://etherscan.io/tx/0xf4f9dd96fddfa4514fd6fa1d6b0199665d1e5d3476b048b78de750b30f6f3f10) succeeded with a signature of the current signer, whose account has no code.

## Reviewer notes

### Mechanism

Unverified code, read from the implementation's bytecode. Both request functions (selectors 0x560c033f and 0x35b4c9ac) hash the request with EIP-712 and jump to one check at 0x1e0d: it loads the signer from namespaced slot 0xbb7d...dc02, calls OpenZeppelin ECDSA.recover (precompile 1 with all remaining gas, at 0x2f74), compares with EQ and reverts with InvalidSignature() (0x8baa579f) on a mismatch. setSigner (0x6c19e783) is onlyOwner, rejects the zero address, emits SignerChanged and writes slot base+2. The owner is an EOA with nonce 211 and also controls UUPS upgrades. The signed requests pull in the user's own call (the request's account field must equal msg.sender), and the deadline in the request must not have passed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e and the shifted magic 0x0b135d3f occur once each, as this contract's own isValidSignature (dispatcher at 0x12b, return value at 0x6a4), which looks up a stored request; the signer check at 0x1e0d makes no call to the signer.
- Ruled out: a fixed gas amount: the only recovery passes all remaining gas (GAS STATICCALL at 0x2f74), so the higher recovery price breaks nothing by itself.
- Ruled out: a signature checked again later: the signature is checked once, when the user submits the request in the same call; an unsubmitted quote that fails leaves the user's funds with the user.
- Ruled out: an unset or dead key: signer() returns 0x20bb...e3b8, an account without code, and the owner is a live EOA.
- Ruled out: the other copy of this code (the family has 2 addresses) is not named in the dossier and is not judged here.

### Questions

- Who runs this contract and holds the signer key 0x20bb15690935b999efa3c8940b8f8c537d5ce3b8? Its EIP-712 domain names it EthenaMintRedeemProxy and it points at USDe, but no verified source or team page ties it to Ethena.
- Does the contract hold users' funds between a request and its fill or refund? It held nothing at the block, so whose money is at stake is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
