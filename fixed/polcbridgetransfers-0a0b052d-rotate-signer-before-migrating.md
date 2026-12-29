---
id: polcbridgetransfers-0a0b052d-rotate-signer-before-migrating
format: 2
title: POLC bridge managers must rotate keys before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A manager key stops signing once its account takes real code; managers can replace a key with changeManager
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  name: POLCBridgeTransfers
  code: verified
  code_url: https://etherscan.io/address/0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a manager's key with changeManager before its account takes real code, so at least one manager still
  signs with ECDSA.
evidence_level: source
checks:
- id: recover
  source: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  file: POLCBridgeTransfers.sol
  line: 317
  has: address mSigner = ECDSA.recover(ECDSA.toEthSignedMessageHash(_taskHash), _sig);
  says: the approval signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  file: POLCBridgeTransfers.sol
  line: 318
  has: require(mSigner == managers[0] || mSigner == managers[1] || mSigner == managers[2]
  says: the recovered address must be one of the three stored managers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  file: POLCBridgeTransfers.sol
  line: 319
  has: require(mSigner != msg.sender
  says: the signer must be a manager other than the caller
  for:
  - action
  - evidence-1
  - what
- id: ismgr
  source: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  file: POLCBridgeTransfers.sol
  line: 248
  has: require(managers[0] == msg.sender || managers[1] == msg.sender || managers[2] == msg.sender
  says: the caller of a setter must be a manager, checked by msg.sender
  for:
  - what
- id: rotate
  source: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  file: POLCBridgeTransfers.sol
  lines:
  - 324
  - 329
  has: managers[_index] = _manager;
  says: changeManager replaces a manager after another manager's approval
  for:
  - action
  - justification
  - what
- id: m0
  call: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  fn: managers(uint8)(address)
  args:
  - 0
  is: '0x00d6e1038564047244ad37080e2d695924f8515b'
  says: the first manager at the block
  for:
  - what
- id: m1
  call: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  fn: managers(uint8)(address)
  args:
  - 1
  is: '0xea50ce6ebb1a5e4a8f90bfb35a2fb3c3f0c673ec'
  says: the second manager at the block
  for:
  - what
- id: m2
  call: '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  fn: managers(uint8)(address)
  args:
  - 2
  is: '0xb1a951141f1b3a16824241f687c3741459e33225'
  says: the third manager at the block
  for:
  - what
- id: c0
  code: '0x00d6e1038564047244ad37080e2d695924f8515b'
  is: empty
  says: the first manager has no code
  for:
  - notes
- id: c1
  code: '0xea50ce6ebb1a5e4a8f90bfb35a2fb3c3f0c673ec'
  is: empty
  says: the second manager has no code
  for:
  - notes
- id: c2
  code: '0xb1a951141f1b3a16824241f687c3741459e33225'
  is: empty
  says: the third manager has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: polc
  call: '0xaa8330fb2b4d5d07abfe7a72262752a8505c6b37'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51'
  is: 0
  says: the contract holds no POLC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0a0b052d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: POLCBridgeTransfers changes its vaults, fees and managers when one of three stored managers calls
    and a different manager signs with ECDSA (no ERC-1271 path); changeManager replaces a manager''s key. Re-rated
    LOW to INFORMATIONAL, PQ-17: a manager loses only its signature by taking real code. Holds no ETH and no POLC.
    Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyApproval (POLCBridgeTransfers.sol:315-322) recovers with ECDSA and needs another stored manager; changeManager (324-329) rotates; managers codeless, taskIndex 1 at block"
  claims: "2505d56a75293d37ee93ca5551534e69631bb399658271c2b78a802abb6bc949"
related: []
---

## What happens

Three stored managers change this bridge's vaults, fees and managers: one manager calls, and a different manager signs with ECDSA. A manager whose account takes real code can still call, but its signature stops counting; an EIP-7702 delegation keeps working. The contract holds no ETH and no POLC.

## Evidence

- [verifyApproval](https://etherscan.io/address/0x0a0b052d93eaa7c67f498fb3f8d9f4f56456ba51#code) recovers the signature with ECDSA and requires a stored manager other than the caller.

## Reviewer notes

### Mechanism

setBankVault, setFeesVault, setFee, setProfitsContract, setGasFee and changeManager (lines 280-330) are isManager (msg.sender is one of managers[0..2], line 248) and call verifyApproval (lines 315-322): it recovers an EIP-191 signature over keccak(value, taskIndex, id) with ECDSA, requires the signer to be one of the three stored managers and not the caller, and marks the task executed. changeManager writes managers[_index] (line 329). At the block the managers are 0x00d6e103..., 0xea50ce6e... and 0xb1a95114..., all without code; taskIndex is 1. bridgeSend needs no signature: it sends the ETH fee to bankVault and pulls POLC from the sender straight to feesVault (lines 274-275), so the contract keeps nothing. If a manager's account takes real code, it can still call as msg.sender but cannot be the co-signer; changes stop only once no manager other than the caller can sign with ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a manager with code: verifyApproval has none (lines 315-322).
- Ruled out: a setter without a signature: every setter and changeManager calls verifyApproval (lines 280-330); bridgeSend changes no setting.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.
- Ruled out: managers already with code: all three manager addresses have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: bridgeSend sends fees and tokens straight to the vaults with no signature, so the managers' signatures change only their own settings: covered, and it returns to fixed/.
