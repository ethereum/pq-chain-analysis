---
id: governorbeta-874c5d59-signed-shortcut-lost
format: 2
title: Cryptex governor voters whose accounts take real code lose signed votes
status: confirmed
severity: INFORMATIONAL
justification: A voter loses only the signed vote, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  name: GovernorBeta
  code: verified
  code_url: https://etherscan.io/address/0x874c5d592afc6803c3dd60d6442357879f196d5b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell CTX voters to vote with castVote from their own account before it takes real code; castVoteBySig then
  reverts.
evidence_level: source
checks:
- id: name
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: name()(string)
  is: Cryptex Governor Beta
  says: the contract's name is Cryptex Governor Beta
  for:
  - what
- id: recover
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  line: 397
  has: address signatory = ecrecover(digest, v, r, s);
  says: castVoteBySig recovers the voter with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  lines:
  - 398
  - 401
  has: signatory != address(0),
  says: a recovery that returns no address is refused as an invalid signature
  for:
  - action
  - justification
  - what
- id: cast-as-signer
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  line: 402
  has: return _castVote(signatory, proposalId, support);
  says: the signed vote is cast as the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  lines:
  - 373
  - 375
  has: return _castVote(msg.sender, proposalId, support);
  says: castVote casts the caller's own vote with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  line: 411
  has: state(proposalId) == ProposalState.Active,
  says: a vote counts only while its proposal is active
  for:
  - what
- id: weight
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  line: 420
  has: uint96 votes = ctx.getPriorVotes(voter, proposal.startBlock);
  says: a vote's weight is the voter's prior token votes at the proposal's start block
  for:
  - notes
- id: no-1271
  bytecode: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: by-sig-sel
  selector: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  says: the runtime code has castVoteBySig
  for:
  - evidence-1
  - what
- id: cast-vote-sel
  selector: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: castVote(uint256,bool)
  says: the runtime code has castVote
  for:
  - evidence-2
  - what
- id: count
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: proposalCount()(uint256)
  is: '41'
  says: 41 proposals have been created
  for:
  - evidence-3
  - what
- id: last
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: proposals(uint256)(uint256,address,uint256,uint256,uint256,uint256,uint256,bool,bool)
  args:
  - 41
  is:
  - '41'
  - '0x046dd590b4c6f324fe549dbba28a7c3b9796b3eb'
  - '1777904915'
  - '24980661'
  - '24997941'
  - '435981401495767340976121'
  - '0'
  - false
  - true
  says: proposal 41 ended voting at block 24,997,941 and was executed
  for:
  - evidence-3
  - what
- id: state41
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: state(uint256)(uint8)
  args:
  - 41
  is: '7'
  says: the latest proposal, 41, is Executed
  for:
  - evidence-3
  - what
- id: delay
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: votingDelay()(uint256)
  is: '1'
  says: the voting delay is 1 block
  for:
  - what
- id: period
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: votingPeriod()(uint256)
  is: '17280'
  says: the voting period is 17,280 blocks, so later proposals end later
  for:
  - what
- id: next-id
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  line: 198
  has: proposalCount++;
  says: each new proposal takes the next id
  for:
  - what
- id: start-end
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  lines:
  - 195
  - 196
  has: uint256 startBlock = add256(block.number, votingDelay());
  says: a proposal's window starts at the next block and runs for the voting period
  for:
  - what
- id: propose-threshold
  source: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  file: contracts/governance/GovernorBeta.sol
  lines:
  - 165
  - 169
  has: ctx.getPriorVotes(msg.sender, sub256(block.number, 1)) >
  says: propose needs prior votes above the proposal threshold
  for:
  - evidence-3
  - what
- id: guardian
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: guardian()(address)
  is: '0xa70b638b70154edfcbb8dbbbd04900f328f32c35'
  says: the governor's guardian is the Safe at 0xa70b638B70154EdfCbb8DbbBd04900F328F32c35
  for:
  - evidence-3
  - what
- id: guardian-votes
  call: '0x321c2fe4446c7c963dc41dd58879af648838f98d'
  fn: getPriorVotes(address,uint256)(uint96)
  args:
  - '0xa70b638b70154edfcbb8dbbbd04900f328f32c35'
  - 26438998
  is: '460816708733025351313205'
  says: the guardian's CTX votes at block 26,438,998
  for:
  - evidence-3
  - what
