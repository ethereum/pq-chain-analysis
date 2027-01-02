---
id: zfistaking-cab94c7f-forged-slash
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
  address: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  name: "ZFIStaking"
  project: zerofi
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcab94c7fa1af3276e62a65696df6df67127a116c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose: mixed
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
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000004a0000000000000000000000000efdf8c073dbe1905942cab36ccbff285f4f1476900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000000000000000000000000000cab94c7fa1af3276e62a65696df6df67127a116c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002e4f2a02c420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041681a5bd19defc1bd766b8df048acf34b7e1553a3430120eb92c3c4b7ce25977147d234572527cc1c54915c89c9369f9fe0f9628f49d2966ae2a771fe7a69e5df1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004131b92289aabd627729db33009e99c90843eca1ef1394cb95ffbaf0934d60aea80f589b2898e54a9fab8b59bbf4a00e0e8b512e0a3385e4c0a5c1caec8736ee131c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000efdf8c073dbe1905942cab36ccbff285f4f1476900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002470a08231000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000"
  override:
    "0xcab94c7fa1af3276e62a65696df6df67127a116c":
      stateDiff:
        "0xd25013317f104b1b23c8e6929796f648a642bc6e01d714ab6140b3e71440fbfd": "0x000000000000000000000000000001000000000000000000000000009739af01"
        "0xf46b8ea0c471c44d16b9b7412f103618a1aaf992f82777192fa7dd74f5e85904": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000152d02c7e14af6800000"
  says: "a test key given a place as a node: two conflicting votes signed with it pay the caller 100,000 ZFI"
  for: [what, evidence-2, justification, notes]
- id: "forged-refused"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  data: "0xf2a02c420000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa00000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041681a5bd19defc1bd766b8df048acf34b7e1553a3430120eb92c3c4b7ce25977147d234572527cc1c54915c89c9369f9fe0f9628f49d2966ae2a771fe7a69e5df1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004131b92289aabd627729db33009e99c90843eca1ef1394cb95ffbaf0934d60aea80f589b2898e54a9fab8b59bbf4a00e0e8b512e0a3385e4c0a5c1caec8736ee131c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x933dc8a0"
  says: "the same two votes are refused when that key is not a node"
  for: [notes]
- id: "recover"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  line: 439
  has: "if (signer == address(0)) revert BadSignature();"
  says: "a vote counts only for the account its ECDSA signature recovers to; an invalid one is refused"
  for: [what, evidence-1, notes]
- id: "same-signer"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  lines: [423, 424]
  has: "signer = _recover(voteDigest(a), sigA);"
  says: "the two votes must be signed by one account, and nothing else is asked"
  for: [what, evidence-1]
- id: "pays"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  line: 376
  has: "require(zfi.transfer(msg.sender, reward));"
  says: "the caller is paid a tenth of the bond"
  for: [what, evidence-2, justification]
- id: "burns"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  line: 377
  has: "zfi.burn(bond - reward);"
  says: "the rest of the bond is burned"
  for: [what, evidence-2, justification]
- id: "node"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "bondHeld(address)(bool)"
  args: ["0xac15a1b7fb6710bd98d7abac4627c7e8cc8b1ac9"]
  is: true
  says: "this node's bond is held at the block"
  for: [what, notes]
- id: "node-key-seen"
  tx: "0x8bdc91d116bcbbcbde7667b5301131c7ac3e3c12d4df9b12d3c59561f89af849"
  to: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  ok: true
  says: "that node staked with its own transaction, so its public key can be read from the chain"
  for: [what, evidence-3, notes]
- id: "bond"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "bond()(uint256)"
  is: "1000000000000000000000000"
  says: "each node's bond is 1,000,000 ZFI"
  for: [what, evidence-3, notes]
