---
id: safe-8ea2f2f5-wallet-owner-keys
format: 2
title: "Safe moves its funds on owner keys a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forging two of its three ECDSA owner keys takes the funds; MEDIUM as owners can swap in post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117"
  name: "Safe"
  project: safe
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 3464050
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap the ECDSA owner keys for post-quantum or contract signers, or move the funds to a post-quantum wallet."
evidence_level: source
checks:
- id: validate
  source: "0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226"
  file: "contracts/Safe4337Module.sol"
  line: 225
  has: "try ISafe(payable(userOp.sender)).checkSignatures(keccak256(operationData), operationData, signatures) {"
  says: the 4337 module accepts a user operation only if the Safe's own owner check passes
  for: [what]
- id: ecdsa
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: an owner signature is recovered with ecrecover
  for: [what, evidence-1]
- id: contract-sig
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: an owner with code signs through ERC-1271 instead
  for: [justification, action]
- id: swap
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: the owners can swap an owner for another, a contract included
  for: [justification, action]
- id: owners
  call: "0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117"
  fn: getOwners()(address[])
  is: ["0x806f6fce2da0a7610527cebd6cdeae7b167a6aec", "0x4f897b45461786bd0ea64822e9731cd0e2d33f1b", "0x1efb4136edef3bbad2abc7f1e354a6720e4ff365"]
  says: the Safe has 3 owners
  for: [what, evidence-2]
- id: threshold
  call: "0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117"
  fn: getThreshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for: [what, evidence-2]
- id: module
  call: "0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117"
  fn: isModuleEnabled(address)(bool)
  args: ["0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226"]
  is: true
  says: the Safe enables the 4337 module
  for: [what, evidence-2]
- id: key-806f6fce
  code: "0x806f6fce2da0a7610527cebd6cdeae7b167a6aec"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
- id: key-4f897b45
  code: "0x4f897b45461786bd0ea64822e9731cd0e2d33f1b"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
- id: key-1efb4136
  code: "0x1efb4136edef3bbad2abc7f1e354a6720e4ff365"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
- id: team
  source: "0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226"
  file: "contracts/Safe4337Module.sol"
  line: 22
  has: "* @custom:security-contact bounty@safe.global"
  says: the verified source names the Safe team's security contact at safe.global
  for: [project]
- id: whose
  call: "0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe moves what it holds only with its owners' threshold of approvals, so its funds are the owners'
  for: [whose]
- id: signed
  tx: "0xcb280498cca5ba4716378ff869cb13f1d1dfadfd1e5f59a8d72bd9264b279a0b"
  to: "0x0000000071727De22E5E9d8BAf0edAc6f37da032"
  ok: true
  says: a user operation for this Safe succeeded at block 26,637,455
  for: [what]
- id: owner-nonce
  nonce: "0x1efb4136edef3bbad2abc7f1e354a6720e4ff365"
  min: 1
  says: owner 0x1efb4136 has sent transactions, so its public key is on chain
  for: [what]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safe threshold 2 of 3 ECDSA owners; 0x4f897b45 signed on chain and shared owner 0x1efb4136 has too, so two keys are exposed; swapOwner accepts a contract signer: MEDIUM."
  claims: "5dcdbdbc471ee37620dfeeb9cf2b9b4b5b667567e2b443793eb03979dd503fcc"
related: []
---

## What happens

This Safe, which also accepts ERC-4337 user operations through the Safe 4337 module, runs any transaction that two of its three owners sign. Every owner is an ECDSA key. A quantum attacker who recovers two of those keys signs as them and moves everything the Safe holds.

## Evidence

- The [Safe logic](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ecrecover; an owner with code signs through ERC-1271.
- The [Safe](https://etherscan.io/address/0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117#readProxyContract) has three owners, all keys with no code, needs two signatures and enables the [4337 module](https://etherscan.io/address/0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226#code).

## Reviewer notes

### Mechanism

Safe4337Module.validateUserOp hands the operation to the Safe's checkSignatures (Safe4337Module.sol line 225), the same check as execTransaction. checkNSignatures recovers an ECDSA owner with ecrecover (Safe.sol line 329) and asks an owner with code through ERC-1271 (line 315). 2 valid owner signatures authorise any call, including owner changes. The owners can replace each key with a post-quantum or contract signer in place (swapOwner, OwnerManager.sol line 99, authorized: the Safe itself), so the fix is the owners migrating: MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 171 bytes
- Safe proxy: slot 0 at block 26,649,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,649,000: no answer
- Sourcify/Blockscout/Routescan for 0x8ea2f2f5997d6fb0e089654c4240eaf217ebc117: verified, name SafeProxy
- Sourcify/Blockscout/Routescan for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,649,000: 0.03 ETH + 2 priced tokens = $3,464,050
- Its user operations at the block are signed by owner 0x4f897b45 (deployment tx 0xe62f1407, changeThreshold tx 0xcb280498); the shared owner 0x1efb4136 has sent transactions (nonce 38) and signed for Safe 0x693fd0d8, so two of its three owner keys have public keys on chain.
- It shares owner 0x1efb4136 with Safe 0x693fd0d8; their other owners differ.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
