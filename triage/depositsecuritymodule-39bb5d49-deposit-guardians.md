---
id: depositsecuritymodule-39bb5d49-deposit-guardians
format: 2
title: "Four forged guardian keys send Lido's new stake to an attacker's validator"
status: candidate
severity: MEDIUM
justification: "The new ETH of Lido's users is taken; the guardians' owners, or a Lido vote, can put in post-quantum signers."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26737860
contract:
  address: "0x39bb5d491e98a44d1bfe8047a737a81e296a63e0"
  name: "DepositSecurityModule"
  project: lido
  label:
  code: verified
  code_url: https://etherscan.io/address/0x39bb5d491e98a44d1bfe8047a737a81e296a63e0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3e40d73eb977dc6a537af587d48316fee66e9c8c"
value:
  usd: 392098
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask at least three guardians' owners to nominate a delegate contract that checks a post-quantum signature."
evidence_level: executed
checks:
- id: root
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 470
  has: 'if (depositRoot != onchainDepositRoot) revert DepositRootChanged();'
  says: "the call must name the deposit contract's root of the moment; forged signatures can name it too"
  for: [what, notes]
- id: quorum-src
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 477
  has: 'sortedGuardianSignatures.length < _quorum'
  says: "as many guardian signatures as the quorum are needed"
  for: [what, evidence-1]
- id: sig
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 530
  has: 'SignatureChecker.isValidSignatureNow(guardian, msgHash, signature)'
  says: "each signature is checked for a listed guardian, by ERC-1271 when it is a contract"
  for: [what, evidence-1, notes]
- id: quorum
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: getGuardianQuorum()(uint256)
  is: 4
  says: "four signatures are needed"
  for: [what, evidence-1]
- id: guardians
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: getGuardians()(address[])
  is:
  - '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  - '0xe387ba1d5c9f6306ece9ac949c7fb6233dd5411e'
  - '0x35506190ca6df385aa6bc4a970646dd4f49426c1'
  - '0xdc1579636686c082fc3b00b9eb25259a110d0c44'
  - '0x031e597bcf680f1f2293b119b4b2b14096b15497'
  - '0x6a22d74a816662078f2371a7138e7614874cd61d'
  says: "the six guardians"
  for: [evidence-1, notes]
- id: delegate-src
  source: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  file: src/DelegationContract.sol
  line: 143
  has: 'SignatureChecker.isValidSignatureNow(delegate, hash, signature)'
  says: "a guardian contract accepts the signature of its delegate"
  for: [what, evidence-1, notes]
- id: delegate-1
  call: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  fn: getDelegate()(address)
  is: '0x5ecf14e7a3831d44e2f7d4542ba98c6c96e47420'
  says: "the delegate of guardian 1"
  for: [what, notes]
- id: delegate-1-key
  code: '0x5ecf14e7a3831d44e2f7d4542ba98c6c96e47420'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-2
  call: '0xe387ba1d5c9f6306ece9ac949c7fb6233dd5411e'
  fn: getDelegate()(address)
  is: '0x20ab528ba6c3323b5a54f0f146f9873aea7f0e96'
  says: "the delegate of guardian 2"
  for: [what, notes]
- id: delegate-2-key
  code: '0x20ab528ba6c3323b5a54f0f146f9873aea7f0e96'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-3
  call: '0x35506190ca6df385aa6bc4a970646dd4f49426c1'
  fn: getDelegate()(address)
  is: '0x06d6c4f26354aa1426c0abd79a5f18a5d5ff684f'
  says: "the delegate of guardian 3"
  for: [what, notes]
- id: delegate-3-key
  code: '0x06d6c4f26354aa1426c0abd79a5f18a5d5ff684f'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-4
  call: '0xdc1579636686c082fc3b00b9eb25259a110d0c44'
  fn: getDelegate()(address)
  is: '0x6af45f506fd171994d26d014fc079137532db219'
  says: "the delegate of guardian 4"
  for: [what, notes]
- id: delegate-4-key
  code: '0x6af45f506fd171994d26d014fc079137532db219'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-5
  call: '0x031e597bcf680f1f2293b119b4b2b14096b15497'
  fn: getDelegate()(address)
  is: '0xa4512893c5b8bcd8e7ae1caa56b8402951720d14'
  says: "the delegate of guardian 5"
  for: [what, notes]
