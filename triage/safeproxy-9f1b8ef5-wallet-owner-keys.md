---
id: safeproxy-9f1b8ef5-wallet-owner-keys
format: 2
title: "A Safe whose ECDSA owner keys a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "3 of 5 owners move the funds, 4 of them ECDSA keys; the owners can swap them for post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-13
block: 26620000
contract:
  address: "0x9f1b8ef5b87e96585640be814b9abd18bb34ec19"
  name: "SafeProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9f1b8ef5b87e96585640be814b9abd18bb34ec19#code
  proxy_of: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 424427
  whose:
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
  call: "0x9f1b8ef5b87e96585640be814b9abd18bb34ec19"
  fn: "getOwners()(address[])"
  is: ["0xb6e3f570c22072f85f3fe63fe60ee0adb17f1978", "0xd78e316fc2f4e98655fbfc7e5234389c38e68a3b", "0x1871437064b889ec7db4e4a98e2d4d0cd9c2a397", "0x0f9365670e8094f2262b410c8d0f0e98bff0432f", "0x0bf38d124ac418a4c76ddd0e71372039a332325f"]
  says: "the Safe has 5 owner(s): 0xb6e3f570, 0xd78e316f, 0x18714370, 0x0f936567, 0x0bf38d12"
  for: [what, evidence-1, notes]
- id: threshold
  call: "0x9f1b8ef5b87e96585640be814b9abd18bb34ec19"
  fn: "getThreshold()(uint256)"
  is: "3"
  says: "a transaction needs 3 owner approval(s)"
  for: [what, justification]
- id: signer-1
  bytecode: "0xd78e316fc2f4e98655fbfc7e5234389c38e68a3b"
  has: "000000000000000000000100c2b78104907f722dabac4c69f826a522b2754de4"
  says: "owner 0xd78e316f is a Safe WebAuthn signer proxy whose code fixes its verifiers word (0x100 first, then 0xc2b78104)"
  for: [what, evidence-2]
- id: verifier-first
  call: "0x0000000000000000000000000000000000000100"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the P-256 precompile at 0x100, which answers first, returns 1 for a valid P-256 signature at the block"
  for: [evidence-2, notes]
- id: verifier-fallback
  call: "0xc2b78104907f722dabac4c69f826a522b2754de4"
  data: "0x29b4c99c132b69183d5ca437f1531783b3351d2da7360367ea77ce5b336242668f52155b9df37a9ab4b2f64923069396a1a4d7d982699538f2067d90b1f6e0cf7a086e4d464c4a7a7fb84b132d9b854244dce9b658dbb56c1b49595b431b88d4ab55d78c2d82699fa39bd96ad301d1ba1a0eacab9bcb3ae2d7661535aca2e57a93dfe6152fdd50a822ede74fad92e98418b59783540ea78df0099f46cf3f19b2"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "Daimo's P256Verifier, the fallback, also returns 1 for it"
  for: [notes]
- id: signer-key
  call: "0x1d31f259ee307358a26dfb23eb365939e8641195"
  fn: "getSigner(uint256,uint256,uint176)(address)"
  args: ["0xc9fc267a7c411f3575de13003a90ae42e5c09a3ed37733aa4ad7c1f7d8f4eaae", "0x4bff5074687c51a3231d613d595c89b9798395c17d55a513b1454871073e7c5b", "0x000000000000000000000100c2b78104907f722dabac4c69f826a522b2754de4"]
  is: "0xd78e316fc2f4e98655fbfc7e5234389c38e68a3b"
  says: "the Safe signer factory derives this owner from that P-256 public key and its two verifiers"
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
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 270
  has: "if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature) != EIP1271_MAGIC_VALUE) revertWithError(\"GS024\");"
  says: "the Safe asks a contract owner through isValidSignature, so a post-quantum signer contract can be an owner"
  for: [what, action, evidence-1]
- id: add-owner
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/base/OwnerManager.sol"
  line: 57
  has: "function addOwnerWithThreshold(address owner, uint256 _threshold) public override authorized {"
  says: "the owners can add an owner and set the threshold"
  for: [justification, action, evidence-3]
- id: remove-owner
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/base/OwnerManager.sol"
  line: 73
  has: "function removeOwner(address prevOwner, address owner, uint256 _threshold) public override authorized {"
  says: "and remove one"
  for: [justification, action, evidence-3]
- id: self-only
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/common/SelfAuthorized.sol"
  line: 12
  has: "if (msg.sender != address(this)) revertWithError(\"GS031\");"
  says: "both run only as the Safe calling itself, which takes the owners' threshold"
  for: [justification, evidence-3]
- id: singleton
  storage: "0x9f1b8ef5b87e96585640be814b9abd18bb34ec19"
  slot: "0x0"
  is: "0x000000000000000000000000ff51a5898e281db6dfc7855790607438df2ca44b"
  says: "the proxy runs singleton 0xff51a589 (1.5.0)"
  for: [notes, proxy_of]
