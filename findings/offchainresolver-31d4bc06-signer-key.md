---
id: offchainresolver-31d4bc06-signer-key
format: 2
title: "exe.ai's ENS resolver trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; no function here can bring a post-quantum check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x31d4bc0685844232aae3507180b729620a98cb25"
  name: "OffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x31d4bc0685844232aae3507180b729620a98cb25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and point no name at this one."
evidence_level: source
checks:
- id: "check"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/OffchainResolver.sol"
  lines: [57, 61]
  has: "signers[signer]"
  says: "resolveWithProof requires the recovered signer to be in the signers set"
  for:
  - evidence-1
  - what
- id: "ctor"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/OffchainResolver.sol"
  lines: [23, 27]
  has: "signers[_signers[i]] = true;"
  says: "the signers set is written in the constructor"
  for:
  - evidence-1
  - justification
  - action
- id: "recover"
  source: "0x31d4bc0685844232aae3507180b729620a98cb25"
  file: "contracts/SignatureVerifier.sol"
  line: 29
  has: "ECDSA.recover("
  says: "the signer is recovered with ECDSA"
  for:
  - what
- id: "url"
  call: "0x31d4bc0685844232aae3507180b729620a98cb25"
  fn: "url()(string)"
  is: "https://www.exe.ai/api/ens/lookup/{sender}/{data}.json"
  says: "the resolver sends lookups to this gateway"
  for:
  - what
- id: "is-signer"
  call: "0x31d4bc0685844232aae3507180b729620a98cb25"
  fn: "signers(address)(bool)"
  args: ["0x80f3c988b995cbfeeb2ce3d551acca592d76aafe"]
  is: "true"
  says: "0x80f3c988 is in the signer set at the block"
  for:
  - what
- id: "newsigners"
  logs: "0x31d4bc0685844232aae3507180b729620a98cb25"
  topic: "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7"
  from: 24646563
  to: 24646563
  has: "80f3c988b995cbfeeb2ce3d551acca592d76aafe"
  says: "the deployment's NewSigners event names 0x80f3c988 as the signer"
  for:
  - notes
  - justification
- id: "n-is-signer"
  call: "0x31d4bc0685844232aae3507180b729620a98cb25"
  fn: "signers(address)(bool)"
  args: ["0x80f3c988b995cbfeeb2ce3d551acca592d76aafe"]
  is: "true"
  says: "0x80f3c988 is in the signer set at the block"
  for:
  - notes
  - justification
- id: "signer-code"
  code: "0x80f3c988b995cbfeeb2ce3d551acca592d76aafe"
  is: "empty"
  says: "the signer is a plain account"
  for:
  - notes
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signers is written only in the constructor; NewSigners at deployment names 0x80f3c988, still a codeless signer at the block"
  claims: "5dd1a429d72561dd0c0ce223299a35a491cff8ce55e418e57775137b92bc657e"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; no known name uses it, so MEDIUM by design (the census session's #2876 ruling, 2026-12-27)."
  claims: "fabda29df7189b5ac6ac363921d760bacd28d4948c95cd9b90cb64a97a6149e0"
related:
- offchainresolver-31d4bc06-fixed-signer
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x31d4bc0685844232aae3507180b729620a98cb25#code) accepts a gateway answer only from a signer the constructor stored.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol 41-52) reverts with OffchainLookup pointing clients to the gateway URL. resolveWithProof (57-63) calls SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover over the request and result hash (SignatureVerifier.sol 94-102) and then requires signers[signer]. The signers mapping is written only in the constructor (23-29); the contract has no setter, owner or upgrade path. Rated MEDIUM (exposure rubric): the signer list is fixed at deployment, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. No name we know of uses it at the block (the registry's NewResolver logs in blocks 9,380,000 to 26,700,000, Xatu), so it is rated by design: the fix belongs to whoever points a name at it. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are each answer's expiry and the signer set, whose one key, named at deployment, has no code.

### Checks

- eth_getCode at block 26,700,000: 6,642 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x31d4bc0685844232aae3507180b729620a98cb25: verified, name OffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer set read at the block; LOW kept (exposure rubric, step 3: the check guards only name lookups, and each name owner can point the name elsewhere).
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