- id: threshold
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: proposalThreshold()(uint256)
  is: '100000000000000000000000'
  says: the proposal threshold is 100,000 CTX
  for:
  - evidence-3
  - what
- id: ctx
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: ctx()(address)
  is: '0x321c2fe4446c7c963dc41dd58879af648838f98d'
  says: the governor's voting token is 0x321C2fE4446C7c963dc41Dd58879AF648838f98D
  for:
  - notes
- id: ctx-symbol
  call: '0x321c2fe4446c7c963dc41dd58879af648838f98d'
  fn: symbol()(string)
  is: CTX
  says: the voting token's symbol is CTX
  for:
  - action
- id: timelock
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: timelock()(address)
  is: '0xa54074b2cc0e96a43048d4a68472f7f046ac0da8'
  says: the timelock this governor queues into is 0xa54074b2cc0e96a43048d4a68472F7F046aC0DA8
  for:
  - what
- id: tl-admin
  call: '0xa54074b2cc0e96a43048d4a68472f7f046ac0da8'
  fn: admin()(address)
  is: '0xf204245b0b05e9a0780761e326552a569c1d6ceb'
  says: the timelock's admin is 0xf204245b0B05E9A0780761E326552A569c1D6ceb, not this governor
  for:
  - what
- id: tl-queue-blocked
  call: '0xa54074b2cc0e96a43048d4a68472f7f046ac0da8'
  fn: queueTransaction(address,uint256,string,bytes,uint256)(bytes32)
  args:
  - '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  - 0
  - ''
  - 0x
  - 1797000000
  from: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  reverts_with: 'Timelock::queueTransaction: Call must come from admin.'
  says: this governor cannot queue a transaction in the timelock
  for:
  - what
- id: tl-exec-blocked
  call: '0xa54074b2cc0e96a43048d4a68472f7f046ac0da8'
  fn: executeTransaction(address,uint256,string,bytes,uint256)(bytes)
  args:
  - '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  - 0
  - ''
  - 0x
  - 1797000000
  from: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  reverts_with: 'Timelock::executeTransaction: Call must come from admin.'
  says: this governor cannot execute a transaction in the timelock
  for:
  - what
- id: no-proxy
  storage: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: sig-reverts
  call: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  fn: castVoteBySig(uint256,bool,uint8,bytes32,bytes32)
  args:
  - 41
  - true
  - 27
  - '0x1234000000000000000000000000000000000000000000000000000000000000'
  - '0x5678000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'GovernorBeta::castVoteBySig: invalid signature'
  says: an unrecovered signature is refused as invalid
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0x874c5d592afc6803c3dd60d6442357879f196d5b'
  has: 855afa
  says: the recovery forwards remaining gas, not a fixed amount
  for:
  - notes
- id: guardian-safe
  call: '0xa70b638b70154edfcbb8dbbbd04900f328f32c35'
  fn: getThreshold()(uint256)
  is: '2'
  says: the guardian answers as a 2-of-3 Safe
  for:
  - what
- id: guardian-owners
  call: '0xa70b638b70154edfcbb8dbbbd04900f328f32c35'
  fn: getOwners()(address[])
  is:
  - '0x4954c9004a45bde97a53b43130a1030a2b6efbb1'
  - '0xc09ac4d550474c8b2259a188431e6bac7ec1a698'
  - '0x2edbc2fea6b6a4005124b425fe59daea228d6505'
  says: the guardian Safe has three owners
  for:
  - what
- id: owner1-code
  code: '0x4954c9004a45bde97a53b43130a1030a2b6efbb1'
  is: empty
  says: Safe owner 1 has no code
  for:
  - what
- id: owner1-nonce
  nonce: '0x4954c9004a45bde97a53b43130a1030a2b6efbb1'
  min: 1
  says: Safe owner 1 has sent transactions
  for:
  - what
- id: owner2-code
  code: '0xc09ac4d550474c8b2259a188431e6bac7ec1a698'
  is: empty
  says: Safe owner 2 has no code
  for:
  - what
- id: owner2-nonce
  nonce: '0xc09ac4d550474c8b2259a188431e6bac7ec1a698'
  min: 1
  says: Safe owner 2 has sent transactions
  for:
  - what
- id: owner3-code
  code: '0x2edbc2fea6b6a4005124b425fe59daea228d6505'
  is: empty
  says: Safe owner 3 has no code
  for:
  - what
