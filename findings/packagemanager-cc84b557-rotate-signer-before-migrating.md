---
id: packagemanager-cc84b557-rotate-signer-before-migrating
format: 2
title: "Package sales stop if the platform signer's account takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer's account takes real code; the owner can name another signer by a direct call."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  name: "PackageManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcc84b557c13d8c461675899e9a70960d46ec8ead#code
  proxy_of: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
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
  source: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  file: "PackageManager.sol"
  line: 1532
  has: "address recoveredSigner = ethHash.recover(signature);"
  says: "verifySignature recovers a signer with ECDSA"
  for: [what, evidence-1, justification, notes]
- id: match
  source: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  file: "PackageManager.sol"
  line: 1534
  has: "return recoveredSigner == backendSigner;"
  says: "the recovered address must be the stored signer"
  for: [what, evidence-1, justification, notes]
- id: buy
  source: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  file: "PackageManager.sol"
  lines: [1561, 1562]
  has: "if (!ok) revert InvalidSignature();"
  says: "buyPackage reverts otherwise"
  for: [what, evidence-1, notes]
- id: no-1271
  bytecode: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  has: "1626ba7e"
  absent: true
  says: "the code never asks an account through ERC-1271"
  for: [what, evidence-1, justification, notes]
- id: no-1271-legacy
  bytecode: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  has: "20c13b0b"
  absent: true
  says: "nor through the older form of it"
  for: [notes]
- id: signed
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  data: "0x00acf19100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b3456db0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041227bccd3dbf3a887940449618983a92537c13af834f497a9817194d7bfc974a127852fcb9aa62ed84af8f5cff38ff6ba089f6747c4c46ad45df6329b9309e39f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000cc"
  override:
    "0xcc84b557c13d8c461675899e9a70960d46ec8ead":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000000000000000000c9": "0x000000000000000000000000eb0a163a440a079c34275ba22e7760887fff6500"
  is: "0x"
  says: "a purchase signed by a test key passes once that key is the signer"
  for: [evidence-1, notes]
- id: signed-other
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  data: "0x00acf19100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b3456db0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041227bccd3dbf3a887940449618983a92537c13af834f497a9817194d7bfc974a127852fcb9aa62ed84af8f5cff38ff6ba089f6747c4c46ad45df6329b9309e39f1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000cc"
  reverts_with: "0x8baa579f"
  says: "the same purchase is refused while it is not"
  for: [evidence-1, justification, notes]
- id: setter
  source: "0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  file: "PackageManager.sol"
  line: 1519
  has: "function setBackendSigner(address _backendSigner) external onlyOwner {"
  says: "setBackendSigner is for the owner"
  for: [evidence-2, action, notes]
- id: signer
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  fn: "backendSigner()(address)"
  is: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  says: "the stored signer"
  for: [what, evidence-2, notes]
- id: owner
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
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
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused"
  for: [notes]
- id: replace
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  data: "0x36f9567000000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x6a4a40c142312994e48b3c77c54180e123e41413"
  is: "0x"
  says: "the owner names another signer by a direct call to setBackendSigner"
  for: [evidence-2, justification, action, notes]
- id: replace-other
  call: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  data: "0x36f9567000000000000000000000000000000000000000000000000000000000000000bb"
  from: "0x00000000000000000000000000000000000000dd"
  reverts: true
  says: "nobody else can"
  for: [evidence-2, justification, action, notes]
- id: logic
  storage: "0xcc84b557c13d8c461675899e9a70960d46ec8ead"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000001b5362ecde79b0dae1a4992cce0d999c43a1f3f"
  says: "the proxy runs the code whose lines are cited"
  for: [proxy_of, upgradeable, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Purchases need the platform signer, also the owner (plain key, nonce 97); setBackendSigner is its direct call, others refused; proxy slot read; payment goes to the fee recipient. INFORMATIONAL."
  claims: "a7881082f1bd374de1553e2cd8897b695a9adb6bf6b17b090354df4470e863fe"
related: []
---

## What happens

Users buy a package here only with a price signed by the platform's key, checked with ECDSA. If that key's account takes real code, every purchase reverts until the owner names another signer; an EIP-7702 delegation keeps working.

## Evidence

- buyPackage in [the code](https://etherscan.io/address/0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f#code) accepts a purchase only when ECDSA recovers the stored signer.
- [The contract](https://etherscan.io/address/0xcc84b557c13d8c461675899e9a70960d46ec8ead) stores one account as signer and owner; it can name another signer with setBackendSigner.

## Reviewer notes

### Mechanism

The proxy runs 0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f. buyPackage (line 1555) rebuilds the signed message from the buyer, package, price, expiry and nonce, recovers its signer (line 1532) and requires the stored backendSigner (line 1534). The payment goes on to the fee recipient in the same call, so nothing rests here. The signer is also the owner: under EIP-8151 its signatures stop once its account has real code, but setBackendSigner (line 1519) is a direct call it can still make.

### Checks

- eth_getCode at block 26,732,540: 2,227 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f
- EIP-1967 admin slot at block 26,732,540: 0x6cacc25d27868bbe88f0a532112a6ced86a2fb2c
- Sourcify and Etherscan (a Similar Match only) for 0xcc84b557c13d8c461675899e9a70960d46ec8ead: not verified; Etherscan shows only a Similar Match of 0x93ac7c248b80dcfe853dd7328f627aee17064485, a lead
- Sourcify for 0x01b5362ecde79b0dae1a4992cce0d999c43a1f3f: verified, name PackageManager
- value at block 26,732,540: 0.00 ETH + 0 priced tokens = $0
- The code the proxy runs has an entry of its own, `packagemanager-01b5362e-rotate-signer-before-migrating`; the signer here is this address's own.
- The purchase was signed with a key made for the test, once with the signer's slot set to that key and once as the contract stands. No purchase has been made here yet.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
