---
id: kernel-d85f3591-passkey-root
format: 2
title: Kernel account's passkey root lets a quantum attacker sign as its owner
status: confirmed
severity: MEDIUM
justification: One P-256 passkey, its public key stored on chain, controls the account; its owner must move the root to post-quantum.
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"
  name: "Kernel"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4#code
  proxy_of: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1060
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Install a post-quantum validator as root, then uninstall the passkey validator and the ECDSA signer permission.
evidence_level: source
primitive: p256
checks:
- id: root
  call: "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"
  fn: rootValidator()(bytes21)
  is: "0x017ab16ff354acb328452f1d445b3ddee9a91e9e69"
  says: the account's root validator is the WebAuthn validator
  for: [what, evidence-1, justification]
- id: root-installed
  call: "0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"
  fn: isModuleInstalled(uint256,address,bytes)(bool)
  args: [1, "0x7ab16ff354acb328452f1d445b3ddee9a91e9e69", "0x"]
  is: true
  says: the passkey validator is installed on the account
  for: [what, evidence-1]
- id: passkey-contract
  source: "0x7ab16ff354acb328452f1d445b3ddee9a91e9e69"
  file: src/WebAuthnValidator.sol
  line: 25
  has: "contract WebAuthnValidator is IValidator {"
  says: the root validator is WebAuthnValidator
  for: [what, evidence-1]
- id: pubkey-stored
  call: "0x7ab16ff354acb328452f1d445b3ddee9a91e9e69"
  fn: webAuthnValidatorStorage(address)(uint256,uint256)
  args: ["0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"]
  is: ["69658308094828503177432113875126473288586750419805836297275561641986208784920", "11281795161149052764113884082566148615016007008463937845320123488011122053159"]
  says: the validator stores the account's P-256 public key (x, y) in public storage
  for: [what, evidence-2, justification]
- id: verify-load
  source: "0x7ab16ff354acb328452f1d445b3ddee9a91e9e69"
  file: src/WebAuthnValidator.sol
  line: 118
  has: "WebAuthnValidatorData memory webAuthnData = webAuthnValidatorStorage[account];"
  says: operations and ERC-1271 signatures are checked against that stored key
  for: [what, evidence-1, notes]
- id: p256-verify
  source: "0x7ab16ff354acb328452f1d445b3ddee9a91e9e69"
  file: src/WebAuthn.sol
  line: 161
  has: "bool verified = P256.verifySignature(messageHash, r, s, x, y, usePrecompiled);"
  says: the check is a P-256 signature verification
  for: [what, evidence-1, notes]
- id: change-root
  source: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  file: src/Kernel.sol
  line: 124
  has: "function changeRootValidator("
  says: the account can change its root validator
  for: [action, justification, notes]
- id: upgrade
  source: "0xbac849bb641841b44e965fb01a4bf5f074f84b4d"
  file: src/Kernel.sol
  line: 146
  has: "function upgradeTo(address _newImplementation) external payable onlyEntryPointOrSelfOrRoot {"
  says: the account or its root validator can upgrade the implementation, so a forged root signature can also replace the account's code
  for: [what, notes]
- id: bal
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4"]
  is: "714653824743861549"
  says: the account holds 0.71 ETH
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rootValidator is WebAuthnValidator holding the account's P-256 key, verified by P256.verifySignature (WebAuthn.sol line 161); changeRootValidator lets the owner move to another validator"
  claims: "fd6bb7527d942ae276addfd13e4eb5a21b8e9da70d31b205a4b1d162fa1cddaf"
related:
- kernel-d85f3591-ecdsa-beside-passkey
---

## What happens

This Kernel account's root validator accepts an operation or ERC-1271 signature when it verifies as a P-256 passkey signature against its stored key. That public key is on chain, so a quantum attacker who recovers its private key signs as the owner, moves funds or replaces the account's code.

## Evidence

- The account's [root validator](https://etherscan.io/address/0x7ab16ff354acb328452f1d445b3ddee9a91e9e69#code), WebAuthnValidator, checks every operation against one stored key with P-256 (WebAuthn.sol line 161).
- The [validator's public storage](https://etherscan.io/address/0x7ab16ff354acb328452f1d445b3ddee9a91e9e69#readContract) holds the account's P-256 public key, so the key a quantum attacker needs to break is already public.

## Reviewer notes

### Mechanism

The account is a Kernel proxy (implementation 0xbac849bb). rootValidator() returns 0x017ab16ff3..., WebAuthnValidator. Its _verifySignature loads webAuthnValidatorStorage[account] (line 118), the (x, y) P-256 key set on install, and calls WebAuthn.verifySignature, which ends in P256.verifySignature (WebAuthn.sol line 161), with the RIP-7212 precompile when present. validateUserOp and isValidSignatureWithSender both use it. The root validator authorises execute, module changes, changeRootValidator (Kernel.sol line 124) and upgradeTo (line 146). The account also has an ECDSASigner permission, filed as its own card. The fix is the owner's: install a post-quantum validator, make it root with changeRootValidator, then uninstall the passkey validator and the ECDSA permission.

### Checks

- eth_getCode at block 26,600,000: 61 bytes
- EIP-1967 implementation slot at block 26,600,000: 0xbac849bb641841b44e965fb01a4bf5f074f84b4d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,600,000: no answer
- Sourcify/Blockscout/Routescan for 0xd85f35914f46b4d9b042405f7a80a0c7dfe200f4: not verified
- Sourcify/Blockscout/Routescan for 0xbac849bb641841b44e965fb01a4bf5f074f84b4d: verified, name Kernel
- value at block 26,600,000: 0.71 ETH + 0 priced tokens = $1,060
- Upgrade path: the implementation's upgradeTo (Kernel.sol line 146) is callable by the account or its root validator; the proxy admin slot is empty.
- Rating: MEDIUM, as for other passkey wallets: the owner fixes it by migrating its account.

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-16: filed as a candidate by parithosh's agent, a lead from confirming the ECDSA-signer card of this account (#2983).
- 2026-12-16: confirmed by casparschwa's agent (#3016). MEDIUM stands: the owner fixes it by installing a post-quantum root validator through changeRootValidator.
