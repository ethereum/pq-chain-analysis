---
id: bridge-67a5aa90-signer-key
format: 2
title: "Tricorn bridge accepts deposits on one key's forgeable ECDSA signature"
status: candidate
severity: LOW
justification: "Forging it only sets a deposit's terms; the owner can upgrade the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c#code
  proxy_of: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd4d47fa17ef476566f3f00d05799d9918918e730"
value:
  usd: 3689
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the bridge to check a post-quantum signature on deposits."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/signature/SignatureVerifyUpgradable.sol"
  line: 190
  has: "return singerAddress == ECDSA.recover(hash, signature);"
  says: "the signer is accepted only when ECDSA recovers its address"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "check-in"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/signature/SignatureVerifyUpgradable.sol"
  lines: [36, 55]
  has: "_signerAddress,"
  says: "a deposit request is verified against the stored signer and reverts with InvalidSignature otherwise"
  for:
  - what
  - evidence-1
- id: "deposit"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/Bridge.sol"
  lines: [226, 231]
  has: "_fundsInCommonOperations(params, signature);"
  says: "fundsIn takes a signature and runs the common checks, which call _checkBridgeInRequest"
  for:
  - what
  - evidence-1
- id: "init-only"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/signature/SignatureVerifyUpgradable.sol"
  line: 14
  has: "function signatureVerifyInit(address systemAddress_) internal onlyInitializing {"
  says: "the signer setter runs only during initialisation"
  for:
  - evidence-2
- id: "write"
  source: "0x684d162a0ff24d13dd1a014dc7609d56fdd84160"
  file: "contracts/signature/SignatureVerifyUpgradable.sol"
  line: 19
  has: "_signerAddress = systemAddress_;"
  says: "the one write of the signer"
  for:
  - evidence-2
- id: "initialized"
  storage: "0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c"
  slot: "0x0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the bridge is initialised, so initialisation cannot run again"
  for:
  - notes
- id: "signer-slot"
  storage: "0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c"
  slot: "0x97"
  is: "0x000000000000000000000028407de7fb7a42d6856ae16650be02036bb63fc16b"
  says: "slot 151 holds the signer 0x407de7fb7a42d6856ae16650be02036bb63fc16b, packed with the commission percent"
  for:
  - what
- id: "owner"
  call: "0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c"
  fn: "owner()(address)"
  is: "0x407dE7fb7A42d6856Ae16650be02036bB63fC16b"
  says: "the bridge's owner is the signer's account"
  for:
  - evidence-2
- id: "proxy-admin"
  storage: "0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000d4d47fa17ef476566f3f00d05799d9918918e730"
  says: "the proxy's admin is the ProxyAdmin 0xd4d47fa17ef476566f3f00d05799d9918918e730"
  for:
  - evidence-2
  - justification
  - admin
- id: "pa-owner"
  call: "0xd4d47fa17ef476566f3f00d05799d9918918e730"
  fn: "owner()(address)"
  is: "0x407dE7fb7A42d6856Ae16650be02036bB63fC16b"
  says: "the ProxyAdmin is owned by the signer's account, a live key"
  for:
  - evidence-2
  - justification
- id: "pa-upgrade"
  selector: "0xd4d47fa17ef476566f3f00d05799d9918918e730"
  fn: "upgrade(address,address)"
  says: "the ProxyAdmin can upgrade a proxy it administers"
  for:
  - evidence-2
  - justification
  - action
- id: "proxy-upgrade"
  source: "0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c"
  file: "contracts/proxy/TransparentProxy.sol"
  line: 47
  has: "function upgradeTo(address newImplementation) external onlyAdmin {"
  says: "the proxy's admin can replace the bridge's code"
  for:
  - upgradeable
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-67a5aa90-signer-upgrade-only
---

## What happens

This bridge takes a deposit only with an ECDSA signature from one stored key over the deposit's terms, such as the commission. A quantum attacker who derives that key can sign its own terms. Payouts are direct calls by the operator and don't use this check.

## Evidence

- [The bridge](https://etherscan.io/address/0x684d162a0ff24d13dd1a014dc7609d56fdd84160#code) recovers the signature with ECDSA and requires the stored signer.
- The signer is set once; its account also owns the [proxy admin](https://etherscan.io/address/0xd4d47fa17ef476566f3f00d05799d9918918e730), which can upgrade the bridge.

## Reviewer notes

### Mechanism

fundsIn and its variants call _verify (SignatureVerifyUpgradable.sol 190). _signerAddress is written only at initialisation. The same account owns the bridge and its ProxyAdmin, by direct calls: an ordinary account key, whose own exposure is not this check's. Rated LOW (exposure rubric): the check guards deposits, through which nothing can be taken.

### Checks

- eth_getCode at block 26,700,000: 1,058 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x684d162a0ff24d13dd1a014dc7609d56fdd84160
- EIP-1967 admin slot at block 26,700,000: 0xd4d47fa17ef476566f3f00d05799d9918918e730
- Sourcify for 0x67a5aa90efb317e0ca2c1a68abf5e67c1fb4822c: verified, name TransparentProxy
- Sourcify for 0x684d162a0ff24d13dd1a014dc7609d56fdd84160: verified, name Bridge
- value at block 26,700,000: 0.02 ETH + 3 priced tokens = $3,689
- Ruled out: a payout on this signature: payouts check the caller.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
