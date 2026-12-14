---
id: bridge-b66bbf23-mpc-key
format: 2
title: zkFair bridge executes transfers on its fixed MPC key's ECDSA signature
status: confirmed
severity: MEDIUM
justification: Forging the MPC key executes the handlers' deposits; the key cannot be replaced, so the fix is a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xb66bbf236ce102a1de692f2a034b9db245986671"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: rec
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: return signer == _MPCAddress;
  says: the recovered signer must equal the MPC address
  lines:
  - 424
  - 428
  for:
  - what
  - evidence-1
  - justification
- id: fixed
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();
  says: a set MPC key cannot be replaced
  lines:
  - 364
  - 367
  for:
  - justification
  - notes
  - evidence-3
  - action
- id: mpc
  call: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  fn: _MPCAddress()(address)
  is: '0xb2a240c6ceac75176d99287961f05ccb8db39a0e'
  says: the MPC key's address
  for:
  - what
  - notes
- id: mpccode
  code: '0xb2a240c6ceac75176d99287961f05ccb8db39a0e'
  is: empty
  says: the MPC address has no code
  for:
  - notes
- id: exec
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: Bridge.sol
  line: 336
  has: try depositHandler.executeProposal(proposals[i].resourceID, proposals[i].data) returns (bytes memory handlerResponse) {
  says: a signed batch executes each proposal on its handler, which holds the deposits
  for:
  - what
  - evidence-2
- id: no-upgrade
  selector: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function, so it cannot be swapped for a post-quantum verifier
  for:
  - action
  - justification
- id: unpaused
  call: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  fn: paused()(bool)
  is: false
  says: The bridge is not paused at the block
  for:
  - what
  - notes
- id: admin-exit
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  line: 235
  has: function adminWithdraw(
  says: an address the access-control contract allows can pull the handlers' funds
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeProposals (Bridge.sol:320) needs verify (410-429) = ECDSA recover == _MPCAddress; endKeygen (364-370) reverts once set; paused() false; no isValidSignature or timed exit."
  claims: "744388b613a543a91c04c50e7fb3523ff380dab38c760a47dc2f2ee7bd1682f2"
related: []
---

## What happens

The bridge executes incoming transfers through its handlers once its MPC key signs the proposal batch with ECDSA; the handlers hold the deposits. The MPC key is set once and cannot be replaced. Forging it executes whatever the handlers hold. The bridge is not paused.

## Evidence

- [verify](https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code) recovers the EIP-712 batch signature with ECDSA and requires the fixed MPC address.
- [executeProposals](https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code) then runs each proposal on its handler.
- [endKeygen](https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code) sets the MPC address only while it is zero, so the key cannot rotate.

## Reviewer notes

### Mechanism

executeProposals (Bridge.sol 320-344) requires verify (410-429), which recovers the EIP-712 signature over the batch with ECDSA and requires _MPCAddress, then runs each proposal on its handler (336), which releases the deposited tokens. endKeygen (364-370) sets _MPCAddress only while it is zero and reverts once set; refreshKey only emits an event, so the key cannot rotate. At block 26,600,000 the bridge itself holds about $0; the deposits its handlers hold are the exposure. The code is immutable: no proxy, no upgrade selector, and no way to replace the key. The access-control contract's allowed addresses can also pull the handlers' funds (adminWithdraw, 235-241), pause the bridge and change the access control (212), so the fix is a new deployment the admins or the MPC key move the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the admins or the MPC key's holder acting.

### Checks

- eth_getCode at block 26,600,000: 10,370 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xb66bbf236ce102a1de692f2a034b9db245986671: verified, name Bridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds about $0 at block 26,600,000; the deposits its handlers hold are the exposure.
- The MPC key cannot rotate; refreshKey only emits an event.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
