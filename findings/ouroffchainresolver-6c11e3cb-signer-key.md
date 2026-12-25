---
id: ouroffchainresolver-6c11e3cb-signer-key
format: 2
title: "ENS resolver of gabhru.eth trusts answers signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged answer misdirects names it serves; the owner can replace the signer or the resolver."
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
impact: liveness
action: "Move the names to a resolver that keeps records on chain or checks a post-quantum signature."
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
related:
- ouroffchainresolver-6c11e3cb-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code) recovers the gateway's signature with ECDSA and reverts unless the address is a stored signer.
- [setSigner](https://etherscan.io/address/0x6c11e3cb958c84cfd339123a2b9c4196c755f777#code) lets the [owner](https://etherscan.io/address/0x926a19d7429f9ad47b2cb2b0e5c46a9e69f05a3e) replace a signer; the owner is live and can call it.

## Reviewer notes

### Mechanism

resolve (OurOffchainResolver.sol, lines 67-81) always reverts with OffchainLookup, sending the client to the stored gateway URL. The client then calls resolveWithProof (lines 87-95): SignatureVerifier.verify (SignatureVerifier.sol, lines 32-42) decodes (result, expires, sig), requires expires not to have passed, hashes 0x1900, address(this), expires, the request and the result, and recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover with all remaining gas. resolveWithProof then reverts unless the signers mapping marks the recovered address (line 93). Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time.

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
