---
id: sp1journalverifier-b899a719-sp1-proof
format: 2
title: SP1JournalVerifier passes SP1 proofs that a BN254 attacker could forge
status: confirmed
severity: MEDIUM
justification: 'A forged proof sets false vote weights; one account can switch in 14 days, once a new adapter is built.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xb899a7196d65f5f8700e88f6173b76b5663d8e98"
  name: "SP1JournalVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb899a7196d65f5f8700e88f6173b76b5663d8e98#code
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
action: 'Build an adapter that checks a post-quantum proof, and schedule setZkVerifier through the Safe''s 14-day timelock.'
evidence_level: source
checks:
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2, notes]
- id: gateway-routing
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: SP1VerifierGateway.sol
  line: 33
  has: ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);
  says: the gateway enforces the verifier selected by the proof prefix
  for: [what, evidence-2]
- id: verify-44
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: SP1JournalVerifier.sol
  line: 44
  has: gateway.verifyProof(programVKey, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-gateway
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: SP1JournalVerifier.sol
  line: 19
  has: ISP1Verifier public immutable gateway;
  says: the gateway address is fixed at deployment
  for: [what, notes]
- id: gateway
  call: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  fn: gateway()(address)
  is: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  says: the adapter calls Succinct's SP1 gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: consumer-named
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: contracts/src/merkle/SP1JournalVerifier.sol
  lines: [8, 11]
  has: 'the consumer (`MerkleSnapshot`, `SignerSyncZkModule`, …) owns the journal'
  says: the adapter's own source names the consumers whose writes it gates
  for:
  - what
  - notes
- id: repoint-timelock
  source: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  file: contracts/src/merkle/SP1JournalVerifier.sol
  lines: [13, 16]
  has: 're-point the consumer'
  says: a change of guest or verifier needs a new adapter and the consumer's timelocked re-point
  for: [notes]
- id: consumer-verifier
  call: '0xb496f02cf099f966ed12baa76a2a89f7e00919c6'
  fn: zkVerifier()(address)
  is: '0xb899a7196d65f5f8700e88f6173b76b5663d8e98'
  says: snapshot 0xb496f02c holds this adapter as its proof verifier
  for: [what, evidence-1]
- id: consumer-repoint
  selector: '0xb496f02cf099f966ed12baa76a2a89f7e00919c6'
  fn: setZkVerifier(address)
  says: the snapshot has a setter for its verifier
  for: [action, notes]
- id: consumer-submit
  tx: '0x153fa5f9c9baea6885eb32dfdb65500ffc303acc763d63c7f1aa4f159c41a84c'
  to: '0xb496f02cf099f966ed12baa76a2a89f7e00919c6'
  ok: true
  says: a direct proof submission to the snapshot at block 25,984,768 succeeded; in it the snapshot called this adapter
  for: [what, notes]
- id: dao-hook
  call: '0xb496f02cf099f966ed12baa76a2a89f7e00919c6'
  fn: 'hookCount()(uint256)'
  is: 1
  says: the snapshot has one hook, the DAO that reads its roots
  for: [what, notes]
- id: dao-root
  call: '0x1e2e21b17ecf4aea88bf736941630c147cdf69b8'
  fn: 'currentMerkleRoot()(bytes32)'
  is: '0xcdd2cdd40c21ce7e7a2a448a2b1a01e787f0d4f3d85ebb68fd6b480e485c435d'
  says: the DAO keeps a merkle root as the weight a vote is proven against
  for: [what, evidence-2, evidence-3, notes]
- id: dao-votes-by-proof
  selector: '0x1e2e21b17ecf4aea88bf736941630c147cdf69b8'
  fn: 'castVote(uint256,uint8,uint256,bytes32[])'
  says: the DAO's vote carries a merkle proof, so a forged root sets the weight a vote counts
  for: [what, evidence-2]

- id: gateway-owner
  call: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  fn: "owner()(address)"
  is: "0xcafef00d348adbd57c37d1b77e0619c6244c6878"
  says: the gateway's owner, the one address that can freeze the route this adapter's proofs take
  for: [justification, action]
- id: freeze-owner
  source: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  file: "src/SP1VerifierGateway.sol"
  line: 54
  has: "function freezeRoute(bytes4 selector) external onlyOwner {"
  says: only the gateway's owner can freeze a route, which stops every proof through it
  for: [justification, action]
- id: setter-role
  call: '0xb496f02cf099f966ed12baa76a2a89f7e00919c6'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb56660dd973371aa322644c54be4634423657e5045bdfd9a7a3b0b7c2a3d507e', '0x610753236320258090264ad835549d6059eb5102']
  is: true
  says: Safe 0x61075323 holds the snapshot's role 0xb56660dd, which setZkVerifier asks for
  for: [justification, action, notes]
- id: safe-owner
  call: '0x610753236320258090264ad835549d6059eb5102'
  fn: getOwners()(address[])
  is: ['0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834']
  says: that Safe has one owner, account 0x5885b93a
  for: [notes]
- id: safe-guard
  storage: '0x610753236320258090264ad835549d6059eb5102'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x000000000000000000000000bdaa4197cd9f021dfc71efe34d79f7e7f2680180'
  says: the Safe has a transaction guard at 0xbdaa4197
  for: [notes]
- id: guard-refuses-owner
  call: '0x610753236320258090264ad835549d6059eb5102'
  data: '0x6a761202000000000000000000000000b496f02cf099f966ed12baa76a2a89f7e00919c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002496913528000000000000000000000000397a5f7f3dbd538f23de225b51f532c34448da9b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000005885b93aabed8fa8bc56e2ab6cc38127ec77e83400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000'
  from: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  reverts_with: '0x733c785e0000000000000000000000005885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  says: with the guard in place, the owner's own Safe transaction calling setZkVerifier reverts
  for: [notes]
- id: timelock-module
  call: '0x610753236320258090264ad835549d6059eb5102'
  fn: isModuleEnabled(address)(bool)
  args: ['0x616b848dcb6cd8a06f824f4ec2707754483cc5a7']
  is: true
  says: the Safe has the timelock 0x616b848d enabled as a module, which the guard doesn't check
  for: [justification, action, notes]
- id: timelock-proposer
  call: '0x616b848dcb6cd8a06f824f4ec2707754483cc5a7'
  fn: proposer()(address)
  is: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  says: account 0x5885b93a, the Safe's owner, is the one that can schedule a call there
  for: [justification, action, notes]
- id: timelock-delay
  call: '0x616b848dcb6cd8a06f824f4ec2707754483cc5a7'
  fn: delay()(uint256)
  is: 1209600
  says: a scheduled call waits 14 days
  for: [justification, action, notes]
- id: owner-live
  nonce: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  min: 131
  says: that account is in use, with 131 transactions sent
  for: [justification, notes]
- id: owner-schedules
  call: '0x616b848dcb6cd8a06f824f4ec2707754483cc5a7'
  data: '0x3153823c000000000000000000000000b496f02cf099f966ed12baa76a2a89f7e00919c6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002496913528000000000000000000000000397a5f7f3dbd538f23de225b51f532c34448da9b00000000000000000000000000000000000000000000000000000000'
  from: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  is: '0x57405a4dafc83b2ecb407af70c259e018a5f7deda4e856b0d50ab438f7b72944'
  says: that account can schedule setZkVerifier through the Safe; the timelock answers with the call's id
  for: [justification, action, notes]
- id: timelock-executes
  call: '0x616b848dcb6cd8a06f824f4ec2707754483cc5a7'
  data: '0x007730400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b496f02cf099f966ed12baa76a2a89f7e00919c6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002496913528000000000000000000000000397a5f7f3dbd538f23de225b51f532c34448da9b00000000000000000000000000000000000000000000000000000000'
  from: '0x5885b93aabed8fa8bc56e2ab6cc38127ec77e834'
  override:
    '0x616b848dcb6cd8a06f824f4ec2707754483cc5a7':
      stateDiff:
        '0x7535d4a50016bce8fdf9f3a72b83fbe17081eaa76e9dad70f2cfcfdcd94f2e19': '0x000000000000000000000000000000000000000000000000000000006b186f03'
  is: '0x'
  says: past its wait, that call runs setZkVerifier through the real Safe; the override only marks the id as ready
  for: [justification, action, notes]
- id: switch-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f5efef154be87dc1aae91ad97bbe8d6e9b6b56c1/guarded-safe/result.txt
  says: the whole sequence on a fork, scheduled by 0x5885b93a and executed 14 days later, changes zkVerifier()
  for: [action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-cd08-7525-ac55-8cf75701e02b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SP1JournalVerifier.sol:19-44 fixes the gateway and program key and binds the journal; the checked unfrozen route reaches SP1VerifierGroth16.sol:80 and Groth16Verifier.sol:557's BN254 pairing."
  claims: "95cbff3d43272e7da9e5e5d788a6b7ca3204ff3338c0b5f1eaa53d654a6f0807"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The adapter binds the journal digest and forwards to the immutable gateway; the snapshot it serves has one hook, the DAOhaus DAO whose votes carry a merkle proof against currentMerkleRoot() and whose execute moves its target's funds, so a forged root is arbitrary voting power, with nothing held there today and the gateway owner's freeze one setting away: LOW."
  claims: "38e72bc86b59ea231d8dd1d00fc95f61dfa0851f5ebda111b0c0fd9f14b497e0"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Real-guard path holds: guard sealed, but timelock module 0x616b848d (proposer 0x5885b93a, 14 days) runs setZkVerifier via the Safe; one operator, verifier-kind setting: MEDIUM."
  claims: "7eb31c11cbaf4293f0f3cfcc7aa1036166afbb1da4b39a063c749758c705b210"
related: []
---

## What happens

SP1JournalVerifier checks snapshot 0xb496f02c's proofs through Succinct's gateway, whose v6.1.0 route runs Groth16 over BN254, so a forged proof sets a false root there. That snapshot feeds a DAOhaus DAO that weights votes by a proof against the root.

## Evidence

- [SP1JournalVerifier](https://etherscan.io/address/0xb899a7196d65f5f8700e88f6173b76b5663d8e98#code) passes the proof to the SP1 gateway's verifyProof, and snapshot 0xb496f02c holds it as its verifier.
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.
- That [gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) belongs to 0xcafe…6878, which alone can freeze the route.

## Reviewer notes

### Mechanism

verify (SP1JournalVerifier.sol 41-46) binds keccak256(publicValues) to the caller's journal digest and forwards the
proof to the immutable gateway (19) with the immutable program key (22); its doc comment names the consumers that own
the journal shape (MerkleSnapshot, SignerSyncZkModule) and says a change of guest or verifier needs a new adapter and
the consumer's zkVerifier re-pointed (13-16). Its one consumer is snapshot 0xb496f02c (unverified, 15,141 bytes, from a
factory), which holds it as zkVerifier() and has a setZkVerifier setter. The same-size snapshot 0x19cff740 is paid
proof fees by the ProvingVault 0x03bd82d8; this one had 15 proofs submitted directly by account 0xccb14703 and none
through the vault, so no payment is shown to depend on its roots. Rated MEDIUM: one
account can switch the snapshot through a 14-day timelock, but only to a new adapter, which has to be built.

### Checks

- Who can switch: Safe 0x610753236320258090264ad835549d6059eb5102 holds the role setZkVerifier asks for. Its one owner,
  0x5885b93a, can't use it directly: the Safe's sealed guard (0xbdaa4197) makes its transactions revert. The guard
  doesn't see module calls, and the Safe has two modules: a timelock (0x616b848d) and a DAO.
- The path: 0x5885b93a schedules the call in the timelock and executes it 14 days later. On a fork this changes
  zkVerifier(). The DAO acts through the Safe, which can cancel a scheduled call, so forged votes could stop a late
  switch. The DAO's own path was not run.
- Block 26,588,000: 809 bytes, $0; not a proxy; zkVerifier() of 0xb496f02c is this adapter.
- XATU traces, block 25,978,662 (deployment) to 26,595,000: every call into the adapter came from 0xb496f02c; the
  snapshot's 15 submitProof calls came from 0xccb14703, between blocks 25,984,768 and 26,094,112; the vault read it
  once, at registration (block 25,984,526).

### History

- 2026-12-10: judged for #1004: the roots are one DAO's voting-power merkle roots. The snapshot's only hook is the DAOhaus DAO 0x1E2E21b1, whose castVote carries a merkle proof weighted against currentMerkleRoot() and whose execute moves what its target holds, so a forged root is arbitrary voting power; that treasury holds nothing today and the gateway owner's freeze stops it with one setting, so LOW stands.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850: its own source names its consumers and the timelocked re-point; what a forged
  journal releases stayed open; for #922, rated LOW (route freeze).
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
