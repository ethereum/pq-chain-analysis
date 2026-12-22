---
id: taskregister-37a857e0-revealed-key
format: 2
title: "Vanity-address market reveals solvers' keys to a check others can void"
status: confirmed
severity: MEDIUM
justification: "A solver's revealed key can be given code first, voiding its reward; only a new deployment users move to fixes it."
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-20
block: 26673000
contract:
  address: "0x37a857e007ba6ae7862bc5ab1104dd4396de7950"
  name: "TaskRegister"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37a857e007ba6ae7862bc5ab1104dd4396de7950#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3550c1727fa664a94089140f32094de64c0e9967"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Deploy a version that checks the key without ecrecover, and have users move to it before new tasks are posted."
evidence_level: source
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29d20-3986-71c2-a9bb-d7ba3bf75111, Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: solveTask checks the revealed scalar through EC.publicKeyVerify, which uses ecrecover as curve arithmetic; the owner's move is a new deployment users must move to, so MEDIUM."
  claims: "e44d3e3f9c268fe40a2b9410fc34949efc11f1c9c9b3024d550e7f112e654c36"
related: []
checks:
- id: solve-check
  source: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  file: TaskRegister.sol
  line: 920
  has: 'require(ec.publicKeyVerify(_answerPrivateKey, publicXPoint, publicYPoint));'
  says: 'solveTask checks the revealed private key through the EC contract'
  for: [what, evidence-1]
- id: ecrecover-math
  source: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  file: TaskRegister.sol
  line: 201
  has: 'address signer = ecrecover(0, y1 % 2 != 0 ? 28 : 27, bytes32(x1), bytes32(mulmod(scalar, x1, m)));'
  says: 'the EC contract computes the address of the key with ecrecover used as curve arithmetic'
  for: [what, evidence-1, justification]
- id: ec-address
  call: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  fn: ec()(address)
  is: '0x14712c5a51d1c0a993c5f3df5de844e345f05a2b'
  says: 'the market uses the EC contract at 0x14712c5a'
  for: [what, notes]
- id: ec-live
  call: '0x14712c5a51d1c0a993c5f3df5de844e345f05a2b'
  fn: publicKeyVerify(uint256,uint256,uint256)(bool)
  args: ['1', '55066263022277343669578718895168534326250603453777594175500187360389116729240', '32670510020758816978083085130507043184471273380659243275938904335757337482424']
  is: true
  says: 'the deployed EC contract answers the key check through ecrecover at the block'
  for: [what, evidence-1]
- id: pays-solver
  source: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  file: TaskRegister.sol
  line: 943
  has: 'msg.sender.transfer(minerReward);'
  says: 'a solved task pays the solver its reward'
  for: [what, whose]
- id: latest-version
  call: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  fn: upgradableState()(bool,address,address)
  is: [false, '0x0000000000000000000000000000000000000000', '0x0000000000000000000000000000000000000000']
  says: 'the market is the latest version and not upgrading, so new tasks can be posted'
  for: [what, notes, action]
- id: tasks-open
  call: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  fn: tasksCount()(uint256)
  is: '0'
  says: 'no task is open at the block'
  for: [notes, evidence-2]
- id: owner
  call: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  fn: owner()(address)
  is: '0x3550c1727fa664a94089140f32094de64c0e9967'
  says: 'the owner, who can deploy a new version'
  for: [admin, justification, action]
- id: new-deployment
  source: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  file: TaskRegister.sol
  lines: [324, 329]
  has: 'IUpgradable(_prevVersion).startUpgrade();'
  says: 'a move starts by deploying a new contract, which freezes this market and names the new one'
  for: [justification, action, notes]
- id: next-version
  source: '0x37a857e007ba6ae7862bc5ab1104dd4396de7950'
  file: TaskRegister.sol
  lines: [335, 341]
  has: 'upgradableState.nextVersion = msg.sender;'
  says: 'the old market only records the new contract address; users must move to it'
  for: [justification, action, notes]
---

## What happens

This market pays a solver who reveals a private key whose point, added to the requester's, gives a Bitcoin vanity address. The key is checked with ecrecover as curve arithmetic, so anyone who sees it first can give its address code: the check then fails and the solver loses that reward.

## Evidence

- [solveTask](https://etherscan.io/address/0x37a857e007ba6ae7862bc5ab1104dd4396de7950#code) checks the revealed key through the EC contract, which computes its address with ecrecover.
- The [market](https://etherscan.io/address/0x37a857e007ba6ae7862bc5ab1104dd4396de7950) has no open task at the block, and new tasks can still be posted.

## Reviewer notes

### Mechanism

solveTask (TaskRegister.sol 910-948) takes the solver's private key in calldata, requires its top bits to match the sender (against plain front-running), and checks it with EC.publicKeyVerify (920), which calls ecmulVerify (197-203): ecrecover(0, v, Gx, k*Gx) must equal the address of the supplied public key. Under EIP-8151 that recovery returns nothing once the key's address has code, so anyone who sees k in the mempool can give that address an ECDSA-disabled delegation first; the solve then reverts for good and the solver must find another key, which can be voided the same way. Requesters have no refund path, so a task stays funded and unsolvable. The owner cannot change the EC check: ec is set only in the constructor. Moving the market means deploying a new TaskRegister with the old one as prevVersion (Upgradable 324-341, upgrade 794-844, endUpgrade sends the balance on); the old contract only records the new address, and users must post and solve at the new one.

### Checks

- eth_getCode at block 26,673,000: 16,734 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,673,000: 0x3550c1727fa664a94089140f32094de64c0e9967
- Sourcify/Blockscout/Routescan for 0x37a857e007ba6ae7862bc5ab1104dd4396de7950: verified, name TaskRegister
- value at block 26,673,000: 0.00 ETH + 0 priced tokens = $0
- All 6 tasks ever posted are solved (allTasksCount 6, tasksCount 0); the market holds no ETH at the block.
- Upgradable 324-341: a move is a new deployment; the old market only records nextVersion, and users must call the
  new address; ec is set only in the constructor (668-670), with no setter.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26673000.
- 2026-12-20: judged for #4068: PQ-35 (a revealed scalar checked as curve arithmetic), rated LOW for the owner's
  version move.
- 2026-12-22: confirmed for #4515: the owner's move is a new deployment users move to, not a setting the market's
  users read, so MEDIUM by the lead's #4068 ruling; the question is answered.
