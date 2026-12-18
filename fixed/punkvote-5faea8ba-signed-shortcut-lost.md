---
id: punkvote-5faea8ba-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed votes in this DAO
status: candidate
severity: INFORMATIONAL
justification: Signed votes stop only for a holder that moves its account to real code; that holder still votes
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  name: punkvote
  code: bytecode
  code_url: https://etherscan.io/address/0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71#code
  copies: 28
  family: 8269ccb07d108536977855cfbcef9e7e
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to vote with castVote from their own account once it takes real code; signed ballots stop counting
  there.
evidence_level: bytecode
checks:
- id: name
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: name()(string)
  is: punkvote
  says: the governor's name on chain is punkvote
  for:
  - name
- id: selbysig
  selector: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the code has castVoteBySig
  for:
  - what
- id: selcastvote
  selector: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: castVote(uint256,uint8)
  says: the code has castVote, a direct vote
  for:
  - action
  - what
- id: ecdsarevert
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)(uint256)
  args:
  - 1
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: a ballot whose signature recovers no address reverts in the ECDSA library
  for:
  - evidence-3
  - justification
  - what
- id: no1271
  bytecode: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-3
  - what
- id: simdirect
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '0x85724ca01d84ad1d2be91be4c80783993a04852b5f447b0fd0bbd1732ee12fc9'
  - 1
  from: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  at: 15524910
  is: '10000000000000000000000'
  says: while the proposal was active, a direct castVote by the holder counts the caller's 10,000 votes with no
    signature
  for:
  - action
  - justification
  - what
- id: simbysig
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  data: '0x3bccf4fd85724ca01d84ad1d2be91be4c80783993a04852b5f447b0fd0bbd1732ee12fc90000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001bd4e106c12aba189948ff09447370c69ae7aa2b03f498d092ed8fb18d3490608921e5a700dce6507f871d8efa2a86ded6b14a442a36df2e2aeadefa4ba88da1d2'
  from: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  at: 15524920
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'sent by the holder after its own vote, a ballot signed by 0xf39f...2266 succeeds with weight 0: the vote
    is the signer''s'
  for:
  - evidence-1
  - what
- id: callervoted
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: hasVoted(uint256,address)(bool)
  args:
  - '0x85724ca01d84ad1d2be91be4c80783993a04852b5f447b0fd0bbd1732ee12fc9'
  - '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  at: 15524920
  is: true
  says: the caller of that signed ballot had already voted on the proposal
  for:
  - evidence-1
  - what
- id: signerzero
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: getVotes(address,uint256)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - 15524906
  is: 0
  says: the signer of that ballot had no votes at the proposal's snapshot, which is the weight returned
  for:
  - evidence-1
  - what
- id: holdervotes
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: getVotes(address)(uint256)
  args:
  - '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: '10000000000000000000000'
  says: 0x23c1 holds 10,000 votes of the governor's token
  for:
  - what
- id: supply
  call: '0x1948842e00cddd78f9bdbf4cce36a258d9eda2ae'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the token's whole supply is 10,000 tokens, so 0x23c1 holds all votes
  for:
  - what
- id: holdereoa
  code: '0x23c14e77e980e8d90851c72678ec5f4255af7874'
  is: empty
  says: the holder is a plain account with no code, so its signature counts today
  for:
  - what
- id: noproposal
  logs: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  topic: '0x7d84a6263ae0d98d3329bd7b46bb4e8d6f98cd35a7adb45c274c8b7fd5ebd5e0'
  from: 26438000
  to: 26438999
  count: 0
  says: no proposal was created in the 1,000 blocks up to the block
  for:
  - what
- id: period
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: votingPeriod()(uint256)
  is: 100
  says: voting lasts 100 blocks
  for:
  - what
- id: delay
  call: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  fn: votingDelay()(uint256)
  is: 1
  says: voting starts 1 block after a proposal
  for:
  - what
- id: txvote
  tx: '0x29c694fe63dd104d8fb9ec0b2be5b979b71b93d09595115a53366f346bf30017'
  to: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  ok: true
  says: a transaction to the governor succeeded in block 15,524,916
  for:
  - evidence-2
