---
id: safe-1313a1fe-wallet-owner-keys
format: 2
title: "A Safe whose ECDSA owner keys a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "2 of 3 owners move the funds, 2 of them ECDSA keys; the owners can swap them for post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  name: "Safe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 19933
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Add post-quantum signer contracts as owners and remove the ECDSA owner keys and the passkey owner."
evidence_level: source
primitive: ecrecover
checks:
- id: owners
  call: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  fn: "getOwners()(address[])"
  is: ["0x132b37e85fa9f8960d1c48d5d8c85e76c89af754", "0x619167fa5fc2352e64a43998691ad36b453548fb", "0x60583563d5879c2e59973e5718c7de2147971807"]
  says: "the Safe has 3 owner(s): 0x132b37e8, 0x619167fa, 0x60583563"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  fn: "getThreshold()(uint256)"
  is: "2"
  says: "a transaction needs 2 owner approval(s)"
  for: [what, justification]
- id: signer-1
  bytecode: "0x619167fa5fc2352e64a43998691ad36b453548fb"
  has: "0000000000000000000001000000000000000000000000000000000000000000"
  says: "owner 0x619167fa is a Safe WebAuthn signer proxy whose code fixes its verifiers word (0x00000000 only)"
  for: [what, evidence-2]
- id: verifier-first
  call: "0x0000000000000000000000000000000000000100"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the P-256 precompile at 0x100, which answers first, returns 1 for a valid P-256 signature at the block"
  for: [evidence-2, notes]
- id: signer-key
  call: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  fn: "getSigner(uint256,uint256,uint176)(address)"
  args: ["0x1b8e883f7ccec07a22896cf91cc2bd84f9f11f48c639a0f3ba207196016b036c", "0xd9d3eb74b04dc2f487f52359726e1b47d85142a35ca2357f1d929b2b484671d9", "0x0000000000000000000001000000000000000000000000000000000000000000"]
  is: "0x619167fa5fc2352e64a43998691ad36b453548fb"
  says: "the Safe signer factory derives this owner from that P-256 public key and the 0x100 precompile word"
  for: [what, evidence-2]
- id: p256-precompile-first
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/libraries/P256.sol"
  line: 156
  has: "success = verifySignatureAllowMalleability(IP256Verifier(precompileVerifier), message, r, s, x, y);"
  says: "the signer tries the precompile word first"
  for: [what, evidence-2]
- id: p256-fallback
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/libraries/P256.sol"
  line: 165
  has: "success = verifySignatureAllowMalleability(IP256Verifier(fallbackVerifier), message, r, s, x, y);"
  says: "and the fallback verifier when that fails"
  for: [what, evidence-2]
- id: webauthn
  source: "0x4e27b51350e6c2083ee19011120f50dafec5ca50"
  file: "contracts/SafeWebAuthnSignerSingleton.sol"
  line: 21
  has: "success = WebAuthn.verifySignature(message, signature, WebAuthn.USER_VERIFICATION, x, y, verifiers);"
  says: "the signer accepts a WebAuthn assertion checked as a P-256 signature against its stored key"
  for: [what, evidence-2]
- id: erc1271
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "the Safe asks a contract owner through isValidSignature, so a post-quantum signer contract can be an owner"
  for: [what, action, evidence-1]
- id: add-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 58
  has: "function addOwnerWithThreshold(address owner, uint256 _threshold) public authorized {"
  says: "the owners can add an owner and set the threshold"
  for: [justification, action, evidence-3]
- id: remove-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 78
  has: "function removeOwner(address prevOwner, address owner, uint256 _threshold) public authorized {"
  says: "and remove one"
  for: [justification, action, evidence-3]
- id: self-only
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "both run only as the Safe calling itself, which takes the owners' threshold"
  for: [justification, evidence-3]
- id: singleton
  storage: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "the proxy runs singleton 0x41675c09 (1.4.1)"
  for: [notes]
- id: modules
  call: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no transaction guard is set"
  for: [notes]
- id: ecrecover
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an EOA owner approves with a signature checked by ecrecover"
  for: [what, justification, evidence-3]
- id: eoa-1
  code: "0x132b37e85fa9f8960d1c48d5d8c85e76c89af754"
  is: "empty"
  says: "owner 0x132b37e8 has no code: an ECDSA key"
  for: [what, justification]
