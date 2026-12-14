---
id: blssignaturechecker-6f81db20-operator-bls-bn254
format: 2
title: "Mach's BLS signature checker verifies BN254 quorums quantum can forge"
status: confirmed
severity: LOW
justification: "A forged quorum passes this check, but its one reader found on Ethereum, a Mach manager, only records an alert."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6f81db20408e186bb7e2acc796312172b4733632"
  name: "BLSSignatureChecker"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f81db20408e186bb7e2acc796312172b4733632#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a checker for post-quantum aggregate signatures and upgrade the Mach service manager to call it."
evidence_level: source
checks:
- id: fn
  source: '0x6f81db20408e186bb7e2acc796312172b4733632'
  file: "lib/eigenlayer-middleware/src/BLSSignatureChecker.sol"
  line: 88
  has: "function checkSignatures("
  says: "the quorum check, a view open to any caller"
  for:
  - what
  - evidence-1
- id: keys
  source: '0x6f81db20408e186bb7e2acc796312172b4733632'
  file: "lib/eigenlayer-middleware/src/BLSSignatureChecker.sol"
  line: 218
  has: "blsApkRegistry.getApkHashAtBlockNumberAndIndex({"
  says: "the quorum keys must match the key hashes the BLSApkRegistry stores on chain"
  for:
  - what
  - notes
- id: verify
  source: '0x6f81db20408e186bb7e2acc796312172b4733632'
  file: "lib/eigenlayer-middleware/src/BLSSignatureChecker.sol"
  line: 271
  has: ") = trySignatureAndApkVerification("
  says: "checkSignatures verifies the aggregate signature against the signers' aggregate key"
  for:
  - what
  - evidence-1
  - notes
- id: pairing-call
  source: '0x6f81db20408e186bb7e2acc796312172b4733632'
  file: "lib/eigenlayer-middleware/src/BLSSignatureChecker.sol"
  line: 327
  has: "(pairingSuccessful, siganatureIsValid) = BN254.safePairing("
  says: "that verification is one BN254 pairing check"
  for:
  - what
  - evidence-1
  - justification
- id: pairing
  source: '0x6f81db20408e186bb7e2acc796312172b4733632'
  file: "lib/eigenlayer-middleware/src/libraries/BN254.sol"
  line: 262
  has: "success := staticcall(pairingGas, 8, input, mul(12, 0x20), out, 0x20)"
  says: "safePairing calls the BN254 pairing precompile (address 8)"
  for:
  - what
  - evidence-1
  - notes
- id: user
  call: '0x71a77037870169d47aad6c2c9360861a4c0df2bf'
  fn: "signatureChecker()(address)"
  is: '0x6f81db20408e186bb7e2acc796312172b4733632'
  says: "the Mach service manager uses this checker"
  for:
  - what
  - evidence-2
  - justification
- id: user-impl
  storage: '0x71a77037870169d47aad6c2c9360861a4c0df2bf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000044fab641a5d5fdb61198251da8098520998326f0'
  says: "the manager runs the implementation 0x44fab641 at the block"
  for:
  - notes
- id: user-call
  source: '0x44fab641a5d5fdb61198251da8098520998326f0'
  file: "src/core/MachServiceManager.sol"
  line: 288
  has: "signatureChecker.checkSignatures("
  says: "the manager's confirmAlert calls this checker"
  for:
  - what
  - evidence-2
  - notes
- id: user-record
  source: '0x44fab641a5d5fdb61198251da8098520998326f0'
  file: "src/core/MachServiceManager.sol"
  line: 313
  has: "bool success = _messageHashes[alertHeader.rollupChainID].add(alertHeader.messageHash);"
  says: "after the check the manager only stores the alert's hash"
  for:
  - evidence-2
  - justification
  - notes
- id: user-fixed
  source: '0x44fab641a5d5fdb61198251da8098520998326f0'
  file: "src/core/MachServiceManager.sol"
  line: 69
  has: "IBLSSignatureChecker public immutable signatureChecker;"
  says: "the manager's implementation fixes its checker, so only an upgrade of the manager changes it"
  for:
  - action
  - notes