- id: delegate-5-key
  code: '0xa4512893c5b8bcd8e7ae1caa56b8402951720d14'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: delegate-6
  call: '0x6a22d74a816662078f2371a7138e7614874cd61d'
  fn: getDelegate()(address)
  is: '0xc04c1979e37e53fd21e40bd089d311eeffdb4e00'
  says: "the delegate of guardian 6"
  for: [what, notes]
- id: delegate-6-key
  code: '0xc04c1979e37e53fd21e40bd089d311eeffdb4e00'
  is: 'empty'
  says: "that delegate is a plain account, one key"
  for: [what, notes]
- id: nominate
  source: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  file: src/DelegationContract.sol
  line: 71
  has: 'function nominateDelegate(address delegate) external onlyOwner notTerminated {'
  says: "the guardian's owner names another delegate, which can be a contract"
  for: [action, justification, notes]
- id: cooldown
  call: '0x915f0fa50e1af761b113b41c79ab33bf4734c36e'
  fn: getCooldown()(uint256)
  is: 172800
  says: "a new delegate counts after two days"
  for: [notes]
- id: owner
  call: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  fn: getOwner()(address)
  is: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
  says: "the module belongs to Lido's Agent, which acts on a vote"
  for: [admin, justification, notes]
- id: free
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: getDepositableEther()(uint256)
  is: 256000000000000000000
  says: "256 ETH of Lido's users was free for validators at the block"
  for: [whose, evidence-2, notes]
- id: module-in-use
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: depositSecurityModule()(address)
  is: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  says: "Lido's locator names this contract as its deposit security module"
  for: [notes]
- id: team
  source: '0x39bb5d491e98a44d1bfe8047a737a81e296a63e0'
  file: contracts/0.8.9/DepositSecurityModule.sol
  line: 1
  has: '2026 Lido'
  says: "the verified source names Lido"
  for: [project]
- id: spec-rule
  ref: 'https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md'
  says: "a deposit for a validator key that is already registered only raises its balance"
  for: [what, evidence-3, notes]
- id: run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-lido-output.txt'
  says: "on a fork, four guardian signatures make Lido stake 32 ETH on an attacker's key; three are refused"
  for: [what, evidence-2, justification, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract lets Lido stake its users' ETH once four of six guardians sign that no validator key was registered by somebody else first. An attacker who forges four signs it falsely. He registers a listed key with his own address, and Lido's 32 ETH for it go to him.

## Evidence

- [The module](https://etherscan.io/address/0x39bb5d491e98a44d1bfe8047a737a81e296a63e0#code) takes four guardians' signatures. Each guardian is a contract that accepts its delegate's ECDSA signature.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/79589ce2a4e2bcab853db6a6fe0e1f6894637873/validator-withdrawals/first-deposit-lido-output.txt), a stranger's one call with four such signatures staked 32 of Lido's 256 free ETH on the attacker's key.
- [The consensus rules](https://github.com/ethereum/consensus-specs/blob/fcc2faa420e03a279afd49b439e8cc03d510c324/specs/electra/beacon-chain.md) keep the withdrawal address of a key's first valid deposit; a later one only adds to its balance.

## Reviewer notes

### Mechanism

depositBufferedEther (line 460) compares the deposit root (line 470), counts the signatures (line 477) and checks each (line 530), then has the staking router deposit for the next keys in line. The attacker needs a second secret, the BLS key of a validator key in line; a quantum computer gets it from the public key, which operators list on chain. He deposits 1 ETH on that key with his own withdrawal address and calls the module in the same block, so honest guardians can't step in between.

Rating: MEDIUM. Two fixes need no new contract here. Each guardian's owner, a Safe, can nominate a contract with a post-quantum check as its delegate (two days' wait); three owners leave too few forgeable keys. Or a Lido vote replaces the guardians.

### Checks

- What one attack can take is bounded: at most 150 keys a call, then a wait of 25 blocks or more in every module, in which any one guardian can pause deposits. On nine blocks from 25,300,000 to the card's block, 0 to 256 ETH was free.
- `value.usd` is the ETH free at the block. All of Lido's new stake passes this check.
- In the run, four delegates and the next key in line of module 3 are swapped for test keys. The beacon chain's part ran with the consensus spec's code. A key the attacker lists himself as an operator wasn't run.
- eth_getCode at block 26,737,860: 8,343 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,737,860: no answer
- Sourcify for 0x39bb5d491e98a44d1bfe8047a737a81e296a63e0: verified, name DepositSecurityModule
- value at block 26,737,860: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-31: scaffolded by tools/new_finding.py at block 26737860.
- 2026-12-31: found while looking for other pools with the gap of StakeWise's Keeper (#209); judgment written, run on a fork.