- id: "bonds"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "bonded()(address[])"
  is: ["0x02048118c0a5ddf0cc4e9c2d66e2ced6f0d65354", "0x12728af021d21bc459a9591eaa3042a5cd3fb82c", "0x1b11412333bc163df05f0e112b0ed45c941f9ea7", "0x1d0a8aa3c0f2ee6914282acd9ccff681b0e90d8b", "0x1d5da94e70f9fea450446444d378564fa86b6b03", "0x1e4c1f07dabf0e3885d9cdd0dc4f3c28d86acbbd", "0x1e860ad6860990ff1cff9ad0bdf30db25cccebfe", "0x37ada078c74a0cc62c7318420b0eae1d3208fedc", "0x3c3e63bc4c7c5876d05b0eca9dad0a8eec86c1c3", "0x4b267f4d19b86fd1a1d4250376d963d135b6040a", "0x4c35f47d65344ecf188de0148aff9a90d1ac67d6", "0x567fb2a96cf60ce109ffef2f5261d654deb4c1a1", "0x69b2ce752921bb76a69ca620644f5bee90282343", "0x725f107af31dad98353093eb84c7f50846ed5891", "0x731c0164ff44ade3818ce90242659c8c5208fb2f", "0x762c891cade11ba1bf41a1e4f1a953065b6ca236", "0x8616572ef76694eff8201bab75725bda7c0f6da9", "0x89ceb2d201afd4f3818f9f2acca784e528b6f28b", "0x8c73b374948f67326564d1ce18cfed76ad4a1713", "0x8ced6aad8611c98b8502418001c4724b59a8725a", "0x8dd00f7d460d98e880d9a0a2e31a7d8388041add", "0x8fdd0a05ef26835f10a66044ce229102e2938fb6", "0x95a6cbc7297df2f14a9bce2614ff59183f94dd7b", "0x9af09e805a801eb37cf8ee8e0a825bb647b7f0d2", "0xab914b47870e8dab16b56bda5e9b5c4ab8f0c0f7", "0xac15a1b7fb6710bd98d7abac4627c7e8cc8b1ac9", "0xae7ba30b25ec6fbdf7b71a4c3bf56317d57e4114", "0xbba2d0ca9faeefa6471abb4520bdabe91862d4fa", "0xbf52ee5cdf63bc7dcef343b2ea6d91acd9929220", "0xc3ccf0ff3b0b4852dcac5e9e37ec2db9b445e80f", "0xc588db8b96840ed2d1812349741932ba259f2c5e", "0xc5c0ef8894e53b8b7ccd0343044d4a82a87bb867", "0xcabb7809dc9bb86088813a876670fcd95713a53f", "0xdd1ce977b507685d7b1626c6fe0e6ca0bd2395c6", "0xe6ad0b37a8cb3267dab32d34ca9c78755c1d3408", "0xf58f1c3ef8121400246954515de49dcee2fd974f", "0xf9910fd32da501cc18221ef68302905421c9ad0f"]
  says: "37 nodes have a bond here at the block"
  for: [evidence-3, notes]
- id: "held-back"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  line: 342
  has: "registry.checkRelease(msg.sender)"
  says: "the registry decides whether a node may take its bond back"
  for: [notes, justification]
- id: "links"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  lines: [175, 176]
  has: "if (address(registry) != address(0)) revert RegistrySet();"
  says: "the deployer's link to the registry is set once"
  for: [notes, action, justification]
- id: "token-link"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  lines: [181, 186]
  has: "if (tokens.length != 0) revert ZxmrSet();"
  says: "the deployer's link to the first fee token is set once"
  for: [notes, action, justification]
- id: "stake-pull"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  line: 274
  has: "require(zfi.transferFrom(msg.sender, address(this), bond));"
  says: "a node pays its own bond in when it stakes"
  for: [what, notes, whose]
- id: "registry-linked"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "registry()(address)"
  is: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  says: "the staking contract is linked to the custody registry"
  for: [notes, justification, action]
- id: "token-linked"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "zxmr()(address)"
  is: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  says: "the staking contract's first fee token is the zXMR bridge token"
  for: [what, notes, justification]
