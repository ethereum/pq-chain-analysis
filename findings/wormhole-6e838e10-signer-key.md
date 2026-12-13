---
id: wormhole-6e838e10-signer-key
format: 2
title: Wormhole-named token bridge pays out reserves on one signer's ECDSA key
status: confirmed
severity: MEDIUM
justification: One forged signer key pays out the token reserve; no upgrade, so a new contract is the fix.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x6e838e10e3377576be7290dab0b1dd1f6528562f"
  name: "Wormhole"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6e838e10e3377576be7290dab0b1dd1f6528562f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x68ea31abdc938fa8ee3d32631280aaa81b43a060"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum receipt signatures and have the signer pay the reserve out to it through receipts.
evidence_level: source
checks:
- id: recover
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 153
  has: return signerAddr == _receiptID.toEthSignedMessageHash().recover(_signature);
  says: the receipt signature is recovered with ECDSA and compared with the stored signer
  for:
  - what
  - evidence-1
  - justification
- id: verifyuse
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 107
  has: if (!verifyReceiptID(receiptID, signature)) {
  says: claim requires that signature check
  for:
  - what
  - evidence-1
- id: signer
  call: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  fn: signerAddr()(address)
  is: '0x849d88B9002a9845a28Eaa390401684956D7331e'
  says: the signer at the block
  for:
  - notes
- id: pay
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 113
  has: IERC20(tokenAddr).transfer(_msgSender(), receiptAmount);
  says: a signed receipt pays the reserve token to the caller
  for:
  - what
  - evidence-2
  - justification
- id: deposit
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 136
  has: IERC20(tokenAddr).transferFrom(_msgSender(), address(this), amount);
  says: users deposit the token to cross to another bridge
  for:
  - whose
  - evidence-2
- id: delay
  call: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  fn: delay()(uint64)
  is: 0
  says: receipts can be claimed with no delay
  for:
  - notes
- id: setter
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 80
  has: function setSigner(address _v) external payable onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: noupgrade
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 22
  has: contract Wormhole is Ownable, ReentrancyGuard {
  says: the contract inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
- id: token
  call: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  fn: tokenAddr()(address)
  is: '0xd2d3948d13c1ecceeb9d71a29cc3337e50bc4447'
  says: the reserve token is 0xd2d3948d13c1ecceeb9d71a29cc3337e50bc4447
  for:
  - what
- id: tokensymbol
  call: '0xd2d3948d13c1ecceeb9d71a29cc3337e50bc4447'
  fn: symbol()(string)
  is: SMRF
  says: that token is SMRF
  for:
  - what
- id: notpaused
  call: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: ownerfns
  source: '0x6e838e10e3377576be7290dab0b1dd1f6528562f'
  file: project:/contracts/Wormhole.sol
  line: 88
  has: function flipPaused() external payable onlyOwner {
  says: the owner's functions are setSigner, setDelay and flipPaused; none moves the token
  for:
  - action
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim pays the reserve on one stored ECDSA signer (Wormhole.sol:107,113,153); setSigner keeps ECDSA, no upgrade, not paused at block \u2014 PQ-4 fits"
  claims: "df084738a70d4f99dece13c8a99940e1fcf22f6be22acae961bc2bbcd0b04307"
related: []
---

## What happens

This bridge holds a reserve of the SMRF token that users deposit to cross chains, and claim pays a receipt's amount to the caller when one stored signer signs the receipt with ECDSA. A quantum attacker who derives the signer key can sign receipts that pay out the whole reserve to itself.

## Evidence

- [verifyReceiptID](https://etherscan.io/address/0x6e838e10e3377576be7290dab0b1dd1f6528562f#code) recovers the receipt signature with ECDSA and compares it with the stored signer.
- [claim](https://etherscan.io/address/0x6e838e10e3377576be7290dab0b1dd1f6528562f#code) then pays the receipt amount from the reserve to the caller; deposits fill the reserve.
- The [contract](https://etherscan.io/address/0x6e838e10e3377576be7290dab0b1dd1f6528562f#code) has no upgrade; setSigner installs only another ECDSA key.

## Reviewer notes

### Mechanism

claim (Wormhole.sol 92-116, when live) requires the reserve to cover the amount and the receipt delay (0) to have passed, builds the receipt id from amount, time, caller and bridge ids, refuses a used receipt, and requires verifyReceiptID (152-154: ECDSA over the eth-signed id, equal to signerAddr); then it transfers the token to the caller (113). deposit (118-) takes users' tokens in. setSigner (80), setDelay and flipPaused (84-90) are onlyOwner, and no owner function moves the token: only claim does, so a pause locks the reserve. At the block the bridge is not paused and its token is SMRF; the contract inherits Ownable and ReentrancyGuard, with no upgrade. It is not Wormhole's own bridge. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new contract, funded by signed receipts.

### Checks

- eth_getCode at block 26,600,000: 5,059 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x68ea31abdc938fa8ee3d32631280aaa81b43a060
- Sourcify/Blockscout for 0x6e838e10e3377576be7290dab0b1dd1f6528562f: verified, name Wormhole
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team; the name Wormhole is the contract's own and not that project's.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): token named, pause read, action corrected (no owner withdrawal); MEDIUM kept, confirmed.
