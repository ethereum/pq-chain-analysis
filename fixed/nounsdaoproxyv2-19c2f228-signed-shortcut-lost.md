---
id: nounsdaoproxyv2-19c2f228-signed-shortcut-lost
format: 2
title: A voter whose account takes real code loses the signed vote, not the direct one
status: confirmed
severity: INFORMATIONAL
justification: Only a voter that moves its account to real code loses the signed vote; the direct vote from that
  account still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  name: NounsDAOProxyV2
  code: verified
  code_url: https://etherscan.io/address/0xfad73997b009302638b33bde9629560ef010435e#code
  proxy_of: '0xfad73997b009302638b33bde9629560ef010435e'
  copies: 2
  family: 5f7db2af27458d1b9db15239ac47bb4c
  upgradeable: 'yes'
  admin: '0x52c5dcf49f10c827e070cee4adf1d006942eaab6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 92
impact: liveness
action: Tell voters to vote with castVote from their own account before moving it to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000fad73997b009302638b33bde9629560ef010435e'
  says: slot 2 of the proxy holds the logic contract 0xfad73997
  for:
  - evidence-3
  - proxy_of
- id: implcall
  call: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  fn: implementation()(address)
  is: '0xfad73997b009302638b33bde9629560ef010435e'
  says: implementation() returns the same logic contract
  for:
  - proxy_of
- id: fallback
  source: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  file: NounsDAOProxyV2.sol
  line: 114
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: the proxy delegatecalls every call to that implementation
  for:
  - evidence-3
- id: setimpl
  source: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  file: NounsDAOProxyV2.sol
  line: 83
  has: 'require(msg.sender == admin, ''NounsDAOProxy::_setImplementation: admin only'');'
  says: only the admin can replace the implementation
  for:
  - upgradeable
- id: admin
  call: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  fn: admin()(address)
  is: '0x52c5dcf49f10c827e070cee4adf1d006942eaab6'
  says: the admin is the DAO's timelock contract
  for:
  - upgradeable
- id: tlcode
  code: '0x52c5dcf49f10c827e070cee4adf1d006942eaab6'
  is: contract
  says: the timelock is a contract, not a key
  for:
  - upgradeable
- id: tladmin
  call: '0x52c5dcf49f10c827e070cee4adf1d006942eaab6'
  fn: admin()(address)
  is: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  says: the timelock's own admin is this proxy, so an upgrade goes through the DAO
  for:
  - upgradeable