- id: owner3-nonce
  nonce: '0x2edbc2fea6b6a4005124b425fe59daea228d6505'
  min: 1
  says: Safe owner 3 has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-874c5d59, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-154, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GovernorBeta: castVoteBySig recovers the voter with ecrecover (GovernorBeta.sol 397), requires
    it non-zero (398-401) and casts that signer''s vote (402); castVote casts msg.sender directly (373-375). No
    ERC-1271 selector; 41 proposals with the latest executed, timelock admin is another address, and the guardian
    Safe holds 460,816.71 CTX above the 100,000 threshold, so the path is dormant, not closed. Re-rated LOW to INFORMATIONAL
    (PQ-19): only signed votes stop when a voter''s account takes real code; direct castVote remains. Refuter agreed;
    no corrections.'
- who: "reader-154"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, DeepSeek: GovernorBeta castVoteBySig recovers the voter with ecrecover and casts that signer's vote, while castVote records msg.sender directly; no ERC-1271 selector is present, and the latest proposal is executed with the guardian holding enough CTX to propose again."
  claims: "592eef70916c92a6bf42b8030e8846bef5fc0ea102b6b6170108229a7e34beea"
related: []
---

## What happens

The Cryptex governor counts ECDSA-signed votes or direct calls. A voter whose account takes real code loses the signed vote; a direct call works, and an EIP-7702 delegation keeps working. Its latest proposal is executed; its timelock's admin is another address. Dormant; a new proposal reopens it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x874c5d592afc6803c3dd60d6442357879f196d5b#code) recovers the voter with ecrecover and casts that address's vote; the code holds no ERC-1271 selector.
- [castVote](https://etherscan.io/address/0x874c5d592afc6803c3dd60d6442357879f196d5b#code) records the caller's own vote with no signature.
- [The governor](https://etherscan.io/address/0x874c5d592afc6803c3dd60d6442357879f196d5b#readContract) has 41 proposals, the latest executed; its guardian holds votes above the propose threshold.

## Reviewer notes

### Mechanism

castVoteBySig (GovernorBeta.sol lines 377-403) builds the EIP-712 Ballot digest, recovers the voter with ecrecover (line 397), requires a non-zero address (lines 398-401), and calls _castVote(signatory, ...) (line 402). castVote (lines 373-375) calls _castVote with msg.sender: the same ballot, unsigned. _castVote (lines 405-433) requires an Active proposal (line 411), refuses a second vote from the same address (line 417), reads the voter's prior CTX votes at the proposal's start block (line 420), adds them to forVotes or againstVotes and writes the receipt. Neither path asks the voter's account; the code holds neither ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signed vote reverts with invalid signature; an EIP-7702 delegation still recovers. At block 26,438,999 proposalCount is 41 and state(41) is Executed; votingDelay is 1 and votingPeriod 17,280, and proposal 41's endBlock 24,997,941 is the latest, so no proposal is open. The guardian 0xa70b638B70154EdfCbb8DbbBd04900F328F32c35 is a 2-of-3 Safe with three live EOA owners; it holds 460,816.71 CTX votes at block 26,438,998, above the 100,000 CTX threshold, so a new proposal can open the vote. The timelock 0xa54074b2cc0e96a43048d4a68472F7F046aC0DA8 is administered by 0xf204245b0B05E9A0780761E326552A569c1D6ceb, not this governor: queueTransaction and executeTransaction from this governor revert, so proposals here cannot execute. Dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for voters with real code: castVoteBySig has none (lines 377-403) and neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: line 397 calls the ecrecover builtin, and the runtime code calls the precompile with GAS (855afa), so nothing caps the new price.
- Ruled out: a signature another party holds and relies on: the signature is checked in the call that casts the vote, only while the proposal is Active; no replay is listed for this address.
- Ruled out: a retired copy or unused implementation: not a proxy (EIP-1967 slot empty, no upgradeTo), and 41 proposals were created here.
- Ruled out: the path closed for good: propose is public and needs votes above the 100,000 CTX threshold (lines 165-169); the guardian holds 460,816.71 CTX votes at block 26,438,998, so a new proposal can open the vote. The timelock's admin is another address, so proposals cannot execute, but the vote functions remain callable.
- Ruled out: another signed function left out: ecrecover appears only in castVoteBySig (line 397).
- Ruled out: wrong code: this address runs verified GovernorBeta code with castVoteBySig, read from the source at the block.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
