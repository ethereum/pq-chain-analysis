---
id: ouroffchainresolver-6c11e3cb-signer-key
format: 2
title: "ENS resolver of gabhru.eth trusts answers signed with one ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A false answer sends a name's payments to an attacker; the fix is a new resolver, which each name's owner must pick."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  name: "OurOffchainResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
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
  source: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  file: "src/SignatureVerifier.sol"
  line: 41
  has: "signer = ECDSA.recover(hash, sig);"
  says: "the gateway's answer is recovered with OpenZeppelin ECDSA"
  for:
  - evidence-1
  - what
- id: "cmp"
  source: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  file: "src/OurOffchainResolver.sol"
  lines: [92, 94]
  has: "if (!signers[signer]) revert UnauthorisedSigner(signer);"
  says: "resolveWithProof reverts unless the recovered address is marked in the signers mapping"
  for:
  - evidence-1
  - what
- id: "rotate"
  source: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  file: "src/OurOffchainResolver.sol"
  lines: [50, 54]
  has: "function setSigner(address signer, bool authorized) external onlyOwner {"
  says: "setSigner marks or unmarks a signer; only the owner can call it"
  for:
  - evidence-2
- id: "owner"
  call: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  fn: "owner()(address)"
  is: "0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
  says: "the owner is 0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
  for:
  - evidence-2
  - justification
  - action
- id: "set-by-owner"
  call: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  data: "0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001"
  from: "0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
  is: "0x"
  says: "a setSigner call from the owner succeeds"
  for:
  - evidence-2
  - justification
  - action
- id: "set-by-other"
  call: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  data: "0x31cb610500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7bdb0e98f7a9a51665cd6e180a33ed797aa1b9ce"
  reverts_with: "0x118cdaa7"
  says: "the same setSigner call from another account reverts with OwnableUnauthorizedAccount"
  for:
  - evidence-2
- id: "lookup"
  source: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  file: "src/OurOffchainResolver.sol"
  lines: [67, 81]
  has: "revert OffchainLookup("
  says: "resolve always reverts with OffchainLookup, sending the client to the gateway"
  for:
  - what
- id: "ens"
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: "resolver(bytes32)(address)"
  args: ["0xf84f7430dd93b6e0f17b948c5d022fe48a33be365d0fca0a8ede3a7b893da1b6"]
  is: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  says: "the ENS registry names this address as gabhru.eth's resolver"
  for:
  - what
- id: name-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0xf84f7430dd93b6e0f17b948c5d022fe48a33be365d0fca0a8ede3a7b893da1b6"]
  is: "0x6c11e3cb958c84cfd339123a2b9c4196c755f777"
  says: "the ENS registry names this contract the resolver of gabhru.eth"
  for: [evidence-3, action, justification, notes, what]
- id: name-owner
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: owner(bytes32)(address)
  args: ["0xf84f7430dd93b6e0f17b948c5d022fe48a33be365d0fca0a8ede3a7b893da1b6"]
  is: "0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e"
  says: "the owner of gabhru.eth in the ENS registry is 0x926a19d7"
  for: [evidence-3, action, justification, notes]
- id: move-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f0b046424fe82c82d846261fc1d287580de2ee89/gateway-resolvers/run.log
  says: "on a fork the owner pointed the name at a new resolver, and no other account could"
  for: [evidence-3, action, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof recovers with ECDSA (SignatureVerifier.sol 41) and needs a marked signer (92-94); ENS names it gabhru.eth's resolver; setSigner is the owner's"
  claims: "7944f7caaf1f7a3c4a8bc38d8564f12053184a0f02451681cb36999c2289f138"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,700,000; answers are ECDSA-only; One name uses it, with one owner in all: up to ten owners decide the fix, so MEDIUM (the census session's #2876 ruling)."
  claims: "8a6937d6ad2aa83ca7c5c4b5f500338e3a7f066ab7a9857005fae37200b98fcd"
related:
- ouroffchainresolver-6c11e3cb-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key and gets a wallet to take a false answer sends the payment meant for the name to their own address.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code) recovers the gateway's signature with ECDSA and reverts unless the address is a stored signer.
- [setSigner](https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code) lets the [owner](https://etherscan.io/address/0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e) replace a signer; the owner is live and can call it.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of gabhru.eth. Its [owner](https://etherscan.io/address/0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e), a key-held account, can pick another.

## Reviewer notes

### Mechanism

resolve (OurOffchainResolver.sol, lines 67-81) always reverts with OffchainLookup, sending the client to the stored gateway URL. The client then calls resolveWithProof (lines 87-95): SignatureVerifier.verify (SignatureVerifier.sol, lines 32-42) decodes (result, expires, sig), requires expires not to have passed, hashes 0x1900, address(this), expires, the request and the result, and recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover with all remaining gas. resolveWithProof then reverts unless the signers mapping marks the recovered address (line 93). Rated MEDIUM (exposure rubric): the owner can list other signers, but every answer is recovered as plain ECDSA, so no function here brings a post-quantum check. The fix is a new resolver. One name uses it at the block, with one owner in all, so up to ten owners decide the fix: MEDIUM (the owner's census session, #2876, 2026-12-27). The names come from the registry's NewResolver logs in blocks 9,380,000 to 26,700,000 (Xatu). The owner of gabhru.eth, a key-held account, 0x926a19d7, sets its ENS record. On a fork that owner named a new resolver and any other account was refused. Not shown on chain: the attacker must deliver the false answer to the wallet that asks.

### Checks

- eth_getCode at block 26,700,000: 4,416 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e
- Sourcify for 0x6c11e3cb958c84cfd339123a2b9c4196c755f777: verified, name OurOffchainResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
- 2026-12-27: LOW to MEDIUM for #2876 (the owner's census session, 2026-12-27: the fix is each name's owner choosing a new resolver, counted per resolver); impact funds-loss, as the payment follows the answer.