- id: bysig-open
  source: '0xfad73997b009302638b33bde9629560ef010435e'
  file: NounsDAOLogicV2.sol
  lines:
  - 589
  - 604
  has: function castVoteBySig(
  says: castVoteBySig is external and checks nothing about the caller
  for:
  - what
- id: bysig-recover
  source: '0xfad73997b009302638b33bde9629560ef010435e'
  file: NounsDAOLogicV2.sol
  line: 601
  has: address signatory = ecrecover(digest, v, r, s);
  says: the voter is the address ecrecover returns
  for:
  - evidence-1
  - what
- id: bysig-zero
  source: '0xfad73997b009302638b33bde9629560ef010435e'
  file: NounsDAOLogicV2.sol
  line: 602
  has: 'require(signatory != address(0), ''NounsDAO::castVoteBySig: invalid signature'');'
  says: an empty recovery reverts the signed vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-vote
  source: '0xfad73997b009302638b33bde9629560ef010435e'
  file: NounsDAOLogicV2.sol
  line: 603
  has: castVoteInternal(signatory, proposalId, support)
  says: the vote is counted for the recovered address
  for:
  - evidence-1
  - what
- id: castvote
  source: '0xfad73997b009302638b33bde9629560ef010435e'
  file: NounsDAOLogicV2.sol
  lines:
  - 514
  - 516
  has: castVoteInternal(msg.sender, proposalId, support)
  says: castVote counts the caller's own vote
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xfad73997b009302638b33bde9629560ef010435e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic code has no ERC-1271 selector, so the voter's code is never asked
  for:
  - what
- id: bysigsel
  selector: '0xfad73997b009302638b33bde9629560ef010435e'
  fn: castVoteBySig(uint256,uint8,uint8,bytes32,bytes32)
  says: the running code exposes castVoteBySig
  for:
  - notes
- id: proposals
  call: '0x19c2f22832dda0a8f8da411a24ea25c8ce84f359'
  fn: proposalCount()(uint256)
  is: 131
  says: the governor has 131 proposals at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19c2f228, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The NounsDAOProxyV2 governor (a proxy: slot 2 and implementation() name 0xfad73997, where the
    voting code lives) counts a vote cast with an ECDSA signature that anyone relays (castVoteBySig: ecrecover,
    revert on zero, the recovered address votes) or cast by the voter calling castVote; the logic has no ERC-1271
    branch, so a voter whose account takes real code loses the signed vote and keeps castVote. Live at the block
    (131 proposals, no pause; a fresh signature recovers and stops only at the closed proposal). Re-rated LOW to
    INFORMATIONAL (migration notice, PQ-19), confirmed from source; the proxy_of and upgradeable facts are stated
    with checks because the tool read them empty. Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig counts the vote as the ecrecover result and reverts when it is none, with no ERC-1271 branch; castVote counts the caller's own vote; the proxy delegatecalls to the implementation the card names"
  claims: "2a2e7519139bca2eeef1fe8129872655bda4e10e7186ec938e8f3c38889ac63d"
related: []
---

## What happens

This governor counts a vote cast with an ECDSA signature that anyone can relay (castVoteBySig), or cast by the voter calling castVote. A voter whose account takes real code loses the signed vote and keeps castVote; an EIP-7702 delegation keeps both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0xfad73997b009302638b33bde9629560ef010435e#code) votes as the address ecrecover returns and reverts when it returns none.
- [castVote](https://etherscan.io/address/0xfad73997b009302638b33bde9629560ef010435e#code) counts the caller's own vote, with no signature.
- [The proxy](https://etherscan.io/address/0x19c2f22832dda0a8f8da411a24ea25c8ce84f359#code) delegatecalls every call to the implementation 0xfad73997, where this voting code lives.

## Reviewer notes

### Mechanism

The proxy stores its implementation in slot 2 (the NounsDAOProxyStorage layout) and delegatecalls every call to NounsDAOLogicV2 at 0xfad73997. castVoteBySig (NounsDAOLogicV2.sol 589-604) builds the EIP-712 ballot digest, takes ecrecover's result as the voter, reverts when it is zero and counts the vote for that address; under EIP-8151 an account with real code recovers as none, so the revert follows. castVote (514-516), castVoteWithReason (577-583) and castRefundableVote (528-530) call castVoteInternal with msg.sender, so the same vote stays open by a direct call. The logic has no ERC-1271 selector and no SignatureChecker, so the signed vote never asks the voter's code. The recovery uses Solidity's ecrecover built-in, which forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the signed vote: the logic code has no isValidSignature selector (0x1626ba7e, nor the shifted form).
- Ruled out: a fixed gas amount for the recovery: castVoteBySig uses Solidity's ecrecover built-in, which forwards all gas, so nothing fails under the change by itself.
- Ruled out: a governor not in use: proposalCount on the proxy is 131 at the block and implementation() returns the logic contract.
- Ruled out: another signed voting path: castVoteWithReasonAndParamsBySig (0x03420181) is absent from the implementation code.
- Ruled out: delegateBySig: that belongs to the Nouns token at 0xAc3aaFF5576CD40343651f1a32DD160Df3b36537, another address, not this governor.
- Ruled out: the logic contract as this card's address: the row is the proxy users call, which holds the proposals and receipts; the logic runs only by delegatecall.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
