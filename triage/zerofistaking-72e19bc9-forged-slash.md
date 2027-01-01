---
id: zerofistaking-72e19bc9-forged-slash
format: 2
title: "Forged votes cost a bridge node its bond and pay a tenth of it to the forger"
status: candidate
severity: HIGH
justification: "One forged node key takes that node's bond, even if its account migrates; nobody can change or pause the check."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-31
block: 26750000
contract:
  address: "0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458"
  name: "ZeroFiStaking"
  project:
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
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a staking contract that checks post-quantum votes, and have the nodes that can leave take their bonds there."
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
  says: "the deployer's only link to the registry is set once"
  for: [notes, action, justification]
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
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

slash takes two votes and two signatures from any caller, recovers both signers, requires the same account and a held bond, and then pays and burns (lines 291 to 315). OpenZeppelin's ECDSA library recovers each signature and refuses an invalid one. Nothing but a transfer has been sent to it since block 26,659,360, but the four bonds are still held. The node is also barred from staking again. Delegators keep their money, and the ZFI kept for rewards stays. The forger gains a tenth; the node's operator loses all of it. No price for ZFI is approved here, so the amounts are in units.

Who can fix it: nobody. There is no owner, upgrade or pause, and the deployer can only link the registry, once. A node that moves its account to code is no safer: its old key still signs votes here. A node outside the bridge's committee can ask to leave and take its bond after the waiting time; one on the committee can't until a quorum of the committee's signatures replaces it.

Rated HIGH (exposure rubric): each key takes only its own operator's bond, which stays forgeable after that operator migrates, in a contract that cannot change.

### Checks

- eth_getCode at block 26,750,000: 14,102 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,750,000: no answer
- Etherscan for 0x72e19bc94e0ec5eacd9a8589ce50faa1c67e8458: verified, name ZeroFiStaking
- value at block 26,750,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: doing it today. A vote counts only for the account that its signature recovers to, an invalid signature is refused, and the votes carry this contract's address in what is signed.
- The run gives a test account a node's place in storage for one read-only call; no real node's key is used.

### Questions

- Is it HIGH or CRITICAL? The bonds lie in one contract, and a forger with every node's key takes them all one by one. Read as HIGH here, because no single key or group releases more than its own bond.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26750000.
