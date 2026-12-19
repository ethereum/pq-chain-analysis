---
id: alongsidegovernor-2a76c583-signed-shortcut-lost
format: 2
title: 'Dormant Alongside test governor: signed votes stop for voters with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes of voters who move to real code stop; castVote still works, and no vote can count
  today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  name: AlongsideGovernor
  code: verified
  code_url: https://etherscan.io/address/0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71#code
  copies: 3
  family: 8582c08c9ffde14b05aa200cf23c722d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If voting restarts, tell voters to call castVote, not sign votes, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  fn: name()(string)
  is: Alongside Governor
  says: the governor's name is Alongside Governor
  for:
  - what
- id: sig-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 446
  - 459
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA from the Ballot digest and casts that address's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig2-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 465
  - 491
  has: address voter = ECDSA.recover(
  says: castVoteWithReasonAndParamsBySig does the same for the extended ballot
  for:
  - what
- id: direct-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 413
  - 415
  has: address voter = _msgSender();
  says: castVote casts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 153
  - 155
  has: if (signer == address(0)) {
  says: a zero ecrecover result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-zero
  call: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  data: '0x3bccf4fd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a signed vote whose signature recovers zero reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-call
  call: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '1'
  - '1'
  reverts_with: 'Governor: unknown proposal id'
  says: castVote takes no signature and reaches the proposal check
  for:
  - action
  - what
- id: no1271
  bytecode: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  has: 1626ba7e
  absent: true
  says: the governor's code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  has: 20c13b0b
  absent: true
  says: the governor's code holds no legacy ERC-1271 selector
  for:
  - what
- id: token
  call: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  fn: token()(address)
  is: '0x05eFB7a5FeC6ecf1FF20e691AEFb355744f4a465'
  says: votes are counted in the token at 0x05ef...a465
  for:
  - what
- id: tok-name
  call: '0x05efb7a5fec6ecf1ff20e691aefb355744f4a465'
  fn: name()(string)
  is: Test ABCD 3
  says: the voting token's name is Test ABCD 3
  for:
  - what
- id: votes-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/governance/extensions/GovernorVotes.sol
  line: 29
  has: return token.getPastVotes(account, blockNumber);
  says: the governor reads a voter's weight from the token's getPastVotes
  for:
  - what
- id: cast-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 523
  - 525
  has: uint256 weight = _getVotes(account, proposal.voteStart.getDeadline(), params);
  says: every vote, signed or direct, reads the voter's weight from the token
  for:
  - justification
  - what
- id: propose-src
  source: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  file: lib/openzeppelin-contracts/contracts/governance/Governor.sol
  lines:
  - 251
  - 254
  has: getVotes(_msgSender(), block.number - 1) >= proposalThreshold(),
  says: propose first reads the proposer's votes from the token
  for:
  - what
- id: tok-impl
  call: '0x93ba52ff634989e3e8e48ffa12ffe5c94d9101db'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x05efb7a5fec6ecf1ff20e691aefb355744f4a465'
  is: '0xfaaDBc324dC6CDD8eab3E726a344a2487Ab99Fb4'
  says: the token is a proxy running the code at 0xfaad...9fb4
  for:
  - evidence-2
  - what
- id: impl-novotes
  bytecode: '0xfaadbc324dc6cdd8eab3e726a344a2487ab99fb4'
  has: 3a46b1a8
  absent: true
  says: the token's code has no getPastVotes selector
  for:
  - evidence-2
  - what
- id: tok-pastvotes
  call: '0x05efb7a5fec6ecf1ff20e691aefb355744f4a465'
  fn: getPastVotes(address,uint256)(uint256)
  args:
  - '0x021af7759a76292850f74fb464f48e093c7d8159'
  - '26438000'
  reverts: true
  says: the token answers no getPastVotes query
  for:
  - evidence-2
  - justification
  - what
- id: gov-getvotes
  call: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  fn: getVotes(address,uint256)(uint256)
  args:
  - '0x021af7759a76292850f74fb464f48e093c7d8159'
  - '26438998'
  reverts: true
  says: the governor's vote count reverts at the block
  for:
  - justification
  - what
- id: tok-admin
  storage: '0x05efb7a5fec6ecf1ff20e691aefb355744f4a465'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000093ba52ff634989e3e8e48ffa12ffe5c94d9101db'
  says: the token's proxy admin is 0x93ba...01db
  for:
  - evidence-2
  - what
- id: pa-owner
  call: '0x93ba52ff634989e3e8e48ffa12ffe5c94d9101db'
  fn: owner()(address)
  is: '0x3a6D0F89a4194A35a485da87cEc95c23De153E65'
  says: the proxy admin's owner is 0x3a6d...3e65
  for:
  - action
  - evidence-2
  - what
- id: w-owners
  call: '0x3a6d0f89a4194a35a485da87cec95c23de153e65'
  fn: getOwners()(address[])
  is:
  - '0x021aF7759a76292850F74FB464f48E093c7D8159'
  says: 0x3a6d...3e65 has one owner, 0x021a...8159
  for:
  - action
  - evidence-2
- id: w-threshold
  call: '0x3a6d0f89a4194a35a485da87cec95c23de153e65'
  fn: getThreshold()(uint256)
  is: '1'
  says: that owner alone can act for 0x3a6d...3e65
  for:
  - action
  - evidence-2
- id: d-eoa
  code: '0x021af7759a76292850f74fb464f48e093c7d8159'
  is: empty
  says: 0x021a...8159 is an account with no code
  for:
  - evidence-2
- id: d-nonce
  nonce: '0x021af7759a76292850f74fb464f48e093c7d8159'
  min: 273
  says: 0x021a...8159 has sent at least 273 transactions
  for:
  - evidence-2
- id: upg-admin
  call: '0x93ba52ff634989e3e8e48ffa12ffe5c94d9101db'
  data: '0x99a88ec400000000000000000000000005efb7a5fec6ecf1ff20e691aefb355744f4a465000000000000000000000000faadbc324dc6cdd8eab3e726a344a2487ab99fb4'
  from: '0x3a6D0F89a4194A35a485da87cEc95c23De153E65'
  is: 0x
  says: 0x3a6d...3e65 can upgrade the token's code at the block
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x93ba52ff634989e3e8e48ffa12ffe5c94d9101db'
  data: '0x99a88ec400000000000000000000000005efb7a5fec6ecf1ff20e691aefb355744f4a465000000000000000000000000faadbc324dc6cdd8eab3e726a344a2487ab99fb4'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot
  for:
  - evidence-2
  - what
- id: timelock
  call: '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  fn: timelock()(address)
  is: '0x817Dc784b088c0e1De5F9b342De6DFa311D95600'
  says: the governor's timelock is 0x817d...5600
  for:
  - notes
- id: g2-token
  call: '0xb6a6f2a56693dc4f893f8396d945f7dfe03aa9ba'
  fn: token()(address)
  is: '0xF17A3fE536F8F7847F1385ec1bC967b2Ca9caE8D'
  says: the governor at 0xb6a6...a9ba counts votes of the token at 0xf17a...ae8d
  for:
  - notes
- id: g2-name
  call: '0xb6a6f2a56693dc4f893f8396d945f7dfe03aa9ba'
  fn: name()(string)
  is: Alongside Governor
  says: 0xb6a6...a9ba is also named Alongside Governor
  for:
  - notes
- id: g2-timelock
  call: '0xb6a6f2a56693dc4f893f8396d945f7dfe03aa9ba'
  fn: timelock()(address)
  is: '0x4c362faB50Bc81F0F58ef2DA6b6E10b55FC1d478'
  says: its timelock is 0x4c36...d478, not this governor's
  for:
  - notes
- id: amkt-sym
  call: '0xf17a3fe536f8f7847f1385ec1bc967b2ca9cae8d'
  fn: symbol()(string)
  is: AMKT
  says: that token is AMKT
  for:
  - notes
- id: eth-0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71'
  is: '0'
  says: the governor holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2a76c583, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlongsideGovernor 0x2a76c583 (OZ 4.8 Governor): castVoteBySig and castVoteWithReasonAndParamsBySig
    recover the voter with ECDSA.recover and revert on a zero recovery, with no ERC-1271 path. castVote still lets
    a voter vote directly. It is dormant at block 26,438,999: its voting token 0x05ef...a465 (''Test ABCD 3'') has
    no getPastVotes, so propose and every vote revert. The token''s proxy admin 0x93ba..., owned by the 1-of-1 wallet
    0x3a6d... of EOA 0x021a..., can upgrade the token and restart voting. INFORMATIONAL PQ-19, impact liveness,
    whose null. The AMKT governor 0xb6a6...a9ba (timelock 0x4c36...) is a separate deployment. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only signed votes beside castVote, dormancy from missing token vote support, and a live token upgrade path; no duplicate is listed."
  claims: "d4440b4bd8be202b1921363f6fadb21a52575b4f5bc3836883568b40b350e117"
related: []
---

## What happens

Alongside Governor takes votes by ECDSA signature or by castVote. A voter whose account takes real code loses the signed vote, keeps castVote; an EIP-7702 delegation keeps working. Dormant: its token, Test ABCD 3, keeps no votes, so every vote reverts; the token's upgrade admin can change that.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2a76c583a96e2cdeb04d93a4c568b6fe20394e71#code) counts the vote of the address ECDSA recovers; a zero recovery reverts. castVote counts the caller's vote.
- [Test ABCD 3](https://etherscan.io/address/0x05efb7a5fec6ecf1ff20e691aefb355744f4a465#code) has no getPastVotes; its proxy admin, owned by a one-owner wallet of 0x021a...8159, can upgrade it.

## Reviewer notes

### Mechanism

castVoteBySig and castVoteWithReasonAndParamsBySig (Governor lines 446-491) recover the voter from an EIP-712 ballot digest with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas and reverts with 'ECDSA: invalid signature' on a zero result (ECDSA lines 153-155, 27). Under EIP-8151 ecrecover returns zero for a voter whose account has real code, so that voter's signed vote reverts; castVote (lines 413-415) counts the caller's own vote with no signature. There is no ERC-1271 branch. Every vote reads the voter's weight through _getVotes (lines 523-525), which calls getPastVotes on the token (GovernorVotes line 29); propose reads the proposer's votes the same way (lines 251-254). The token at 0x05ef...a465, named Test ABCD 3, is a proxy running 0xfaad...9fb4, whose code has no getPastVotes selector; at block 26,438,999 the token's getPastVotes and the governor's getVotes revert, so no proposal can be made and no vote, signed or direct, can count. The token's proxy admin 0x93ba...01db is owned by 0x3a6d...3e65, a wallet with threshold 1 whose one owner is 0x021a...8159, an account with no code; an eth_call shows it can upgrade the token at the block, which could give it vote records and restart voting.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: neither ERC-1271 selector is in the governor's code, and the signed vote functions have no such branch (Governor lines 446-491).
- Ruled out: a closed path for good: the token's proxy admin can upgrade the token at the block, after which votes could count again.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and no party holds a signature that the governor checks later.
- Ruled out: the governor that counts AMKT votes: 0xb6a6...a9ba, also named Alongside Governor, uses the AMKT token at 0xf17a...ae8d and the timelock 0x4c36...d478; it is a separate deployment with its own state and a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