- id: modules
  call: "0x9f1b8ef5b87e96585640be814b9abd18bb34ec19"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x9f1b8ef5b87e96585640be814b9abd18bb34ec19"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "no transaction guard is set"
  for: [notes]
- id: ecrecover
  source: "0xff51a5898e281db6dfc7855790607438df2ca44b"
  file: "contracts/Safe.sol"
  line: 336
  has: "currentOwner = ecrecover(dataHash, uint8(v), r, s);"
  says: "an EOA owner approves with a signature checked by ecrecover"
  for: [what, justification, evidence-3]
- id: eoa-1
  code: "0xb6e3f570c22072f85f3fe63fe60ee0adb17f1978"
  is: "empty"
  says: "owner 0xb6e3f570 has no code: an ECDSA key"
  for: [what, justification]
- id: eoa-2
  code: "0x1871437064b889ec7db4e4a98e2d4d0cd9c2a397"
  is: "empty"
  says: "owner 0x18714370 has no code: an ECDSA key"
  for: [what, justification]
- id: eoa-3
  code: "0x0f9365670e8094f2262b410c8d0f0e98bff0432f"
  is: "empty"
  says: "owner 0x0f936567 has no code: an ECDSA key"
  for: [what, justification]
- id: eoa-4
  code: "0x0bf38d124ac418a4c76ddd0e71372039a332325f"
  is: "empty"
  says: "owner 0x0bf38d12 has no code: an ECDSA key"
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 owners at threshold 3, four accounts without code approved through ecrecover and one the signer factory's proxy for a P-256 key with the 0x100 precompile first and Daimo's verifier as fallback; both verifiers answer 1 for the same valid signature. The owners add and remove owners only through the Safe calling itself, so the fix is their own migration: MEDIUM. PQ-12 is the wallet-owner pattern and quantum-exposure its category. No other card covers this address."
  claims: "a099b7bdd3bf496625fe3596bf86af7de74c98d2434fffa74de6c0ca3a54e767"
related: [p256verifier-c2b78104-p256-verifier]
---

## What happens

This Safe runs a transaction once 3 of its 5 owners approve. 4 owners are ECDSA keys and one is a P-256 passkey signer. Forging 3 owner keys from their public keys moves everything it holds.

## Evidence

- The [Safe](https://etherscan.io/address/0x9f1b8ef5b87e96585640be814b9abd18bb34ec19) needs 3 of 5 owners; 4 are accounts without code and one is a passkey signer.
- Owner 0xd78e316f is a [passkey signer](https://etherscan.io/address/0x4e27b51350e6c2083ee19011120f50dafec5ca50#code) checked as P-256; it tries the 0x100 precompile, then Daimo's verifier.
- The [singleton](https://etherscan.io/address/0xff51a5898e281db6dfc7855790607438df2ca44b#code) checks EOA owners with ecrecover and adds or removes owners only by the owners' threshold.

## Reviewer notes

### Mechanism

execTransaction runs once 3 owner approvals check out. An EOA owner's approval is recovered with ecrecover; a contract owner is asked through isValidSignature (Safe.sol 270). Passkey owner(s) 0xd78e316fc2f4e98655fbfc7e5234389c38e68a3b are Safe WebAuthn signer proxies: each fixes its key x, y and a verifiers word in its code and checks a WebAuthn assertion as a P-256 signature (SafeWebAuthnSignerSingleton 21; P256.sol 153-165). It calls the P-256 precompile at 0x100 first and Daimo's P256Verifier if that fails. A quantum attacker who derives a key from its stored public key signs as that owner. addOwnerWithThreshold and removeOwner run only as the Safe calling itself, so the owners can add a post-quantum signer contract and drop the old owners: MEDIUM, the owners migrating. The passkey owner 0xd78e316fc2f4e98655fbfc7e5234389c38e68a3b alone moves nothing: the threshold also needs ECDSA owners, so the card rests on the ECDSA owner set (whatever its threshold), and the passkey is named here.

### Checks

- The passkey signers and their verifiers words come from the signer factory's Created logs (an explorer lead) and are read here from each signer's code.
- The Safe Transaction Service lists the Safes these signers own, a lead; owners and threshold are read here on chain.
- eth_getCode at block 26,620,000: 123 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,620,000: no answer
- Sourcify/Blockscout/Routescan for 0x9f1b8ef5b87e96585640be814b9abd18bb34ec19: verified, name SafeProxy
- value at block 26,620,000: 284.05 ETH + 0 priced tokens = $424,427
- Whose money: read from Etherscan's full lists up to block 26,620,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner, present or former, paid in. Eight accounts did, seven of them within 188 blocks from block 26,446,555. None had sent an owner ETH, and nothing shows whose that is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26620000.
- 2026-12-15: judgment written for #2726; proposed MEDIUM.
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921).
