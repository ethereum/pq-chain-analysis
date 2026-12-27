---
id: luckyelephantdao-16b1937c-own-signature-only-exit
format: 2
title: Lucky Elephant DAO votes are lost when a holder's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its own account to real code first can no longer vote.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f'
  name: LuckyElephantDAO
  code: verified
  code_url: https://etherscan.io/address/0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32e3516dd27f67ba73d06aa4c07f8dab552f7599'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell NFT holders to vote before moving their accounts to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: same-caller
  source: '0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f'
  file: LuckyElephantDAO.sol
  line: 726
  has: require(recoveredSigner == msg.sender, "Invalid signature");
  says: the recovered signer must equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f'
  file: LuckyElephantDAO.sol
  line: 743
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile and no other path
  for:
  - evidence-1
  - what
- id: adds-votes
  source: '0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f'
  file: LuckyElephantDAO.sol
  line: 729
  has: proposal.yayVotes += numVotes;
  says: the tally grows in submitSignedVote after the signature check
  for:
  - evidence-2
  - justification
  - what
- id: holder-gate
  source: '0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f'
  file: LuckyElephantDAO.sol
  lines:
  - 784
  - 786
  has: function isNFTHolder(address user) public view returns (bool) {
  says: only holders of the Lucky Elephant NFT can vote, so they are the users affected
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-16b1937c, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LuckyElephantDAO (verified, not upgradeable, holds nothing priced) counts a holder''s vote only
    when the ECDSA signer recovered in submitSignedVote equals msg.sender (line 726), so the old PQ-20 label is
    wrong: it compares with the caller, not with the code''s own address. Moved to PQ-16 own-signature-only-exit,
    INFORMATIONAL: a holder who moves its account to real code can no longer vote, while an EIP-7702 delegation
    keeps working. Fix: holders vote before moving to real code. Reader''s correction after the refuter agreed:
    dropped the Evidence sentence and check about the Merkle path, which back no claim about the signature.'
- who: "reader-123"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitSignedVote (LuckyElephantDAO.sol:726,743) needs ecrecover==msg.sender; only function adding votes (729,731); never paused, owner is an EOA; sender is voter so vouch covers."
  claims: "4b388c2e716c47a8d816b9df9880633f5490963c289cdaf49e05a5f339cd3e4a"
related: []
---

## What happens

Lucky Elephant DAO counts a holder's vote only when its ECDSA signature recovers to the sender's own address. A holder whose account takes real code can no longer vote. An EIP-7702 delegation keeps working.

## Evidence

- [submitSignedVote](https://etherscan.io/address/0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f#code) requires the recovered signer to equal msg.sender.
- [Votes are added](https://etherscan.io/address/0x16b1937c0cc2c0a5a2c854e2e2e9f84d8906305f#code) in submitSignedVote, after that check.

## Reviewer notes

### Mechanism

submitSignedVote (lines 715-735) is open to NFT holders during a proposal's window. It hashes the vote with msg.sender, recovers the signer with ecrecover (recoverSigner, line 743) and requires it to equal msg.sender (line 726), then adds the vote to the tally (lines 728-732). executeProposal only reads the tally (line 698). No other function adds votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so its vote reverts with Invalid signature. The amended text lets the sender vouch from its own code, and the voter is the sender here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old root issue 7702-own-key-only (PQ-20) is wrong: the recovered address is compared with msg.sender, not with the address the code runs at, and this is no delegate code.
- Ruled out: No ERC-1271 path and no direct vote: verified source has no function that adds votes other than submitSignedVote (lines 698-735 read).
- Ruled out: Not upgradeable: the owner is an EOA that can change the fee, collections and withdrawals, none of which touches voting.
- Ruled out: Fixed-gas recovery: the ecrecover is called with all gas by Solidity, no constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