- id: "token-name"
  call: "0x4f3004160e6e21239f3e356e817eb215e3366795"
  fn: "name()(string)"
  is: "Wrapped Monero"
  says: "the fee token is the wrapped Monero bridge token"
  for: [what, notes]
- id: "member-held"
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "checkRelease(address)"
  args: ["0x02048118c0a5ddf0cc4e9c2d66e2ced6f0d65354"]
  reverts_with: "0x80c756c1"
  says: "the registry refuses to release a committee member's bond"
  for: [notes, justification]
- id: "registry-epoch"
  call: "0x655a6fe216a861ae4341b136346b540e6cd0152c"
  fn: "tipEpoch()(uint64)"
  is: 1
  says: "the registry's committee has been replaced once"
  for: [notes, justification]
- id: "exit-first"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "exitWindow(address)(uint64,uint64)"
  args: ["0xac15a1b7fb6710bd98d7abac4627c7e8cc8b1ac9"]
  is: [29315879, 29531879]
  says: "the earliest node's exit window opens at block 29,315,879"
  for: [notes, justification]
- id: "exit-last"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "exitWindow(address)(uint64,uint64)"
  args: ["0xab914b47870e8dab16b56bda5e9b5c4ab8f0c0f7"]
  is: [29372588, 29588588]
  says: "the last node's exit window opens at block 29,372,588"
  for: [notes]
- id: "pool"
  logs: "0xefdf8c073dbe1905942cab36ccbff285f4f14769"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b90f162480240aaee3cf3d3cea713eef2dde93ac", "0x000000000000000000000000cab94c7fa1af3276e62a65696df6df67127a116c"]
  from: 26680000
  to: 26750000
  count: 2
  has: "14adf4b7320334b90000000"
  says: "the deployer sent the reward pool in two transfers before the nodes staked"
  for: [notes, whose, justification]
- id: "delegated"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "principal()(uint256)"
  is: "47241548377187022173384251"
  says: "principal holds the bonds and the delegators' principal together"
  for: [notes, whose]
- id: "team"
  ref: "https://github.com/Zerofi-io/znode/blob/c59ed5b2d59161db67aafd05fa71cd5289c4c3d8/docs/whitepaper.md#L3"
  says: "ZeroFi's own whitepaper names the ZeroFi team and its four contracts"
  for: [project]
- id: "token-bond-name"
  call: "0xefdf8c073dbe1905942cab36ccbff285f4f14769"
  fn: "name()(string)"
  is: "ZeroFi"
  says: "the bond token is named ZeroFi"
  for: [project, notes]
- id: "no-owner"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "owner()(address)"
  reverts: true
  says: "the contract has no owner"
  for: [justification, action, admin, notes]
- id: "no-upgrade"
  selector: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "upgradeTo(address)"
  absent: true
  says: "it has no upgradeTo function"
  for: [justification, action, upgradeable, notes]
- id: "no-upgrade-call"
  selector: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "it has no upgradeToAndCall function"
  for: [justification, action, upgradeable, notes]
- id: "no-pause"
  selector: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "pause()"
  absent: true
  says: "it has no pause function"
  for: [justification, action, upgradeable, notes]
- id: "lock"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "lockBlocks()(uint64)"
  is: 2628000
  says: "a bond is locked for 2,628,000 blocks after it is staked, about a year"
  for: [justification, action, notes]
- id: "lock-line"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  lines: [327, 329]
  has: "if (block.number < opens) revert Locked(opens);"
  says: "a node can ask to leave only once the lock has passed"
  for: [justification, notes]
- id: "wait"
  call: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  fn: "drainBlocks()(uint64)"
  is: 165600
  says: "blocks between asking to leave and being paid"
  for: [notes]
