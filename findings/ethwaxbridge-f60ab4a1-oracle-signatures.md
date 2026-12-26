---
id: ethwaxbridge-f60ab4a1-oracle-signatures
format: 2
title: ETHWAX bridge releases RFOX on three oracles' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: "Forged oracle keys drain the RFOX held; the owner can hand the oracles to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080"
  name: "ETHWAXBRIDGE"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd97d6cf68de297c9a6b43e6849f9b60e47372114"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the signer setting to a contract that checks post-quantum signatures and approves a one-time signer for each payout."
evidence_level: source
checks:
- id: recover
  source: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  file: contracts/ETHWAXBRIDGE.sol
  line: 202
  has: address potential = _getSigner(message, signatures[i]);
  says: claim recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  file: contracts/ETHWAXBRIDGE.sol
  line: 39
  has: function regOracle
  says: regOracle changes who may sign
  for:
  - justification
  - notes
- id: thr
  call: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  fn: threshold()(uint8)
  is: 3
  says: a claim needs three valid oracle signatures
  for:
  - what
  - evidence-1
  - justification
- id: in-list
  source: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  file: contracts/ETHWAXBRIDGE.sol
  line: 205
  has: if (oracles[potential] && !signed[td.id][potential]) {
  says: only stored oracles count, once each
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  file: contracts/ETHWAXBRIDGE.sol
  line: 284
  has: rfox.safeTransfer(to, amount);
  says: a claim transfers the RFOX out to the recipient the signed data names
  for:
  - what
  - evidence-2
- id: dep
  source: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  file: contracts/ETHWAXBRIDGE.sol
  line: 273
  has: rfox.safeTransferFrom(from, address(this), amount);
  says: bridge pulls the depositor's own RFOX in
  for:
  - whose
  - what
- id: held
  call: '0xa1d6df714f91debf4e0802a542e13067f31b8262'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  is: 3539272000000000000000000
  says: the bridge holds 3,539,272 RFOX at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: locked
  call: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  fn: totalLocked()(uint256)
  is: 3539272000000000000000000
  says: all of the held RFOX is counted as users' locked deposits
  for:
  - whose
  - notes
- id: no-proxy
  storage: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
- id: rescue-refuses
  source: '0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080'
  file: contracts/ETHWAXBRIDGE.sol
  line: 262
  has: 'require(tokenAddress != rfox, "Token locked");'
  says: 'the owner''s token rescue refuses RFOX, the token users lock'
  for: [justification, notes]
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_ethwaxbridge_f60ab4a1 passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim counts stored oracles once each per id until threshold three, then releases RFOX to the signed recipient; no proxy or upgrade"
  claims: "27c74cabe846597897239f3ae7ee1278b654c12f3b189fe302cb02b20153b73a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (ETHWAXBRIDGE.sol 184-225) pays on three stored oracles' ECDSA signatures; my own fork run at 26,700,000 also paid out all 3,539,272 RFOX by the one-time-signer route, so MEDIUM holds."
  claims: "5c33982720d481ab35f4d35ae3a338fd437ada3931daf8f63929190d11c4f59b"
related: []
---

## What happens

The bridge holds 3,539,272 RFOX, all of it users' locked deposits. claim, open to anyone, releases RFOX to the address the signed data names once three of the stored oracles' ECDSA signatures pass. Forging three oracle keys drains the bridge.

## Evidence

- [claim](https://etherscan.io/address/0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080#code) recovers each signature with ECDSA and needs three addresses on the stored oracle list, once each.
- [release](https://etherscan.io/address/0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080#code) transfers the RFOX out to the recipient the signed data names.
- The bridge holds 3,539,272 [RFOX](https://etherscan.io/token/0xa1d6df714f91debf4e0802a542e13067f31b8262) at the block, all counted as locked deposits.

## Reviewer notes

### Mechanism

bridge (ETHWAXBRIDGE.sol 120-131) pulls the depositor's RFOX in (273) and adds it to totalLocked. claim (184-225) is external with no modifier: it decodes the signed data (188), recovers each signature with ECDSA (202) and counts it only when the signer is a stored oracle and has not signed this claim (205-207), then needs threshold, three (215-218), and releases the RFOX to the named recipient (220, 282-287). At block 26,600,000 the bridge holds 3,539,272 RFOX, all of it totalLocked, users' deposits (the value tool prices no RFOX, so value.usd stays 0). The code is immutable: no proxy, no upgrade selector. regOracle (39) and updateThreshold (227) are onlyOwner and install other ECDSA keys. The held RFOX has a way out to a new deployment: three oracle signatures verify a claim naming any recipient, and release pays it by safeTransfer (284). Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the owner can hand its ownership, and with it regOracle, unregOracle and updateThreshold, to a new contract that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: the six registered oracles are removed and all 3,539,272 RFOX paid out, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused.

### Checks

- eth_getCode at block 26,600,000: 6,552 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xd97d6cf68de297c9a6b43e6849f9b60e47372114
- Sourcify/Blockscout for 0xf60ab4a139fca6bb30b20c5ac5bbbff64bf1b080: verified, name ETHWAXBRIDGE
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds 3,539,272 RFOX at block 26,600,000 (the tool prices no RFOX, so value.usd stays 0).
- regOracle and updateThreshold install only ECDSA keys, but run from a contract with a post-quantum check they set a one-time signer for each payout (the fork run).
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1638 against verified source; backed immutability with checks and tied the evidence and action to their checks.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
