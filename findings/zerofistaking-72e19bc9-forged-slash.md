---
id: zerofistaking-72e19bc9-forged-slash
format: 2
title: "Forged votes cost a bridge node its bond and pay a tenth of it to the forger"
status: confirmed
severity: HIGH
justification: "One forged node key takes that node's bond; nobody can change the check, and a bond is locked for about a year."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-31
block: 26750000
contract:
  address: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  name: "ZeroFiStaking"
  project: zerofi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a staking contract that checks post-quantum votes, and have nodes move their bonds there once the lock ends."
evidence_level: executed
checks:
- id: "forged"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000004400000000000000000000000005f7032ea0f11cad228655a99aaa522b859e11c5800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000072e19bc94e0ec5eacd9a8589ce50faa1c67e84580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002842e674f5e010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000000000180010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041148e1d8c9657fbe7fafa06a715d4c3398402746c7a63cc1205cac6d284d6970f3365d9cc20abfb9e572b07ceb59dbe84ef41ac3ebb2ce7ca04f9676b6c328c391c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d925774e716b680215cbcfc197286824b38c32675207d67419243cae4dcd041a371d9513e46d1ad5829334e28469b797eaaed89c5fb1dd047973568b3877e6371c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f7032ea0f11cad228655a99aaa522b859e11c5800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000"
  override:
    "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458":
      stateDiff:
        "0xf46b8ea0c471c44d16b9b7412f103618a1aaf992f82777192fa7dd74f5e85904": "0x0000000000000000000000000000000000000000000000000000000000000002"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000152d02c7e14af6800000"
  says: "a test key given a place as a node: two conflicting votes signed with it pay the caller 100,000 ZFI"
  for: [what, evidence-2, justification, notes]
- id: "forged-refused"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  data: "0x2e674f5e010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa0000000000000000000000000000000000000000000000000000000000000180010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041148e1d8c9657fbe7fafa06a715d4c3398402746c7a63cc1205cac6d284d6970f3365d9cc20abfb9e572b07ceb59dbe84ef41ac3ebb2ce7ca04f9676b6c328c391c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d925774e716b680215cbcfc197286824b38c32675207d67419243cae4dcd041a371d9513e46d1ad5829334e28469b797eaaed89c5fb1dd047973568b3877e6371c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xdfc19f8e"
  says: "the same two votes are refused when that key is not a node"
  for: [notes]
- id: "recover"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  line: 291
  has: "ECDSA.recoverCalldata(hashConsensusVote(a), sigA)"
  says: "each vote's signer is the account its ECDSA signature recovers to"
  for: [what, evidence-1, notes]
- id: "same-signer"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  lines: [291, 292]
  has: "ECDSA.recoverCalldata(hashConsensusVote(a), sigA)"
  says: "the two votes must be signed by one account, and nothing else is asked"
  for: [what, evidence-1]
- id: "pays"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  line: 314
  has: "safeTransfer(msg.sender, reward);"
  says: "the caller is paid a tenth of the bond"
  for: [what, evidence-2, justification]
- id: "burns"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  line: 315
  has: "zfi.burn(burned);"
  says: "the rest of the bond is burned"
  for: [what, evidence-2, justification]
- id: "node"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "isBonded(address)(bool)"
  args: ["0x19c59aadb7a604707c3103d151678b9e9f54a33b"]
  is: true
  says: "this node's bond is held at the block"
  for: [what, notes]
- id: "node-key-seen"
  tx: "0x40c65e73cbb58fb61ec084a0eb73eca4b71e3b54c41fc03bc36cc7dce1da2cd7"
  to: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  ok: true
  says: "that node staked with its own transaction, so its public key can be read from the chain"
  for: [what, evidence-3, notes]
- id: "bond"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "BOND()(uint256)"
  is: "1000000000000000000000000"
  says: "each node's bond is 1,000,000 ZFI"
  for: [what, evidence-3, notes]
- id: "bonds"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "totalBonds()(uint256)"
  is: "4000000000000000000000000"
  says: "four bonds are held at the block"
  for: [evidence-3, notes]
- id: "held-back"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  line: 268
  has: "if (!registry.isReleasable(msg.sender)) revert RegistryHold();"
  says: "the registry decides whether a node may take its bond back"
  for: [notes, justification]
- id: "links"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  lines: [205, 206]
  has: "if (address(registry) != address(0)) revert AlreadyLinked();"
  says: "the deployer's link to the registry is set once"
  for: [notes, action, justification]
- id: "bridge-link"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  lines: [215, 216]
  has: "if (address(zxmr) != address(0)) revert AlreadyLinked();"
  says: "the deployer's link to the bridge is set once"
  for: [notes, action, justification]
