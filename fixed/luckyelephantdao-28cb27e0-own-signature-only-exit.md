---
id: luckyelephantdao-28cb27e0-own-signature-only-exit
format: 2
title: LuckyElephantDAO members lose their vote once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A vote counts only with the voter's own ECDSA signature; a member that moves to real code loses it.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  name: LuckyElephantDAO
  code: verified
  code_url: https://etherscan.io/address/0x28cb27e0039a2f85821e4ba3498679528c9ddbfa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32e3516dd27f67ba73d06aa4c07f8dab552f7599'
value:
  usd: 7
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Warn members that an account moved to real code cannot vote here; an EIP-7702 delegation still votes.
evidence_level: source
checks:
- id: msghash
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  line: 739
  has: bytes32 messageHash = keccak256(abi.encodePacked(proposalIndex, voteType, numVotes, msg.sender));
  says: the signed vote message includes the caller's address
  for:
  - evidence-1
- id: sigcheck
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  lines:
  - 742
  - 745
  has: require(recoveredSigner == msg.sender, "Invalid signature");
  says: the recovered signer must be the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  line: 771
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: recoverSigner uses ecrecover with no ERC-1271 alternative
  for:
  - action
  - what
- id: only-votes
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  lines:
  - 747
  - 752
  has: proposal.yayVotes += numVotes; } else { proposal.nayVotes += numVotes;
  says: votes are added only after the signature check in submitSignedVote
  for:
  - justification
  - what
- id: member
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  line: 643
  has: require(isNFTHolder(msg.sender), "NOT_A_DAO_MEMBER");
  says: only holders of a listed NFT collection may call the member functions
  for:
  - what
- id: collection0
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: nftCollections(uint256)(address)
  args:
  - 0
  is: '0x42de23cc51a8425c248c9801395dd47bd1996152'
  says: the first listed collection is 0x42de23cc
  for:
  - what
- id: collection1
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: nftCollections(uint256)(address)
  args:
  - 1
  reverts: true
  says: only one collection is listed
  for:
  - what
- id: nft-name
  call: '0x42de23cc51a8425c248c9801395dd47bd1996152'
  fn: name()(string)
  is: Lucky Elephant Club
  says: the listed collection is the Lucky Elephant Club NFT
  for:
  - what
- id: numprop
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: numProposals()(uint256)
  is: 9
  says: nine proposals were created
  for:
  - what
- id: last-prop
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: proposals(uint256)(string,uint256,uint256,uint256,bool,bool,uint8,address,bytes32)
  args:
  - 8
  is:
  - 'My proposal is for us to build the metaverse on ethereum with project called XYZ.


    Here is there contract address:

    0x42de23cc51A8425C248C9801395DD47BD1996152 '
  - 1728006047
  - 0
  - 0
  - false
  - false
  - 0
  - '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the last proposal's deadline was 1728006047 (2024-10-04) and it received no votes
  for:
  - what
- id: duration
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  line: 676
  has: proposal.deadline = block.timestamp + 5 minutes;
  says: a proposal is open for five minutes
  for:
  - what
- id: not-paused
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: paused()(bool)
  is: false
  says: the contract is not paused, so members can open proposals
  for:
  - what
- id: fee
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: proposalFee()(uint256)
  is: 0
  says: opening a proposal costs nothing at the block
  for:
  - what
- id: withdraw
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  lines:
  - 818
  - 819
  has: payable(communityWallet).transfer(address(this).balance);
  says: the ETH held goes only to the community wallet, by the owner
  for:
  - whose
- id: fee-paid
  source: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  file: LuckyElephantDAO.sol
  line: 672
  has: require(msg.value >= proposalFee, "INSUFFICIENT_PROPOSAL_FEE");
  says: the ETH held comes from proposal fees
  for:
  - whose
- id: owner
  call: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  fn: owner()(address)
  is: '0x32e3516dd27f67ba73d06aa4c07f8dab552f7599'
  says: the owner at the block
  for:
  - what
- id: owner-live
  nonce: '0x32e3516dd27f67ba73d06aa4c07f8dab552f7599'
  min: 283
  says: the owner has sent transactions
  for:
  - what
- id: no-proxy
  storage: '0x28cb27e0039a2f85821e4ba3498679528c9ddbfa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28cb27e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LuckyElephantDAO: submitSignedVote, the only way to add a vote, requires the recovered ECDSA signer
    to equal the caller, with no ERC-1271 path; this is not account logic. Moved to own-signature-only-exit, PQ-16
    INFORMATIONAL: a member whose account takes real code can no longer vote. No money depends on votes; the 0.004
    ETH is proposal fees only the owner sends. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: submitSignedVote is the only writer of votes and requires the recovered signer to equal the caller with no ERC-1271 path, and the card states the path state read at the block (no proposal open, none paused, members can open one)"
  claims: "aadb45a29cc63e57dba675ceed3db42037e6983e5abb4b8f3bcb67bde02af397"
related: []
---

## What happens

LuckyElephantDAO lets Lucky Elephant Club NFT holders vote, and a vote counts only with an ECDSA signature that recovers to the voter. A member whose account takes real code cannot vote; an EIP-7702 delegation keeps working. No proposal is open; the last closed in October 2024.

## Evidence

- [submitSignedVote](https://etherscan.io/address/0x28cb27e0039a2f85821e4ba3498679528c9ddbfa#code) hashes the vote with the caller's address and requires the recovered signer to be the caller.

## Reviewer notes

### Mechanism

submitSignedVote (lines 730-755) is open to callers holding a token of a listed collection (onlyNFTHolder, line 643; the only listed collection is the Lucky Elephant Club NFT). It hashes proposalIndex, voteType, numVotes and msg.sender (line 739), recovers the signer with ecrecover over the eth_sign prefix (recoverSigner, line 771) and requires it to equal msg.sender (line 745) before adding numVotes (lines 748-752). It is the only function that writes yayVotes or nayVotes. Under EIP-8151 an account with real code recovers nothing, so a member that migrates to real code (and sends its own transactions under EIP-8141) can no longer vote. executeProposal (lines 716-722) only adds or removes a collection; the owner can do the same without a vote (ownerAddNFTCollection, ownerRemoveNFTCollection). Proposals last five minutes (line 676); 9 were created, the last closing at timestamp 1728006047 (2024-10-04) with no votes. createProposal is open to members: the contract is not paused and the fee is 0. The owner is an EOA with nonce 283.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-20 (the row's old root issue): the recovered address is compared with the caller (line 745), not with the address the code runs at, so this is not account logic.
- Ruled out: An ERC-1271 or direct vote path: none; yayVotes and nayVotes are written only at lines 749 and 751 inside submitSignedVote, which always requires the signature.
- Ruled out: Funds depending on votes: executeProposal only adds or removes an NFT collection (lines 716-722), which the owner can also do directly; the ETH held is proposal fees that only the owner sends to the community wallet (lines 818-819).
- Ruled out: A gas amount fixed in the code: the recovery is Solidity's ecrecover builtin, which forwards all gas; the dossier lists no replays and no recoveries in the trace window.
- Ruled out: Proxies or copies: the EIP-1967 slot is empty and the address does not appear in the copies table; the dossier lists no copies or dependents.
- Ruled out: Path closed: not closed; any member can open a proposal (not paused, fee 0) and the owner is a live EOA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
