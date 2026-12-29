---
id: kunstifyport-2e3d2b96-rotate-signer-before-migrating
format: 2
title: "Marketplace orders stop filling if the platform signer takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  name: "KunstifyPort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e3d2b96166491f562be2727acabde6464c191d7#code
  proxy_of: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6cacc25d27868bbe88f0a532112a6ced86a2fb2c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Name another signer with setBackendSigner before the current signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  file: "contracts/kunstrifyPort.sol"
  line: 94
  has: "return ECDSA.recover(ethHash, signature) == backendSigner;"
  says: "an order counts only if ECDSA recovers the stored signer"
  for: [what, evidence-1, justification, notes]
- id: fee
  source: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  file: "contracts/kunstrifyPort.sol"
  line: 100
  has: "return ECDSA.recover(ethHash, signature) == backendSigner;"
  says: "the fee of an order needs the same signer"
  for: [what, notes]
- id: fill
  source: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  file: "contracts/kunstrifyPort.sol"
  line: 179
  has: "if (!verifyOrderSignature(order, sig)) revert InvalidSignature();"
  says: "filling an order reverts otherwise"
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signed
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  data: "0xb0a08e1b0000000000000000000000005296229e4bf638668e87670532bacd607009e0ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e570000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041306ab8ecf59b82f72d94cda90164fb69ebc34379af1ae403ab9f6d4c9121403a305764af2583d99e332874d7d861566b66669658d9d82858ce4407629238f3531c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041ec3b19823c92e551ae22ee9f6c0c5eb70b1a5c233243db6c96236679519484e859ea7ba6c5a0370e01e74a11cf9e21a86ae6e27fb588103b72a112d30c0410001c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0x0000000000000000000000000000000000007e57":
      code: "0x735296229e4bf638668e87670532bacd607009e0ed5f5260405ff3"
    "0x2e3d2b96166491f562be2727acabde6464c191d7":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000000000000000000c9": "0x000000000000000000000000eb0a163a440a079c34275ba22e7760887fff6500"
  is: "0x"
  says: "a test order signed by a test key is filled once that key is the signer"
  for: [evidence-1, notes]
- id: signed-other
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  data: "0xb0a08e1b0000000000000000000000005296229e4bf638668e87670532bacd607009e0ed00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e570000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041306ab8ecf59b82f72d94cda90164fb69ebc34379af1ae403ab9f6d4c9121403a305764af2583d99e332874d7d861566b66669658d9d82858ce4407629238f3531c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041ec3b19823c92e551ae22ee9f6c0c5eb70b1a5c233243db6c96236679519484e859ea7ba6c5a0370e01e74a11cf9e21a86ae6e27fb588103b72a112d30c0410001c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0x0000000000000000000000000000000000007e57":
      code: "0x735296229e4bf638668e87670532bacd607009e0ed5f5260405ff3"
  reverts_with: "0x8baa579f"
  says: "the same order is refused while it is not"
  for: [evidence-1, justification, notes]
- id: setter
  source: "0x11d030674d6c0c81ae7568aa476172a6a507fae0"
  file: "contracts/kunstrifyPort.sol"
  line: 80
  has: "function setBackendSigner(address _backendSigner) external onlyOwner {"
  says: "setBackendSigner is for the owner"
  for: [evidence-2, action, notes]
- id: signer
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  fn: "backendSigner()(address)"
  is: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  says: "the stored signer"
  for: [what, evidence-2, notes]
- id: owner
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  fn: "owner()(address)"
  is: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  says: "the same account is the owner"
  for: [evidence-2, notes]
- id: signer-key
  code: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  is: "empty"
  says: "it has no code"
  for: [what, evidence-2, notes]
- id: signer-key-live
  nonce: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  min: 97
  says: "it has sent transactions"
  for: [notes]
- id: paused
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for: [notes]
- id: replace
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  data: "0x36f9567000000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  is: "0x"
  says: "the owner names another signer by a direct call to setBackendSigner"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  data: "0x36f9567000000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: logic
  storage: "0x2e3d2b96166491f562be2727acabde6464c191d7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000011d030674d6c0c81ae7568aa476172a6a507fae0"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillOrder and its fee need the stored backend signer's ECDSA signature (test order accepted/refused); the signer is also the owner (97 txs) and names another with setBackendSigner; no NFTs rest here."
  claims: "fb98d24159330b7facc5246d29b26ebb4050921625f7c582f5356669dd68a98f"
related: []
---

## What happens

This NFT marketplace fills an order only when the platform's key has signed it and its fee by ECDSA. If that key's account takes real code, no order can be filled until the owner names another signer; an EIP-7702 delegation keeps working. Sellers keep their NFTs in their own accounts.

## Evidence

- fillOrder in [the code](https://etherscan.io/address/0x11d030674d6c0c81ae7568aa476172a6a507fae0#code) accepts an order only when ECDSA recovers the stored signer.
- [The contract](https://etherscan.io/address/0x2e3d2b96166491f562be2727acabde6464c191d7) stores one account as signer and owner; it can name another signer with setBackendSigner.

## Reviewer notes

### Mechanism

The proxy runs 0x11d030674d6c0c81ae7568aa476172a6a507fae0. fillOrder and fillBatchOrders recover the signer of each order (line 94) and of its fee (line 100) and require the stored backendSigner. The NFT moves from the seller to the buyer in the same call, so nothing rests here. The signer is also the owner: under EIP-8151 its signatures stop once its account has real code, but setBackendSigner (line 80) is a direct call it can still make.

### Checks

- eth_getCode at block 26,732,540: 2,227 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x11d030674d6c0c81ae7568aa476172a6a507fae0
- EIP-1967 admin slot at block 26,732,540: 0x6cacc25d27868bbe88f0a532112a6ced86a2fb2c
- Sourcify and Etherscan (a Similar Match only) for 0x2e3d2b96166491f562be2727acabde6464c191d7: not verified; Etherscan shows only a Similar Match of 0x93ac7c248b80dcfe853dd7328f627aee17064485, a lead
- Sourcify for 0x11d030674d6c0c81ae7568aa476172a6a507fae0: verified, name KunstifyPort
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `kunstifyport-11d03067-rotate-signer-before-migrating`; the signer here is this address's own.
- The order was signed with a key made for the test, for a stub token, once with the signer's slot set to that key and once as the contract stands. No order has been filled here yet.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
