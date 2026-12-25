---
id: weightedvalidator-144f02c1-owner-ecdsa-keys
format: 2
title: "Kernel accounts obey guardians' ECDSA keys in this module"
status: confirmed
severity: MEDIUM
justification: "Forged guardian keys run any operation of an account; each account can replace them with a passkey."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  name: "WeightedValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code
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
impact: funds-loss
action: "Offer a validator module that checks post-quantum signatures, and have accounts switch to it."
evidence_level: source
checks:
- id: "recover"
  source: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  file: "src/WeightedValidator.sol"
  lines: [155, 161]
  has: "if (ECDSA.recover(hash, sig) == signer) {"
  says: "a k1 signature is recovered with ECDSA and compared with the guardian's stored address"
  for:
  - evidence-1
  - what
- id: "k1"
  source: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  file: "src/WeightedValidator.sol"
  lines: [245, 246]
  has: "sigCheck = _checkK1Sig(hash, sig[1:], address(bytes20(strg.encodedPublicKey)));"
  says: "a k1 guardian is checked against the 20-byte key stored for it"
  for:
  - evidence-1
  - what
- id: "renew"
  source: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  file: "src/WeightedValidator.sol"
  lines: [126, 140]
  has: "_addGuardians(guardianData, msg.sender);"
  says: "renew, called by the account, installs a new guardian set and threshold"
  for:
  - evidence-2
  - justification
  - action
- id: "renewgate"
  source: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  file: "src/WeightedValidator.sol"
  line: 127
  has: "if (!_isInitialized(msg.sender)) revert NotInitialized(msg.sender);"
  says: "renew runs only for the account that calls it"
  for:
  - evidence-2
  - justification
  - action
- id: "threshold"
  source: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  file: "src/WeightedValidator.sol"
  line: 233
  has: "return sigCheck && (currentApproval >= validatorStrg.threshold) ? 0 : 1;"
  says: "the operation passes only when the signed weight reaches the account's threshold"
  for:
  - what
- id: "live"
  call: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  fn: "weightedStorage(address)(uint24,uint24,uint32)"
  args: ["0x63e3eb7757424eb5a17837910c438fc565a0ff41"]
  is: [1, 1, 1]
  says: "account 0x63e3…ff41 has total weight 1, threshold 1 and one guardian"
  for:
  - notes
  - what
- id: "guardian0"
  call: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  fn: "guardian(uint256,address)(bytes1,uint24,bytes)"
  args: [0, "0x63e3eb7757424eb5a17837910c438fc565a0ff41"]
  is: ["0x01", 1, "0xd1d774ee4f73c5d7f680ce8af8a283e420339c35"]
  says: "that guardian is a k1 key of weight 1, 0xd1d7…9c35"
  for:
  - notes
  - what
- id: "live2"
  call: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  fn: "weightedStorage(address)(uint24,uint24,uint32)"
  args: ["0xaa09166e33a77d3247778c1d4d197ed06a94b135"]
  is: [200, 100, 2]
  says: "account 0xaa09…b135 has total weight 200, threshold 100 and two guardians"
  for:
  - notes
  - what
- id: "live3"
  call: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  fn: "weightedStorage(address)(uint24,uint24,uint32)"
  args: ["0x40d4face8ad7ec379dcb353b310b0c3ce4420777"]
  is: [700, 100, 7]
  says: "account 0x40d4…0777 has total weight 700, threshold 100 and seven guardians"
  for:
  - notes
  - what
- id: "keycode"
  code: "0xd1d774ee4f73c5d7f680ce8af8a283e420339c35"
  is: "empty"
  says: "the guardian key holds no code at the block, so the check works today"
  for:
  - notes
  - what
- id: "nopause"
  selector: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  fn: "paused()"
  absent: true
  says: "the runtime code carries no paused flag"
  for:
  - notes
  - what
- id: "noowner"
  selector: "0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b"
  fn: "owner()"
  absent: true
  says: "the runtime code carries no owner function"
  for:
  - notes
  - what
- id: "entrypoint-used"
  tx: "0x5849a8cf3b551f0d244a1b0b18767784eefb012953c4d86548ef1982441b751e"
  to: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  ok: true
  says: "an operation of account 0xaa09..., validated by this module, went through EntryPoint v0.7"
  for:
  - notes
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Accounts installed with k1 guardians, recent operation, no owner or pause; each account renews its guardians; MEDIUM per step 3."
  claims: "b1dc10e5c38c06a94c67911322c4c770b3c26efdfb72dfc786fa4a4e2ad10050"
related:
- weightedvalidator-144f02c1-rotate-signer-before-migrating
---

## What happens

Kernel accounts that use this module accept an operation when guardians holding enough weight have signed it with ECDSA or a passkey. A quantum attacker who derives an account's guardian keys can take what that account holds.

## Evidence

- [The verified source](https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code) recovers a guardian's signature with ECDSA and compares it with the key stored for the account.
- [renew](https://etherscan.io/address/0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b#code) is called by the account and installs a new guardian set, weights and threshold.

## Reviewer notes

### Mechanism

validateUserOp (203-235) reads the account's record from weightedStorage[msg.sender] and the guardian signatures from userOp.signature. Every signature but the last is checked by _checkSigVote against the approval hash of the call data and nonce; the last against userOpHash. _checkSigVote bounds the index by guardianLength (242), reads guardian[idx][msg.sender] (243) and, for a k1 guardian, calls _checkK1Sig (246), which compares Solady ECDSA.recover of the hash and of its signed-message variant with address(bytes20(encodedPublicKey)) (155-161). An r1 guardian goes to WebAuthn and P256 instead (163-189). A weight counts once per operation (251-255) and the operation passes only when the sum reaches the threshold (233). renew (126-140), called by the account, deletes its guardians and installs a new set, weights and threshold. onInstall (114-124) installs once; onUninstall (149-153) deletes. Rated MEDIUM (exposure rubric, step 3): each account has to switch its guardians or its module. At the block accounts use the module: one with a single k1 guardian key of weight 1 and threshold 1, and others with two and seven guardians; an operation validated by it went through EntryPoint v0.7. The module has no pause and no owner, and nothing upgrades it; only each account changes its own guardians.

### Checks

- eth_getCode at block 26,700,000: 10,452 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x144f02c15a8cb2e01d35bf2af8e9efd96401e44b: verified, name WeightedValidator
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: accounts installed on the module, a guardian key, a recent operation and the absence of an owner or pause read at the block; MEDIUM kept (exposure rubric, step 3: each account switches its guardians or its module).