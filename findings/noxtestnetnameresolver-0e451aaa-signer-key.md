---
id: noxtestnetnameresolver-0e451aaa-signer-key
format: 2
title: "Resolver of the test name test.nox.eth trusts answers signed with one ECDSA key"
status: confirmed
severity: LOW
justification: "A forged answer misdirects names it serves; the admin can replace the signer or the resolver."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  name: "NoxTestnetNameResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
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
- id: "proof-recover"
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: "src/names/NoxTestnetNameResolver.sol"
  lines: [91, 92]
  has: "if (ECDSA.recover(responseDigest(expires, extraData, result), sig) != signer) {"
  says: "a CCIP-read proof must carry the stored signer's signature over the response"
  for:
  - evidence-1
  - what
- id: "signer-set"
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: "src/names/NoxTestnetNameResolver.sol"
  lines: [59, 61]
  has: "function setSigner(address signer_) external onlyAdmin {"
  says: "the admin rotates the gateway signer"
  for:
  - evidence-2
  - justification
  - action
- id: "admin"
  call: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  fn: "admin()(address)"
  is: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
  says: "the admin that can set another signer"
  for:
  - evidence-2
  - justification
  - action
- id: "ens-resolver"
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: "resolver(bytes32)(address)"
  args: ["0x890bdde714cfe67bff99ce5f2236dc4bcaaa0f748aba46fa3fa3d3af04af2bce"]
  is: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  says: "the ENS registry names this contract the resolver of test.nox.eth (that namehash), so it is in use"
  for:
  - what
- id: "signer"
  call: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  fn: "signer()(address)"
  is: "0xf979271dc2fc0e21915547c07cecc911cce0330a"
  says: "the stored gateway signer at the block"
  for:
  - what
- id: "admin-code"
  code: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
  is: "empty"
  says: "the admin's account has no code"
  for:
  - notes
  - justification
- id: "signer-code"
  code: "0xf979271dc2fc0e21915547c07cecc911cce0330a"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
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
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires an ECDSA-recovered signer the contract stores; a codeless signer and the key that replaces it read at the block"
  claims: "b3efae363a66ceeacebd8409506336ae31b4ba3830736d0e5401bbfd30ac2bc9"
related:
- noxtestnetnameresolver-0e451aaa-rotate-signer-before-migrating
---

## What happens

This contract answers ENS name lookups from an outside server and accepts an answer when a listed key has signed it with ECDSA. A quantum attacker who derives that key can make those names point to its own address. The contract holds no funds.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code) accepts a gateway answer only when its signature recovers to the stored signer.
- [setSigner](https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code) lets the admin, [0x782e…2cf4](https://etherscan.io/address/0x782ec159bc5b5c0f36a66802db68e3661d682cf4) set another signer.

## Reviewer notes

### Mechanism

resolve() reverts with an EIP-3668 offchain lookup; the client fetches the answer from the gateway and calls resolveWithProof, a view function, which decodes (result, expires, signature), checks the expiry, and requires OpenZeppelin ECDSA.recover over responseDigest (EIP-191 version 0: 0x1900 prefix, this address, expiry, request and result hashes; the scheme of ENS's offchain resolver) to return the stored signer. setSigner (onlyAdmin) rotates the key; setAdmin moves the admin role. Rated LOW (exposure rubric): the check guards only name lookups, nothing can be taken from the contract, and a name's owner can set another resolver at any time. The path is live at the block: its only guards are the answer expiry and the stored signer, a key without code; the admin that replaces it has no code.

### Checks

- eth_getCode at block 26,700,000: 3,684 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x782ec159bc5b5c0f36a66802db68e3661d682cf4
- Sourcify for 0x0e451aaa6c230bf4717bb746ad1cb56f19936613: verified, name NoxTestnetNameResolver
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the signer and the admin read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and the check guards only name lookups).