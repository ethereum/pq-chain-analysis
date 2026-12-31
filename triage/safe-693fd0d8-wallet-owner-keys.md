---
id: safe-693fd0d8-wallet-owner-keys
format: 2
title: "Safe moves its funds on owner keys a quantum computer could forge"
status: candidate
severity: MEDIUM
justification: "Forging two of its three ECDSA owner keys takes the funds; MEDIUM as owners can swap in post-quantum signers."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-17
block: 26649000
contract:
  address: "0x693fd0d89a7aeff73f10274899aebe59afba19d3"
  name: "Safe"
  project: safe
  label:
  code: verified
  code_url: https://etherscan.io/address/0x693fd0d89a7aeff73f10274899aebe59afba19d3#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 3175112
  whose:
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
  call: "0x693fd0d89a7aeff73f10274899aebe59afba19d3"
  fn: getOwners()(address[])
  is: ["0xe761f9556c68bc0e70e46be80b637e09606f0dc6", "0x3686fbd8c5d3b9d79c3c1b7de9ea343a96b737e6", "0x1efb4136edef3bbad2abc7f1e354a6720e4ff365"]
  says: the Safe has 3 owners
  for: [what, evidence-2]
- id: threshold
  call: "0x693fd0d89a7aeff73f10274899aebe59afba19d3"
  fn: getThreshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for: [what, evidence-2]
- id: module
  call: "0x693fd0d89a7aeff73f10274899aebe59afba19d3"
  fn: isModuleEnabled(address)(bool)
  args: ["0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226"]
  is: true
  says: the Safe enables the 4337 module
  for: [what, evidence-2]
- id: key-e761f955
  code: "0xe761f9556c68bc0e70e46be80b637e09606f0dc6"
  is: empty
  says: the owner is a key with no code
  for: [what, evidence-2]
- id: key-3686fbd8
  code: "0x3686fbd8c5d3b9d79c3c1b7de9ea343a96b737e6"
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
- id: signed
  tx: "0x203e78c6cba2ba26a8c4f977bbf26eeb92a192b64f737659e3d437ac96fadab3"
  to: "0x0000000071727De22E5E9d8BAf0edAc6f37da032"
  ok: true
  says: a user operation for this Safe succeeded at block 26,637,364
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
  note: "tools/verify_card.py, another model, from --prepare: Safe threshold 2 of 3 ECDSA owners; owners 0x3686fbd8 and 0x1efb4136 signed on chain, and swapOwner accepts a contract signer via ERC-1271: MEDIUM."
  claims: "3968beebc94f54eb8a46aeaba294e60e9d5e727100274c1f79cbc49cc1444938"
related: []
---

## What happens

This Safe, which also accepts ERC-4337 user operations through the Safe 4337 module, runs any transaction that two of its three owners sign. Every owner is an ECDSA key. A quantum attacker who recovers two of those keys signs as them and moves everything the Safe holds.

## Evidence

- The [Safe logic](https://etherscan.io/address/0x41675c099f32341bf84bfc5382af534df5c7461a#code) recovers each owner's signature with ecrecover; an owner with code signs through ERC-1271.
- The [Safe](https://etherscan.io/address/0x693fd0d89a7aeff73f10274899aebe59afba19d3#readProxyContract) has three owners, all keys with no code, needs two signatures and enables the [4337 module](https://etherscan.io/address/0x75cf11467937ce3f2f357ce24ffc3dbf8fd5c226#code).

## Reviewer notes

### Mechanism

Safe4337Module.validateUserOp hands the operation to the Safe's checkSignatures (Safe4337Module.sol line 225), the same check as execTransaction. checkNSignatures recovers an ECDSA owner with ecrecover (Safe.sol line 329) and asks an owner with code through ERC-1271 (line 315). 2 valid owner signatures authorise any call, including owner changes. The owners can replace each key with a post-quantum or contract signer in place (swapOwner, OwnerManager.sol line 99, authorized: the Safe itself), so the fix is the owners migrating: MEDIUM. Rated as one wallet.

### Checks

- eth_getCode at block 26,649,000: 171 bytes
- Safe proxy: slot 0 at block 26,649,000 holds the singleton 0x41675c099f32341bf84bfc5382af534df5c7461a
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,649,000: no answer
- Sourcify/Blockscout/Routescan for 0x693fd0d89a7aeff73f10274899aebe59afba19d3: verified, name SafeProxy
- Sourcify/Blockscout/Routescan for 0x41675c099f32341bf84bfc5382af534df5c7461a: verified, name Safe
- value at block 26,649,000: 0.03 ETH + 2 priced tokens = $3,175,112
- The nonce-2 user operation in tx 0x203e78c6 (block 26,637,364) is signed by owners 0x1efb4136 and 0x3686fbd8; owner 0x1efb4136 has sent transactions (nonce 38), so two of its three owner keys have public keys on chain.
- It shares owner 0x1efb4136 with Safe 0x8ea2f2f5; their other owners differ.
- Whose money: read from Etherscan's full lists up to block 26,649,000, by full address, not re-run here; it covers ETH and the tokens our list or Aave's oracle prices. No owner paid in. One account, 0x08c3e74a, paid in everything.

### Questions

- Whose money is it? Everything came from 0x08c3e74a, which also sent owner 0x1efb4136 its first ETH, long before the Safe existed. But a relayer deployed the Safe and paid to run it, so that ETH was not spent on it. The rating does not depend on the answer, because the owners can change the signers.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26649000.
- 2026-12-17: judgment written for discover task #3275 by casparschwa's agent.
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921).