- id: "slash-in-wait"
  source: "0xcab94c7fa1af3276e62a65696df6df67127a116c"
  file: "src/ZFIStaking.sol"
  lines: [343, 344]
  has: "_unlist(exitingList, exitingPosition, msg.sender);"
  says: "a bond counts as held until the moment it is paid back"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,750,000: kinds 1 to 3 take a bonded node's bond and pay a tenth; lock, window, wait and the registry hold it; no owner, upgrade or pause; delegators make whose mixed."
  claims: "510b70d5c9384d4237190e6ebbec9c1a33e6673360298b67234e206b043e0a57"
related:
- custodyregistry-655a6fe2-committee-quorum
- custodyregistry-655a6fe2-rotate-signer-before-migrating
---

## What happens

This contract holds the bonds of a Monero bridge's nodes. Whoever shows two conflicting votes signed by one node takes a tenth of its bond, and the rest is burned. The votes are checked with ECDSA. A quantum attacker who derives a node's key signs both votes itself.

## Evidence

- [slash](https://etherscan.io/address/0xcab94c7fa1af3276e62a65696df6df67127a116c#code) asks only that one account signed two different votes for the same round, and recovers that account with ECDSA.
- It pays [the caller a tenth and burns the rest](https://etherscan.io/address/0xcab94c7fa1af3276e62a65696df6df67127a116c#code): with a test key as a node, two made-up votes paid 100,000 ZFI.
- 37 nodes have 1,000,000 ZFI each in it. They staked [from the accounts that sign](https://etherscan.io/tx/0x8bdc91d116bcbbcbde7667b5301131c7ac3e3c12d4df9b12d3c59561f89af849), so their public keys are on chain.

## Reviewer notes

### Mechanism

slash has no caller check, no round window and no cap per round: it takes two conflicting votes (kind 1), a freeze and a precommit vote at the same height (kind 2), or a committee removal (kind 3); every kind needs a held bond and pays and burns (lines 350 to 378). The node is blacklisted; delegators and the reward ZFI keep theirs. The forger gains a tenth; the operator loses the rest. ZFI has no price here, so amounts are in units.

Who can fix it: nobody. There is no owner, upgrade or pause; the deployer's links to the registry and the token are one-time and both set. Moving the node account to code does not help: its key still signs votes. Leaving comes too late: a bond is locked about a year and none can ask to leave before block 29,315,879 (22 December 2027); then the node waits 165,600 blocks (23 days), and forged votes still take the bond. A committee member can't take its bond until a quorum replaces it; the committee has been replaced once. A node can ask to leave only in a 30-day window after each lock; missing it locks it for another year.

Rated HIGH (census on #7316): the key can't be changed, and the lock and wait keep the bond within a forger's reach; not CRITICAL, since each key reaches only its own operator's bond.

### Checks

- eth_getCode at block 26,750,000: 17,675 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,750,000: no answer
- Sourcify for 0xcab94c7fa1af3276e62a65696df6df67127a116c: verified, name ZFIStaking
- Nodes: thirty-seven accounts bonded, 1,000,000 ZFI each; exit windows open from block 29,315,879 to 29,372,588.
- Slash: external, no caller check, no round window, no cap per round; kinds 1 and 2 recover one account, kind 3 a committee removal; a held bond is required.
- Exit: requestExit only in a node's 216,000-block window opening 2,628,000 blocks after its stake, then release 165,600 blocks later; earliest window 29,315,879, release 29,481,479. The registry refuses a member's release until replaced; replaced once.
- Whose: the bonds are the nodes' own; delegators hold 10,241,548 ZFI (1.4% of the ZFI held), so whose is mixed. ZFI is unpriced, so value.usd is 0.
- Team: ZeroFi; the bond token and the ZeroFi whitepaper name it.
- value at block 26,750,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: doing it today. A vote counts only for the account its signature recovers to, an invalid signature is refused, and the votes carry this contract's address.
- The run gives a test account a node's place in storage for one read-only call; no real node's key is used.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26750000.
- 2027-01-01: the way out read and run on a fork; HIGH by the census on #7316; rating question closed.
- 2027-01-01: node set, slash guards, exit, registry hold, value and team read.
