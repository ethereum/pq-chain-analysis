---
id: zfistaking-b9939dc6-forged-slash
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
  address: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  name: "ZFIStaking"
  project: zerofi
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101#code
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
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000004a00000000000000000000000003ece7b782024c85248998b6fae7758cf7009bfb700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000000000000000000000000000b9939dc65adcf5ea9d383b1f61b46f25ea6bb1010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002e4f2a02c420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041b461efbe9d32c424b0f02e693513e287d44bdedce603ee0f89176add207a36d56025c5e3871805f414d282dea825f9d6d8a53eb15041c07d1a8f470be56f68561b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ba7b7bb42e3f37410bb2d2a03228a0aa07ba960325d51915cc4e805ff70074d7a6ef68955c5f0decc3075a821c4a34d72d907312da6bd34b84d8f370d935ac21c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ece7b782024c85248998b6fae7758cf7009bfb700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000"
  override:
    "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101":
      stateDiff:
        "0xfb8f0cd559277cfeaca565a762caae63dd389f1dff279f1b1313b7a0702d532c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000152d02c7e14af6800000"
  says: "a test key given a place as a node: two conflicting votes signed with it pay the caller 100,000 ZFI"
  for: [what, evidence-2, justification, notes]
- id: "forged-refused"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  data: "0xf2a02c420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041b461efbe9d32c424b0f02e693513e287d44bdedce603ee0f89176add207a36d56025c5e3871805f414d282dea825f9d6d8a53eb15041c07d1a8f470be56f68561b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ba7b7bb42e3f37410bb2d2a03228a0aa07ba960325d51915cc4e805ff70074d7a6ef68955c5f0decc3075a821c4a34d72d907312da6bd34b84d8f370d935ac21c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x933dc8a0"
  says: "the same two votes are refused when that key is not a node"
  for: [notes]
- id: "recover"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  line: 326
  has: "a = ecrecover(digest, v, r, s); if (a == address(0)) revert BadSignature();"
  says: "a vote counts only for the account its ECDSA signature recovers to; an invalid one is refused"
  for: [what, evidence-1, notes]
- id: "same-signer"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  lines: [239, 240]
  has: "node = _recover(voteDigest(a), sa);"
  says: "the two votes must be signed by one account, and nothing else is asked"
  for: [what, evidence-1]
- id: "pays"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  line: 258
  has: "zfi.transfer(msg.sender, toCaller);"
  says: "the caller is paid a tenth of the bond"
  for: [what, evidence-2, justification]
- id: "burns"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  line: 259
  has: "zfi.burn(bond - toCaller);"
  says: "the rest of the bond is burned"
  for: [what, evidence-2, justification]
- id: "node"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "bondHeld(address)(bool)"
  args: ["0x5757115554b345caf45b1447f4d81f68702d9df5"]
  is: true
  says: "this node's bond is held at the block"
  for: [what, notes]
- id: "node-key-seen"
  tx: "0xab1f7057834303ac186240d3664290b245b77dbbd689d6addda59acc5ef9c9d0"
  to: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  ok: true
  says: "that node staked with its own transaction, so its public key can be read from the chain"
  for: [what, evidence-3, notes]
- id: "bond"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "bond()(uint256)"
  is: "1000000000000000000000000"
  says: "each node's bond is 1,000,000 ZFI"
  for: [what, evidence-3, notes]
- id: "bonds"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "bonded()(address[])"
  is: ["0x5757115554b345caf45b1447f4d81f68702d9df5", "0xfb6c443030d904060b2a81e385cb9e546ad995d9", "0x3558380ec0feb234c2ba1766c2ccec56ce9ace2f", "0x2f136bf25a3143253683639028243423a3627951", "0x12be2c42cbceaba278eba5855dc01d1590fcb951", "0x79237c13b98b1c75feec78efef6469accb229657", "0x7743c4596c04bb1267ad739ea2a8537b110c3017", "0x648bb9d73742185bbd7c316184d21e4feffa1470", "0x585f71587637cd171f768fd3a33d921e3b7b91ee", "0xa86af3f0ee3ee91be08f1f418210321c8b108871", "0x5b3c36b387cc4af30e80ee688e62ebecf0352c6a", "0x156da98e43f27aeff9905d5286c58058b8cb0b83", "0x96bba613180ea510a5f9b0f26b6531ecf4c8ca04", "0x5a021bb5a6b30814ca0606ad21a847d780f922d3", "0x23229d84099fee385fb06ddc357c703b009fd6aa", "0x36ff923055bda0a9abcbef1b01ecc5309912fd00", "0x26f7c2adc5cd2e4367cd6ade1e0b120b8ac6ea15", "0xf6b468d83e4be3e0204dea77e74ca5cf2b8950e0", "0x8913106af3778bf624b6a8c6cb0097da3478da61", "0xeab090ac55fbdf80fbe7dcaf54bc7d3edb35adc0"]
  says: "20 nodes have a bond here at the block"
  for: [evidence-3, notes]