- id: logvote
  logs: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  topic: '0xb8e138887d0aa13bab447e82de9d5c1777041ecd21ca36ba824ff1e6c07ddda4'
  topics:
  - '0x00000000000000000000000023c14e77e980e8d90851c72678ec5f4255af7874'
  from: 15524843
  to: 15525842
  count: 1
  has: 21e19e0c9bab2400000
  says: 0x23c1 cast one vote with weight 10,000 tokens on the proposal
  for:
  - evidence-2
- id: logexec
  logs: '0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71'
  topic: '0x712ae1383f79ac853f8d882153778e0260ef8f03b504e2866e0593e04d2b291f'
  from: 15524843
  to: 15525842
  count: 1
  has: 85724ca01d84ad1d2be91be4c80783993a04852b5f447b0fd0bbd1732ee12fc9
  says: the proposal was executed
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-37, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: punkvote governor (unverified): a holder votes by direct castVote or an ECDSA-signed ballot that
    counts for its signer; a holder with real code loses only the signed ballot. Refuter objected that ''no vote
    is open'' was backed only for the last 1,000 blocks; the reader reworded it to ''no proposal was made in the
    last 1,000 blocks''. The governor has no timelock and holds 0.0009 ETH. INFORMATIONAL PQ-19 notice; candidate.'
- who: "reader-37"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig is ECDSA-only (ecdsarevert, no 1626ba7e in code), counts for the signer (simbysig, callervoted), and castVote counts the holder's votes directly (simdirect); no other finding"
  claims: "8305519481f87cd7fdd63f4b88b1eb1215cf692a45d200de7ca7725a9ef5f347"
related: []
---

## What happens

Holders of this DAO governor's token vote by direct call or by an ECDSA-signed ballot that counts for the signer. A holder whose account takes real code loses only the signed ballot; an EIP-7702 delegation keeps it. One plain account holds all votes; no proposal was made in the last 1,000 blocks.

## Evidence

- [Sent by the holder after its own vote](https://etherscan.io/address/0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71#code) in block 15,524,920, a ballot signed by another key is accepted with weight 0: the vote counts for the signer.
- [The holder voted by direct call](https://etherscan.io/tx/0x29c694fe63dd104d8fb9ec0b2be5b979b71b93d09595115a53366f346bf30017) with all 10,000 votes on a September 2022 proposal, which was then executed.
- [A malformed ballot](https://etherscan.io/address/0x5faea8ba0f14dfdd004f1c7ad6adffd9bc38fb71#code) reverts with "ECDSA: invalid signature", and the code holds no ERC-1271 check for signers with real code.

## Reviewer notes

### Mechanism

The runtime code has the selectors of an OpenZeppelin Governor (4.6 to 4.8 shape: castVoteWithReasonAndParamsBySig, no nonces, no clock). castVoteBySig hashes the EIP-712 ballot (BALLOT_TYPEHASH, proposalId, support) under the domain 'punkvote', recovers the signer with ECDSA (malformed signatures revert with the ECDSA library's messages) and casts the vote for the recovered address, with that address's past votes as weight. Simulated at block 15,524,920, while the September 2022 proposal was active and after 0x23c1 had voted, castVoteBySig sent by 0x23c1 with a ballot signed by another key succeeds with weight 0, so the vote is the signer's, not the caller's. castVote(proposalId, support) counts msg.sender's votes with no signature (weight 10,000 tokens for 0x23c1 at block 15,524,910). The voting token 0x1948842e (punks, behind an EIP-1967 proxy) has a supply of 10,000 tokens; 0x23c1, a plain account, holds all of the votes at the block. Proposal threshold is 0, voting delay 1 block and voting period 100 blocks; no ProposalCreated log is in blocks 26,438,000 to 26,438,999, so no vote is open at the block. Under EIP-8151 a holder whose account has real code gets no address back from the recovery, the ECDSA library reverts, and the signed ballot fails; castVote from the account itself still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: unused implementation: this address is a standalone governor with its own name and token, and it ran a proposal to execution in September 2022; the 27 other addresses with this code are their own rows.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the code takes the remaining gas (GAS just before it); the dossier lists no replays.
- Ruled out: a signed path that is closed for good: the proposal threshold is 0, so anyone can open a vote again, and the holder is a plain account that can sign today.
- Ruled out: the token's own permit and delegateBySig belong to the token's contract, not to this governor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