- id: avs
  call: '0x6f81db20408e186bb7e2acc796312172b4733632'
  fn: "registryCoordinator()(address)"
  is: '0x561be1ab42170a19f31645f774e6e3862b2139aa'
  says: "the checker reads one registry coordinator, fixed at its deployment"
  for:
  - notes
- id: avs-manager
  call: '0x561be1ab42170a19f31645f774e6e3862b2139aa'
  fn: "serviceManager()(address)"
  is: '0x71a77037870169d47aad6c2c9360861a4c0df2bf'
  says: "that coordinator names the Mach manager as its service manager, so the quorum is this AVS's operators"
  for:
  - what
  - notes
- id: unpaused
  call: '0x71a77037870169d47aad6c2c9360861a4c0df2bf'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: "paused() reads 0 on the manager, so its confirmAlert is open to its confirmer"
  for:
  - notes
- id: user-admin
  storage: '0x71a77037870169d47aad6c2c9360861a4c0df2bf'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ba9ac2c9d1fc2ba22f3709ec073757777447bb5b'
  says: "the manager's proxy admin is 0xba9ac2c9"
  for:
  - notes
  - action
- id: proxy-admin-owner
  call: '0xba9ac2c9d1fc2ba22f3709ec073757777447bb5b'
  fn: "owner()(address)"
  is: '0x4e9bb2be300005a6dfd80645afa6be58c4f0a41b'
  says: "the proxy admin's owner, who can upgrade the manager to one that calls another checker"
  for:
  - notes
  - action
- id: admin-owner-safe
  call: '0x4e9bb2be300005a6dfd80645afa6be58c4f0a41b'
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the proxy admin's owner is a Safe that needs 2 owner approvals"
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2637f-bfbf-75eb-9095-b6567ece5eb0, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures (BLSSignatureChecker.sol 88) ends in BN254.safePairing (327, BN254.sol 262); Mach manager 0x71a77037 names it, calls it in confirmAlert and only stores an alert hash"
  claims: "ee83c86fe0fffd747777d684308c74740680f6482adb72295f4784df7c692cab"
related: []
---

## What happens

This BLSSignatureChecker verifies one operator set's aggregate BLS signature on BN254 with a pairing. Mach service manager 0x71a77037 calls it before it records an alert. The operators' public keys are on chain, so whoever derives the secret keys from them passes the check.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x6f81db20408e186bb7e2acc796312172b4733632#code) verifies the aggregate signature with one BN254 pairing, through the pairing precompile.
- Mach service manager [0x71a77037](https://etherscan.io/address/0x44fab641a5d5fdb61198251da8098520998326f0#code) names it as its signatureChecker, calls it in confirmAlert and then stores the alert's hash.

## Reviewer notes

### Mechanism

checkSignatures (BLSSignatureChecker.sol line 88) checks the quorum keys against the hashes the BLSApkRegistry stored (line 218), subtracts the non-signers' keys and stakes, and calls trySignatureAndApkVerification (line 271), which runs BN254.safePairing (line 327; the precompile call is BN254.sol line 262). It is a view: it returns the signed stake and stores nothing. Its registry coordinator 0x561be1ab is fixed at deployment and names Mach service manager 0x71a77037870169d47aad6c2c9360861a4c0df2bf as its service manager, so the quorum is that AVS's operators. The manager's confirmAlert (implementation 0x44fab641, MachServiceManager.sol line 267, onlyAlertConfirmer) calls it (line 288) and stores the alert's hash (line 313); that manager has its own card, rated LOW.

### Checks

- Path state: open. A view with no guard, and the manager that calls it is not paused. When it last ran was not read: a view call leaves no log.
- Readers: the Mach manager, whose implementation fixes this checker as an immutable. A view's other callers cannot be listed from logs; any would rest on the same operators' quorum.
- Fix: nothing here can change. The manager's proxy admin 0xba9ac2c9 is owned by 0x4e9bb2be, a Safe that needs 2 owner approvals; an upgrade of the manager points it at another checker.
- Rating: LOW, as the manager's card: through this check only an alert's hash is recorded.
- eth_getCode at block 26,590,000: 9,924 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x6f81db20408e186bb7e2acc796312172b4733632: verified, name BLSSignatureChecker
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: LOW kept. The pairing citation corrected (the check runs safePairing, BN254.sol line 262, not pairing, line 218); the manager's call and record, its AVS and its upgrade path read.