- id: "held-back"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  line: 172
  has: "checkRelease(msg.sender)"
  says: "the registry decides whether a node may take its bond back"
  for: [notes, justification]
- id: "links"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  lines: [103, 104]
  has: "if (registry != address(0)) revert RegistrySet();"
  says: "the deployer's link to the registry is set once"
  for: [notes, action, justification]
- id: "token-link"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  lines: [108, 113]
  has: "if (zxmr != address(0)) revert ZxmrSet();"
  says: "the deployer's link to the token is set once"
  for: [notes, action, justification]
- id: "deployer-powers"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  lines: [90, 99]
  has: "function setAllowed(address[] calldata accounts, bool value) external {"
  says: "the deployer sets who may stake until it opens the contract to all"
  for: [notes, justification]
- id: "stake-pull"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  line: 148
  has: "zfi.transferFrom(msg.sender, address(this), bond);"
  says: "a node pays its own bond in when it stakes"
  for: [what, notes, whose]
- id: "registry-linked"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "registry()(address)"
  is: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  says: "the staking contract is linked to the custody registry"
  for: [notes, justification, action]
- id: "token-linked"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "zxmr()(address)"
  is: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  says: "the staking contract is linked to the zXMR bridge token"
  for: [what, notes, justification]
- id: "token-name"
  call: "0x6a704e4cf233269a77fed8fea9fa2f311a114338"
  fn: "name()(string)"
  is: "zXMR"
  says: "the linked token is the zXMR bridge token"
  for: [what, notes]
- id: "member-held"
  call: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  fn: "checkRelease(address)"
  args: ["0x5757115554b345caf45b1447f4d81f68702d9df5"]
  reverts_with: "0x80c756c1"
  says: "the registry refuses to release a committee member's bond"
  for: [notes, justification]
- id: "registry-epoch"
  call: "0xa59bc21366b4dd229353926f86f6a10c55212d36"
  fn: "tipEpoch()(uint64)"
  is: 0
  says: "the registry's committee has not been replaced"
  for: [notes, justification]
- id: "pool"
  logs: "0x3ece7b782024c85248998b6fae7758cf7009bfb7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000803ba3fd8c412d53ea2e9b7211d058545964bc6a", "0x000000000000000000000000b9939dc65adcf5ea9d383b1f61b46f25ea6bb101"]
  from: 26490000
  to: 26750000
  count: 1
  has: "14adf4b7320334b90000000"
  says: "the deployer sent the 400,000,000 ZFI reward pool before the nodes staked"
  for: [notes, whose, justification]
- id: "team"
  ref: "https://github.com/Zerofi-io/znode/blob/c59ed5b2d59161db67aafd05fa71cd5289c4c3d8/docs/whitepaper.md#L3"
  says: "ZeroFi's own whitepaper names the ZeroFi team and its four contracts"
  for: [project]
- id: "token-bond-name"
  call: "0x3ece7b782024c85248998b6fae7758cf7009bfb7"
  fn: "name()(string)"
  is: "ZeroFi"
  says: "the bond token is named ZeroFi"
  for: [project, notes]
- id: "no-owner"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner"
  for: [justification, action, admin, notes]
- id: "no-upgrade"
  selector: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, action, upgradeable, notes]
- id: "no-upgrade-call"
  selector: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, action, upgradeable, notes]
- id: "no-pause"
  selector: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "pause()"
  absent: true
  says: "it has no pause function"
  for: [justification, action, upgradeable, notes]
- id: "lock"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "lockBlocks()(uint64)"
  is: 2628000
  says: "a bond is locked for 2,628,000 blocks after it is staked, about a year"
  for: [justification, action, notes]