- id: "stake-pull"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  line: 245
  has: "IERC20(address(zfi)).safeTransferFrom(msg.sender, address(this), BOND);"
  says: "a node pays its own bond in when it stakes"
  for: [what, notes, whose]
- id: "registry-linked"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "registry()(address)"
  is: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  says: "the staking contract is linked to the custody registry"
  for: [notes, justification, action]
- id: "bridge-linked"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "zxmr()(address)"
  is: "0xb178334f11443eda251a9b7afd185fdd60b0307e"
  says: "the staking contract is linked to the zXMR bridge token"
  for: [what, notes, justification]
- id: "bridge-name"
  call: "0xb178334f11443eda251a9b7afd185fdd60b0307e"
  fn: "name()(string)"
  is: "ZeroFi Wrapped Monero"
  says: "the linked token is the wrapped Monero bridge token"
  for: [what, notes]
- id: "nodes-bonded"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "bondedMask(address[])(uint256)"
  args: [["0x19c59aadb7a604707c3103d151678b9e9f54a33b", "0x832e12fa84757b548f8b68e83fa19af94dbdb114", "0xb84fddae1c61b2bc7a9145a6467dc5e397c1066a", "0xdb2e7a1ca6b0b9d7713453bc70aa508ad1724ba2"]]
  is: 15
  says: "all four nodes that staked are still bonded at the block"
  for: [evidence-3, notes]
- id: "staked-logs"
  logs: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  topic: "0xc10eda9214eb8d9a694c9097e5eafa7f9acb55ff6e850b37728fe2c32c1b3bac"
  from: 26650000
  to: 26750000
  count: 4
  says: "four Staked events were logged, one per node"
  for: [evidence-3, notes]
- id: "member-held"
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: "isReleasable(address)(bool)"
  args: ["0x19c59aadb7a604707c3103d151678b9e9f54a33b"]
  is: false
  says: "the registry refuses to release a committee member's bond"
  for: [notes, justification]
- id: "member-held-2"
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: "isReleasable(address)(bool)"
  args: ["0x832e12fa84757b548f8b68e83fa19af94dbdb114"]
  is: false
  says: "the registry refuses to release a second committee member's bond"
  for: [notes, justification]
- id: "member-held-3"
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: "isReleasable(address)(bool)"
  args: ["0xb84fddae1c61b2bc7a9145a6467dc5e397c1066a"]
  is: false
  says: "the registry refuses to release a third committee member's bond"
  for: [notes, justification]
- id: "member-held-4"
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: "isReleasable(address)(bool)"
  args: ["0xdb2e7a1ca6b0b9d7713453bc70aa508ad1724ba2"]
  is: false
  says: "the registry refuses to release a fourth committee member's bond"
  for: [notes, justification]
- id: "registry-tip"
  call: "0x0c526f7fe895391e7a509b71d560d73a5c724409"
  fn: "tip()(bytes32,uint64,uint64,uint16)"
  is: ["0x96d0aa24c80e90c2a0f910a6a4f295e60d624276ad610ec7a01a27fb608fe5de", 0, 1, 4]
  says: "the registry is on its first roster of four, never replaced"
  for: [notes, justification]
- id: "pool"
  logs: "0x5f7032ea0f11cad228655a99aaa522b859e11c58"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000026a2ad083898875450237afc216ebc02221594ef", "0x00000000000000000000000072e19bc94e0ec5eacd9a8589ce50faa1c67e8458"]
  from: 26650000
  to: 26750000
  count: 1
  has: "14adf4b7320334b90000000"
  says: "the deployer sent the 400,000,000 ZFI reward pool before the nodes staked"
  for: [notes, whose, justification]
- id: "team"
  ref: "https://github.com/Zerofi-io/znode/blob/c59ed5b2d59161db67aafd05fa71cd5289c4c3d8/docs/whitepaper.md#L3"
  says: "ZeroFi's own whitepaper names the ZeroFi team and its four contracts"
  for: [project]
- id: "token-name"
  call: "0x5f7032ea0f11cad228655a99aaa522b859e11c58"
  fn: "name()(string)"
  is: "ZeroFi"
  says: "the bond token is named ZeroFi"
  for: [project, notes]
- id: "no-owner"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner"
  for: [justification, action, admin, notes]
- id: "no-upgrade"
  selector: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, action, upgradeable, notes]
- id: "no-upgrade-call"
  selector: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, action, upgradeable, notes]
- id: "no-pause"
  selector: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "pause()"
  absent: true
  says: "it has no pause function"
  for: [justification, action, upgradeable, notes]
- id: "lock"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "lockBlocks()(uint64)"
  is: 2628000
  says: "a bond is locked for 2,628,000 blocks after it is staked, about a year"
  for: [justification, action, notes]
