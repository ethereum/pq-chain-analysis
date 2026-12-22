---
id: polcbridgeminter-5d56de24-rotate-signer-before-migrating
format: 2
title: POLCBridgeMinter signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: setSigner can replace the stored signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  name: POLCBridgeMinter
  code: verified
  code_url: https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 80
  has: contract POLCBridgeMinter is Managed {
  says: the contract declaration line
  for:
  - name
- id: vhead
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 102
  has: function verifyTXCall(bytes32 _taskHash, bytes memory _sig) public view returns (bool valid) {
  says: the signature check function's header
  for:
  - evidence-1
- id: vbody
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  lines:
  - 102
  - 109
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig)
  says: the whole signature check function recovers with the ECDSA library
  for:
  - what
- id: compare
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 104
  has: if (mSigner == signer) {
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: whead
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 111
  has: function withdraw(address _wallet
  says: the withdraw function header
  for:
  - what
- id: wverify
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 115
  has: bool txv = verifyTXCall(txHash, _sig);
  says: withdraw calls the signature check
  for:
  - what
- id: pause-guard
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 112
  has: require(!paused, "Contract is paused");
  says: withdraw requires the paused variable to be false
  for:
  - what
- id: paused-decl
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 89
  has: bool paused;
  says: the paused variable declaration
  for:
  - what
- id: paused-read
  storage: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the paused variable's slot reads zero (false)
  for:
  - what
- id: signer-decl
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 83
  has: address signer;
  says: the stored signer declaration
  for:
  - evidence-1
- id: signer-read
  storage: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  slot: '0x3'
  is: '0x000000000000000000000000a4c03a9b4f1c67ac645a990ddb7b8a27d4d9e7af'
  says: the stored signer slot reads this account
  for:
  - what
- id: signer-code
  code: '0xa4c03a9b4f1c67ac645a990ddb7b8a27d4d9e7af'
  is: empty
  says: the stored signer account has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xa4c03a9b4f1c67ac645a990ddb7b8a27d4d9e7af'
  is: 0
  says: the stored signer account has sent no transaction at the block
  for:
  - what
- id: setter
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 142
  has: function setSigner (address _signer) public onlyManagers {
  says: the setter's header and guard
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-body
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 143
  has: signer = _signer;
  says: the setter writes the stored signer
  for:
  - action
  - what
- id: guard
  source: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  file: POLCBridgeMinter.sol
  line: 8
  has: require(managers[msg.sender] == true, "Caller is not manager");
  says: the guard requires the caller to be listed in the managers mapping
  for:
  - action
  - evidence-2
  - justification
  - what
- id: diff-no
  call: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  fn: verifyTXCall(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  is: false
  says: a signature by a throwaway key over a message is not valid against the stored signer
  for:
  - what
- id: diff-yes
  call: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  fn: verifyTXCall(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  override:
    '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: the same call passes when only the stored signer slot holds the throwaway key's address
  for:
  - what
- id: diff-1271
  call: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  fn: verifyTXCall(bytes32,bytes)(bool)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  override:
    '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000000000000000000000000000000000000000beef'
    '0x000000000000000000000000000000000000beef':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: false
  says: with the stored signer slot holding an account whose code returns the ERC-1271 magic value, the same call
    is still false
  for:
  - notes
- id: no1271
  bytecode: '0x5d56de244ec928c456a463c16c3a1037ffd0a8e9'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5d56de24, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: setSigner can replace the stored signer. (candidate); the refuter was agree,
    with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: withdraw requires !paused (line 112, slot 0x9 reads 0) and calls verifyTXCall, which ECDSA-recovers and compares with stored signer (lines 102-115); signer slot 0x3 reads a code-less, nonce-0 account; setSigner (line 142, onlyManagers modifier at line 8) writes signer. Whether a withdraw can run (logger flag, token rights, chain arg) is stated as an open question of a candidate."
  claims: "4a5247ee67e702a62206f2141adb83128416cf5519eae08450844e349d02a789"
related: []
---

## What happens

A withdraw call needs a signature that ECDSA-recovers to the stored signer. The signer is an account with no code that has sent no transaction; the paused variable reads false. setSigner (line 142) carries the modifier onlyManagers.

## Evidence

- [Source](https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code) compares the recovered address with the stored signer.
- [Source](https://etherscan.io/address/0x5d56de244ec928c456a463c16c3a1037ffd0a8e9#code) lets the managers mapping's accounts replace the signer.

## Reviewer notes

### Mechanism

withdraw (whead, wverify) calls the signature check (vhead, vbody), which compares the recovered address with the stored signer (compare, signer-decl, signer-read). setSigner replaces it behind the managers guard (setter, setter-body, guard). Differentials: diff-no, diff-yes, diff-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for a signer with code: the whole check function recovers with ECDSA (vbody), the runtime has no isValidSignature selector (no1271), and a signer slot holding an account that returns the magic value stays false (diff-1271).

### Questions

- Withdraw also depends on caller inputs and external reads (chain argument, the logger's completed flag, the token's mint or transfer rights) that were not read, so whether a withdraw can run at the block is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