- id: eoa-2
  code: "0x60583563d5879c2e59973e5718c7de2147971807"
  is: "empty"
  says: "owner 0x60583563 has no code: an ECDSA key"
  for: [what, justification]
- id: paid-1
  tx: "0xd367423b0486e96a9be973d36d78c3c97426ef80230c175b3f88e337e8e14902"
  to: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  ok: true
  says: "0x132b37e8, an owner, paid in 13 ETH"
  for: [whose, notes]
- id: paid-2
  tx: "0x97ff8bc097327aeb0dba42c2c4d0fc7c24e86ba3f97727b17e31a8a9ddc94aec"
  to: "0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953"
  ok: true
  says: "0x45300136, no owner, paid in 0.44 ETH"
  for: [whose, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27920-bd92-773c-b9e2-2c0699a66576, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 owners at threshold 2, two of them accounts without code that approve through ecrecover and one the signer factory's proxy for a P-256 key and the 0x100 precompile word; the passkey alone moves nothing, so the card rests on the ECDSA owners as it says. The owners add and remove owners only through the Safe calling itself, so the fix is their own migration: MEDIUM. PQ-12 is the wallet-owner pattern and quantum-exposure its category. No other card covers this address."
  claims: "0784bcf63062c316bb8f53caea43015f28c1841f267c793c91e2c94270d9277a"
- who: "skylenet:T-01a2c9f8-2568-7686-b8d3-a18a7f0e29c5, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks re-run ok: 2-of-3 Safe (two plain keys and a P-256 passkey owner); owners paid 13.1 ETH and a service paid 0.44 ETH, backing the mixed whose."
  claims: "18e3527e79bbe8c98dfae1dde40c805981791820374c565a484691395107dbb8"
related: []
---

## What happens

This Safe runs a transaction once 2 of its 3 owners approve. 2 owners are ECDSA keys and one is a P-256 passkey signer. Forging 2 owner keys from their public keys moves everything it holds.

## Evidence

- The [Safe](https://etherscan.io/address/0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953) needs 2 of 3 owners; 2 are accounts without code and one is a passkey signer.
- Owner 0x619167fa is a [passkey signer](https://etherscan.io/address/0x4e27b51350e6c2083ee19011120f50dafec5ca50#code) checked as P-256; it uses the 0x100 precompile only.
- The [singleton](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) checks EOA owners with ecrecover and adds or removes owners only by the owners' threshold.

## Reviewer notes

### Mechanism

execTransaction runs once 2 owner approvals check out. An EOA owner's approval is recovered with ecrecover; a contract owner is asked through isValidSignature (Safe.sol 315). Passkey owner(s) 0x619167fa5fc2352e64a43998691ad36b453548fb are Safe WebAuthn signer proxies: each fixes its key x, y and a verifiers word in its code and checks a WebAuthn assertion as a P-256 signature (SafeWebAuthnSignerSingleton 21; P256.sol 153-165). It calls the P-256 precompile at 0x100 only. A quantum attacker who derives a key from its stored public key signs as that owner. addOwnerWithThreshold and removeOwner run only as the Safe calling itself, so the owners can add a post-quantum signer contract and drop the old owners: MEDIUM, the owners migrating. The passkey owner 0x619167fa5fc2352e64a43998691ad36b453548fb alone moves nothing: the threshold also needs ECDSA owners, so the card rests on the ECDSA owner set (whatever its threshold), and the passkey is named here.

### Checks

- The passkey signers and their verifiers words come from the signer factory's Created logs (an explorer lead) and are read here from each signer's code.
- The Safe Transaction Service lists the Safes these signers own, a lead; owners and threshold are read here on chain.
- eth_getCode at block 26,620,000: 171 bytes
- Safe proxy: slot 0 at block 26,620,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0x1313a1fe71cd60f9dba1fe412d1e6ccab6a3d953: verified, name GnosisSafeProxy
- Sourcify/Blockscout/Routescan for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,620,000: 13.34 ETH + 0 priced tokens = $19,933
- Whose money: read from Etherscan's full lists up to block 26,620,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. Two owners paid in 13.1 ETH and took out 0.2. 0x45300136, a service that pays the public, paid in 0.44 ETH, 3% of what the Safe holds, and nothing shows whose that is. So part is the owners' own and part isn't shown to be.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: judgment written for #2726; proposed MEDIUM.
- 2026-12-31: whose users to mixed, from the first reading of who paid in (#6921).