- id: "lock-line"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  lines: [170, 171]
  has: "if (block.number < stakedAt[msg.sender] + lockBlocks || block.number < exitAt[msg.sender] + drainBlocks) revert TooEarly();"
  says: "no bond is paid back before the lock and the wait have passed"
  for: [justification, notes]
- id: "wait"
  call: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  fn: "drainBlocks()(uint64)"
  is: 5263
  says: "blocks between asking to leave and being paid"
  for: [notes]
- id: "slash-in-wait"
  source: "0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101"
  file: "ZFIStaking.sol"
  line: 117
  has: "function bondHeld(address node) public view returns (bool) { return bondedIndex[node] != 0 || exitingIndex[node] != 0; }"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,750,000: kinds 1 and 2 recover one bonded node and pay a tenth; lock, wait and the registry hold the bond; no owner, upgrade or pause; the bonds are the nodes' own."
  claims: "6b8d97727d2659a01c65a6199c1e1ff45829064fc071f91e68293184eb7a9958"
related:
- custodyregistry-a59bc213-committee-quorum
- custodyregistry-a59bc213-rotate-signer-before-migrating
---

## What happens

This contract holds the bonds of a Monero bridge's nodes. Whoever shows two conflicting votes signed by one node takes a tenth of its bond, and the rest is burned. The votes are checked with ECDSA. A quantum attacker who derives a node's key signs both votes itself.

## Evidence

- [slash](https://etherscan.io/address/0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101#code) asks only that one account signed two different votes for the same round, and recovers that account with ECDSA.
- It pays [the caller a tenth and burns the rest](https://etherscan.io/address/0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101#code): with a test key as a node, two made-up votes paid 100,000 ZFI.
- Twenty nodes have 1,000,000 ZFI each in it. They staked [from the accounts that sign](https://etherscan.io/tx/0xab1f7057834303ac186240d3664290b245b77dbbd689d6addda59acc5ef9c9d0), so their public keys are on chain.

## Reviewer notes

### Mechanism

slash has no caller check, no round window and no cap per round: it takes two conflicting votes and their signatures (kind 1), or a signed freeze and a vote at a later height (kind 2), recovers both signers, requires one account and a held bond, and pays and burns (lines 234 to 261). The node is barred from staking again; delegators and the reward ZFI keep theirs. The forger gains a tenth; the operator loses the rest. ZFI has no price here, so amounts are in units.

Who can fix it: nobody. There is no owner, upgrade or pause. The deployer can link the registry and the token once, and while the contract is not open to all it can set who is allowed and open it to all; none of that changes the vote check or closes slash. Moving the node account to code does not help: its old key still signs votes. Leaving comes too late: a bond is locked about a year and none can leave before block 29,122,010 (25 November 2027); then the node waits 5,263 blocks, and forged votes still take the bond while it waits. A member of the bridge's committee can't take its bond until a quorum of the committee's signatures replaces it; it has not been replaced.

Rated HIGH (census on #7316): the key can't be changed, and the lock and the wait keep the bond within a forger's reach; not CRITICAL, since each key reaches only its own operator's bond.

### Checks

- eth_getCode at block 26,750,000: 14,749 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,750,000: no answer
- Sourcify for 0xb9939dc65adcf5ea9d383b1f61b46f25ea6bb101: verified, name ZFIStaking
- Nodes: twenty accounts bonded, staked at blocks 26,494,010 to 26,494,102, 1,000,000 ZFI each.
- Slash: external, no caller check, no round window, no cap per round; kinds 1 and 2 recover one account; a held bond is required.
- Exit: release needs the 2,628,000-block lock and the 5,263-block wait; earliest leave 26,494,010 + 2,628,000 = 29,122,010. The registry refuses a committee member's release until replaced; not replaced.
- Whose: the bonds are the nodes' own; the rest is the reward pool the deployer sent. ZFI is unpriced, so value.usd is 0 and whose is operator.
- Team: ZeroFi; the bond token is named ZeroFi and ZeroFi's whitepaper names the team.
- value at block 26,750,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: doing it today. A vote counts only for the account its signature recovers to, an invalid signature is refused, and the votes carry this contract's address.
- The run gives a test account a node's place in storage for one read-only call; no real node's key is used.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26750000.
- 2027-01-01: the way out read and run on a fork; HIGH by the census on #7316; rating question closed.
- 2027-01-01: node set, slash guards, exit, registry hold, value and team read.
