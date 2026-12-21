---
id: keeperregistry2-0-d746f360-rotate-signer-before-migrating
format: 2
title: Automation registry signers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer moves to real code; the owner can replace the signer set with setConfig first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  name: KeeperRegistry2_0
  code: verified
  code_url: https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code
  copies: 1
  admin: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
value:
  usd: 18435
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner call setConfig to replace a signer key before that signer's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 154
  has: _verifyReportSignature(reportContext, rawReport, rs, ss, rawVs);
  says: transmit verifies the report signatures with _verifyReportSignature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 705
  has: signerAddress = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 707
  has: if (!signer.active) revert OnlyActiveSigners();
  says: the recovered address must be an active stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: setcfg
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 279
  has: function setConfig(
  says: setConfig sets the signers and transmitters
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 286
  has: ) external override onlyOwner {
  says: setConfig is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: newsigners
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistry2_0.sol
  line: 317
  has: 's_signers[signers[i]] = Signer({active: true, index: uint8(i)});'
  says: setConfig marks each new signer active
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  fn: owner()(address)
  is: '0xcc4b5b07316Be81ED6edB44Ca61E4CaB28A1950D'
  says: the owner is this Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
  fn: getThreshold()(uint256)
  is: '4'
  says: the owner Safe needs four owner signatures, so it is live and not a dead address
  for:
  - evidence-2
- id: funds
  source: '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  file: src/v0.8/automation/2_0/KeeperRegistryLogic2_0.sol
  line: 212
  has: s_upkeep[id].balance = upkeep.balance + amount;
  says: addFunds credits LINK that its sender deposits to that upkeep's own balance
  for:
  - notes
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd746f3601ea520baf3498d61e1b7d976dbb33310'
  is: '2010077007591292164992'
  says: the registry holds about 2,010 LINK
  for:
  - notes
- id: idle-1916-old
  nonce: '0x1916cd78cc243e631edfea853dfa85989dcc5edd'
  at: 25788999
  is: 13922
  says: first transmitter's transaction count 90 days before the block
  for:
  - what
- id: idle-1916-now
  nonce: '0x1916cd78cc243e631edfea853dfa85989dcc5edd'
  is: 13922
  says: 'same count at the block: no transaction in 90 days'
  for:
  - what
- id: idle-476e-old
  nonce: '0x476e1cd47944e6ec43b1fdae606c312544c79569'
  at: 25788999
  is: 12305
  says: fifth transmitter's count 90 days before the block
  for:
  - what
- id: idle-476e-now
  nonce: '0x476e1cd47944e6ec43b1fdae606c312544c79569'
  is: 12305
  says: same count at the block
  for:
  - what
- id: idle-9ae2-old
  nonce: '0x9ae266da46f55b48bd85b18b441fec15ca07eb8b'
  at: 25788999
  is: 11577
  says: sixth transmitter's count 90 days before the block
  for:
  - what
- id: idle-9ae2-now
  nonce: '0x9ae266da46f55b48bd85b18b441fec15ca07eb8b'
  is: 11577
  says: same count at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d746f360, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/dormancy: the registry looks idle (no transmitter sent a transaction in the 90 days to
    the block, upkeeps last performed around block 23.946M); the card must say it is dormant and the owner can restart
    it; whose: ''users'' is not established; the 2,010 LINK is not the five upkeeps'' balances (0.0125 LINK); say
    mixed or leave empty (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Chainlink Automation registry 2.0 (verified): transmit verifies report signatures with ecrecover
    against stored signers (KeeperRegistry2_0.sol 154, 705), no ERC-1271 selector; signers are plain accounts; the
    owner Safe replaces them with setConfig. The refuter objected to ''users'' funds'' (the 2,010 LINK held is not
    shown to be upkeep balances): whose is now unset; and to the missing idleness: I added a sentence with the refuter''s
    nonce checks (three transmitters sent nothing in the 90 days to the block; nine of ten per the refuter). INFORMATIONAL
    PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transmit recovers signers by ecrecover (KeeperRegistry2_0.sol:705-707); onlyOwner setConfig (286, 317) replaces them; owner Safe threshold 4; all checks ok"
  claims: "5d201c0da2ab2a35280e0e02a2ff6b0ab840e72852938b4c9b044a8c3a4b8235"
related: []
---

## What happens

Chainlink Automation registry 2.0 acts on reports signed by stored signers (ECDSA). A report from a signer whose account took real code is rejected; an EIP-7702 delegation still works. The owner Safe can replace the signers with setConfig. Three transmitters sent nothing in the 90 days to the block.

## Evidence

- [_verifyReportSignature](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) recovers each signer with ecrecover and reverts unless it is an active signer.
- [setConfig](https://etherscan.io/address/0xd746f3601ea520baf3498d61e1b7d976dbb33310#code) is onlyOwner and installs a new signer set; the owner is a Safe multisig.

## Reviewer notes

### Mechanism

transmit (KeeperRegistry2_0.sol, line 154) calls _verifyReportSignature once the report passes the early checks. It recovers each signature with ecrecover (line 705), looks the result up in s_signers and reverts with OnlyActiveSigners unless it is active (line 707). Under EIP-8151 a signer account with real code recovers nothing, so a report carrying its signature reverts. setConfig (onlyOwner, line 286) deletes the old signers and stores the new ones (line 317). The owner at the block is a Safe. Whose money: the 2,010 LINK held is not shown to be users' upkeep balances (the five active upkeeps hold about 0.0125 LINK and the ten current transmitters are owed 0), so whose is left unset. Nine of the ten transmitters sent no transaction in the 90 days to the block; the card names only the three whose nonces are checked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifyReportSignature (lines 691-714) has none.
- Ruled out: a fixed gas amount for the recovery: ecrecover is a plain call that forwards all gas, so no sender-gas or gas-constant issue.
- Ruled out: an unused copy: no copies; the address is called itself and holds LINK.
- Ruled out: the owner path is closed: owner() is a live Safe, not zero or dead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
