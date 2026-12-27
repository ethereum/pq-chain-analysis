---
id: somaresolver-10adccea-signer-key
format: 2
title: "ENS resolver of somatech.eth trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  name: "SomaResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10adcceac26546aa44d0d9912abf554b51b6a1c9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7fa70944eb2e093ce8199ae617d68cd910e0854b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a resolver that checks post-quantum signatures, and have each name's owner point its ENS record at it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  file: "src/SomaResolver.sol"
  line: 152
  has: "address recovered = ECDSA.recover(digest, sig);"
  says: "the gateway's answer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "cmp"
  source: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  file: "src/SomaResolver.sol"
  line: 153
  has: "if (!signers[recovered]) revert InvalidSigner();"
  says: "resolveWithProof reverts with InvalidSigner unless the recovered address is in the stored signer set"
  for:
  - evidence-1
  - what
- id: "sim-lookup"
  call: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  data: "0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000e08736f6d6174656368036574680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243b3b57dec2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b00000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x556f183000000000000000000000000010adcceac26546aa44d0d9912abf554b51b6a1c9"
  says: "resolve for somatech.eth reverts with OffchainLookup, sending the client to the gateway"
  for:
  - what
- id: "ens-owner"
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: "owner(bytes32)(address)"
  args: ["0xc2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b"]
  is: "0x7fa70944eb2e093ce8199ae617d68cd910e0854b"
  says: "the resolver's owner also owns somatech.eth in the ENS registry"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  fn: "owner()(address)"
  is: "0x7fa70944eb2e093ce8199ae617d68cd910e0854b"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "owner-code"
  code: "0x7fa70944eb2e093ce8199ae617d68cd910e0854b"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the owner is a key-held account with an EIP-7702 delegation, not real code"
  for:
  - notes
  - justification
- id: "owner-nonce"
  nonce: "0x7fa70944eb2e093ce8199ae617d68cd910e0854b"
  is: "53"
  says: "the owner has sent 53 transactions"
  for:
  - notes
  - justification
- id: "signer-set"
  logs: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  topic: "0x47d1c22a25bb3a5d4e481b9b1e6944c2eade3181a0a20b495ed61d35b5323f24"
  from: 25219870
  to: 25219870
  has: "e425b747a1174acbd38440cfd9746e785d712803"
  says: "the deployment added 0xe425…2803 as a signer"
  for:
  - notes
  - justification
- id: "signer"
  call: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  fn: "signers(address)(bool)"
  args: ["0xe425b747a1174acbd38440cfd9746e785d712803"]
  is: true
  says: "0xe425…2803 is a signer at the block"
  for:
  - notes
  - justification
- id: "signer-eoa"
  code: "0xe425b747a1174acbd38440cfd9746e785d712803"
  is: "empty"
  says: "that signer's account has no code"
  for:
  - notes
  - justification
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xc2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b"]
  is: "0x10adcceac26546aa44d0d9912abf554b51b6a1c9"
  says: "the ENS registry names this contract the resolver of somatech.eth"
  for: [evidence-2, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xc2cb2567fd4db813870861e1b329177430a2ec3f42c9b3b61e54db80c24ca05b"]
  is: "0x7fa70944eb2e093ce8199ae617d68cd910e0854b"
  says: "the owner of somatech.eth in the ENS registry is 0x7fa70944"
  for: [evidence-2, action, justification, notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-2, action, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered signer the contract stores; a codeless signer and the key that replaces it read at the block"
  claims: "43fd4586ba15368c52720026788c1927f10eb6b386530f38de37d47bd75cdaf7"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "9117f6c4d25ca6271bde23e0d1ef8f401e8b748c9e1d2ff26e31079ba174a39f"
related:
- somaresolver-10adccea-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x10adcceac26546aa44d0d9912abf554b51b6a1c9#code) recovers the gateway's signature with ECDSA and reverts unless it is a stored signer.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of somatech.eth. Its [owner](https://etherscan.io/address/0x7fa70944eb2e093ce8199ae617d68cd910e0854b), a key-held account, can pick another.

## Reviewer notes

### Mechanism

resolve (SomaResolver.sol, lines 113-131) always reverts with OffchainLookup, sending the client to the stored gateway URL (https://ccip.somatechnology.com.br/{sender}/{data}.json). The client then calls resolveWithProof (lines 141-156): it checks expiry, hashes 0x1900, this address, expires and the request and result (lines 159-174), recovers the signer with OpenZeppelin 5.6 ECDSA.recover, which calls ecrecover with all remaining gas, and reverts with InvalidSigner unless the signers mapping marks that address. addSigner and removeSigner (lines 79-88, onlyOwner) change the set; renounceOwnership is disabled (lines 71-73). The ENS registry names this address the resolver of somatech.eth, whose registration runs past the block. Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of somatech.eth, a key-held account, 0x7fa70944, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks. The path is live at the block: its only guards are the answer expiry and the signer set, which holds a key without code, and the owner key that edits it has sent transactions.

### Checks

- eth_getCode at block 26,700,000: 4,572 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x7fa70944eb2e093ce8199ae617d68cd910e0854b
- Sourcify for 0x10adcceac26546aa44d0d9912abf554b51b6a1c9: verified, name SomaResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer set and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