- id: "lock-line"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  lines: [266, 267]
  has: "if (block.number < uint256(n.stakedAt) + lockBlocks) revert TooEarly();"
  says: "no bond is paid back before the lock and the wait have passed"
  for: [justification, notes]
- id: "wait"
  call: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  fn: "drainBlocks()(uint64)"
  is: 7200
  says: "blocks between asking to leave and being paid"
  for: [notes]
- id: "slash-in-wait"
  source: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  file: "src/ZeroFiStaking.sol"
  line: 295
  has: "if (n.status != Status.Listed && n.status != Status.Exiting) revert NoBond();"
  says: "a node that waits to leave can still lose its bond"
  for: [notes]
- id: "exit-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/993707336c1b8ad2dd5c903c851844c0c4da4904/staking-exits/README.md"
  says: "on a fork: forged votes take the bond while its node waits to leave; a committee member is refused after the lock too"
  for: [justification, action, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d28f-daa6-77f7-82c4-598ce697d4f3, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,750,000: two conflicting votes recover one bonded node and pay a tenth; lock, wait and the committee hold the bond; no owner, upgrade or pause; the bonds are the nodes' own."
  claims: "f430b6c411e6ceef0a25a92fe98e7841811154c7ec0ef0da78c6346429366fab"
related:
- custodyregistry-0c526f7f-committee-quorum
- custodyregistry-0c526f7f-rotate-signer-before-migrating
---

## What happens

This contract holds the bonds of a Monero bridge's nodes. Whoever shows two conflicting votes signed by one node takes a tenth of its bond, and the rest is burned. The votes are checked with ECDSA. A quantum attacker who derives a node's key signs both votes itself.

## Evidence

- [slash](https://etherscan.io/address/0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458#code) asks only that one account signed two different votes for the same round, and recovers that account with ECDSA.
- It pays [the caller a tenth and burns the rest](https://etherscan.io/address/0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458#code): with a test key as a node, two made-up votes paid 100,000 ZFI.
- Four nodes have 1,000,000 ZFI each in it. They staked [from the accounts that sign](https://etherscan.io/tx/0x40c65e73cbb58fb61ec084a0eb73eca4b71e3b54c41fc03bc36cc7dce1da2cd7), so their public keys are on chain.

## Reviewer notes

### Mechanism

slash has no caller check, no round window and no cap per round: it takes two conflicting consensus votes and their signatures, recovers both signers, requires one account and a held bond, and pays and burns (lines 284 to 316). OpenZeppelin's ECDSA reverts on an invalid signature. The node is barred from staking again; delegators keep their money and the reward ZFI stays. The forger gains a tenth; the node's operator loses all of it. ZFI has no price here, so amounts are in units.

Who can fix it: nobody. There is no owner, upgrade or pause; the deployer's links to the registry and the bridge are one-time and both set. Moving the node account to code does not help: its old key still signs votes. Leaving comes too late: a bond is locked about a year and none can leave before block 29,287,332 (about 18 December 2027); then the node waits 7,200 blocks, and forged votes still take the bond while it waits. All four nodes are on the bridge's committee, and a member can't take its bond until a quorum of the committee's signatures replaces it; it has not been replaced.

Rated HIGH (census on #7316): the key can't be changed, and the lock and the wait keep the bond within a forger's reach; not CRITICAL, since each key reaches only its own operator's bond.

### Checks

- eth_getCode at block 26,750,000: 14,102 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,750,000: no answer
- Etherscan for 0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458: verified, name ZFIStaking
- Nodes: four accounts staked at blocks 26,659,332 to 26,659,360, all still bonded; totalBonds 4,000,000 ZFI.
- Slash: external, no caller check, no round window, no cap per round; votes share ledger, height, round and kind and differ in block hash; a held bond is required.
- Exit: release needs the 2,628,000-block lock and the 7,200-block wait; earliest leave 26,659,332 + 2,628,000 = 29,287,332. All four nodes are on the registry's first roster, which refuses release until replaced; not replaced.
- Whose: the bonds are the nodes' own; the rest is the reward pool the deployer sent. ZFI is unpriced, so value.usd is 0 and whose is operator.
- Team: ZeroFi; the bond token is named ZeroFi and ZeroFi's whitepaper names the team.
- value at block 26,750,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: doing it today. A vote counts only for the account its signature recovers to, an invalid signature is refused, and the votes carry this contract's address.
- The run gives a test account a node's place in storage for one read-only call; no real node's key is used.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26750000.
- 2027-01-01: the way out read and run on a fork; HIGH by the census on #7316; rating question closed.
- 2027-01-01: node set, slash guards, exit, registry hold, value and team read.
