---
id: noxtestnetnameresolver-0e451aaa-rotate-signer-before-migrating
format: 2
title: "Nox test-name resolutions fail when the gateway signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the gateway signer's account takes real code; the admin can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  name: "NoxTestnetNameResolver"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code
  proxy_of:
  copies: 1
  family: "0x49d1518b376c0da34035dddd236ee4bd8918ccc97725a1ecc7c1527b17087b94"
  upgradeable: "no"
  admin: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The admin sets another gateway signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: proof-recover
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: src/names/NoxTestnetNameResolver.sol
  lines: [91, 92]
  has: "if (ECDSA.recover(responseDigest(expires, extraData, result), sig) != signer) {"
  says: a CCIP-read proof must carry the stored signer's signature over the response
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1]
- id: no-1271-legacy
  bytecode: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [evidence-1]
- id: signer-set
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: src/names/NoxTestnetNameResolver.sol
  lines: [59, 61]
  has: "function setSigner(address signer_) external onlyAdmin {"
  says: the admin rotates the gateway signer
  for: [justification, action, evidence-2]
- id: admin
  call: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  fn: admin()(address)
  is: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
  says: the admin that can set another signer
  for: [justification, action, evidence-2]
- id: admin-code
  code: "0x782ec159bc5b5c0f36a66802db68e3661d682cf4"
  is: empty
  says: the admin's account has no code
  for: [evidence-2]
- id: signer
  call: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  fn: signer()(address)
  is: "0xf979271dc2fc0e21915547c07cecc911cce0330a"
  says: the stored gateway signer at the block
  for: [what, action, evidence-3]
- id: signer-code
  code: "0xf979271dc2fc0e21915547c07cecc911cce0330a"
  is: empty
  says: "the signer's account has no code: an ECDSA key controls it"
  for: [action, evidence-3]
- id: ens-resolver
  call: "0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e"
  fn: resolver(bytes32)(address)
  args: ["0x890bdde714cfe67bff99ce5f2236dc4bcaaa0f748aba46fa3fa3d3af04af2bce"]
  is: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  says: the ENS registry names this contract the resolver of test.nox.eth (that namehash), so it is in use
  for: [what, evidence-3]
- id: testnet-aid
  source: "0x0e451aaa6c230bf4717bb746ad1cb56f19936613"
  file: src/names/NoxTestnetNameResolver.sol
  lines: [8, 9]
  has: "Testnet aid, not part of the protocol: the ENS resolver of a mainnet"
  says: the source describes it as the resolver of a mainnet test name whose names live on a testnet
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires OZ ECDSA.recover == stored signer (NoxTestnetNameResolver.sol:91, no 1271); admin EOA rotates via setSigner; ENS names it resolver of test.nox.eth"
  claims: "91762651d491d873e4bb377b112d16c274cccd4b234a994c3243f3e5c0eee119"
related: []
---

## What happens

This contract is the ENS resolver of test.nox.eth, a test name. It accepts a gateway's answer only with a signature from its stored signer. If that signer's account takes real code, the signature no longer recovers and names under it stop resolving until the admin sets another signer.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code) accepts a gateway answer only when its signature recovers to the stored signer; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0e451aaa6c230bf4717bb746ad1cb56f19936613#code) lets the admin, [0x782e…2cf4](https://etherscan.io/address/0x782ec159bc5b5c0f36a66802db68e3661d682cf4), an account without code, set another signer.
- The [ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e) names this contract the resolver of test.nox.eth; the signer, [0xf979…330a](https://etherscan.io/address/0xf979271dc2fc0e21915547c07cecc911cce0330a), is an account without code.

## Reviewer notes

### Mechanism

resolve() reverts with an EIP-3668 offchain lookup; the client fetches the answer from the gateway and calls resolveWithProof, a view function, which decodes (result, expires, signature), checks the expiry, and requires OpenZeppelin ECDSA.recover over responseDigest (EIP-191 version 0: 0x1900 prefix, this address, expiry, request and result hashes; the scheme of ENS's offchain resolver) to return the stored signer. setSigner (onlyAdmin) rotates the key; setAdmin moves the admin role. Under EIP-8151 a gateway signer whose account has real code is not recovered, and every proof reverts BadSigner until rotation; an EIP-7702 delegation still recovers. Nothing holds or moves value here; what stops is resolution of names under test.nox.eth.

### Checks

- Block 26,590,000: signer() is 0xf979…330a, no code, nonce 0 (never sent a transaction; presumed live). admin() is 0x782e…2cf4, no code, nonce 1. The ENS registry's resolver for namehash(test.nox.eth) is this contract; nox.eth itself has another resolver (0xf291…ac15).
- No guard besides the expiry of each answer: no pause, no switch.
- Ruled out: an upgrade path. Not a proxy; the verified source has no delegatecall and writes signer only in the constructor and setSigner.
- Ruled out: ERC-1271; neither isValidSignature selector is in the code.
- Row 376 of the post-snapshot rows (#465 scan, #527 file, task #535), family `49d1518b`, 1 address of the sweep runs this code.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): stated that it is the in-use resolver of the test name test.nox.eth (ENS registry check), corrected the digest from "EIP-712 style" to EIP-191 version 0, added signer, admin and ERC-1271 checks and two Evidence bullets; title narrowed to test names.
