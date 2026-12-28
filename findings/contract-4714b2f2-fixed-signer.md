---
id: contract-4714b2f2-fixed-signer
format: 2
title: Bid escrow payouts wait on the operator's fixed signer key vouching
status: candidate
severity: CRITICAL
justification: Bidders' deposits leave only on the fixed signer's signature; bidders cannot make that account
  vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  code: decompiled
  code_url: code/0xab09d187056cfe698f4a49e464a56a53c34a9420758fc035e6f31d1f91726d19.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Sign the cancel or claim of every open bid before the signer account takes code that does not vouch; an
  EIP-7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: sigcmp
  bytecode: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  has: 7351d87492c2fef5a0edf6e23208d9a02c61b0d08b14
  says: the recovered address is compared with a constant signer
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  has: 59578063715018a6146100fc5780638da5cb5b14610111578063912f6e3614610139578063f1706a921461014c578063f2fde38b1461015f57600080fd5b8063152424631461008b5780634835df99146100b457806351ae257c146100c957806369fe0e2d146100dc575b600080fd
  says: 'the dispatcher lists nine selectors: the Ownable pair, the fee setter and the bid functions among them;
    none sets the signer'
  for:
  - justification
  - what
- id: badsig
  bytecode: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  has: 6261642d7369676e6174757265
  says: the code reverts with bad-signature
  for:
  - evidence-1
  - what
- id: sel-make
  bytecode: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  has: 63912f6e36
  says: the function selector is in the dispatcher
  for:
  - what
  - whose
- id: sel-cancel
  bytecode: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  has: 6351ae257c
  says: the function selector is in the dispatcher
  for:
  - what
- id: sel-claim
  bytecode: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  has: 63f1706a92
  says: the function selector is in the dispatcher
  for:
  - what
- id: owner
  call: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  fn: owner()(address)
  args: []
  is: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  says: the owner is the same address as the fixed signer
  for:
  - action
  - justification
  - what
- id: signer
  code: '0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - justification
- id: bid0
  storage: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  slot: '0xb98b78633099fa36ed8b8680c4f8092689e1e04080eb9cbb077ca38a14d7e384'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: bid 5 is open (reserved)
  for:
  - whose
- id: bid1
  storage: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  slot: '0x59dd4b18488d12f51eda69757a0ed42a2010c14b564330cc74a06895e60c077b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: bid 6 is open (reserved)
  for:
  - whose
- id: bid2
  storage: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  slot: '0xd3604db978f6137b0d18816b77b2ce810487a3af08a922e0b184963be5f3adfc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: bid 10 is open (reserved)
  for:
  - whose
- id: bid3
  storage: '0x4714b2f2379ddc19d19be84e982da707f4ecfc61'
  slot: '0xab9952baf6478d8cfb7253ce86a6c53a7b7549582c76210b1581ae682b7e556f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: bid 11 is open (reserved)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4714b2f2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole ETH balance (0.004701 ETH) is the deposits of four open reserved bids (ids 5,
    6, 10, 11 in mapping slot 2), so it is bidders'' deposits (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bid escrow: bids leave only through cancel or claim with a signature from a signer
    written into the code (also the owner, no code); payouts forward all gas. Re-rated HIGH to INFORMATIONAL, PQ-17,
    funds-locked. The refuter showed the whole balance is bidders'' deposits in open bids; the reader set whose
    = users with storage checks of the open bids.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked the claims against the node re-runs in brief.md, all ok, and against the decompilation the card cites: makeBid, cancelBid and claimBid each compare the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b (PUSH20 in the runtime code) and revert bad-signature otherwise; the nine-selector dispatcher holds only the three bid functions, owner() and the owner-only setFee/renounceOwnership/transferOwnership, none of which moves ETH or writes the signer, and the contract is no proxy, so the signer is fixed and no user can revive the check. Four bids read open at the block, so bidders' held deposits are what locks. The unfixed: third-party reading holds: bidders lose, the signer's account (which is also the owner) is the only one that could vouch, and no setter exists for anyone to use."
  claims: "349f542c6111bb1182a70f56f29498407a4c4b295a0b1a34f80e2c8bb54d3b22"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 12 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "c975aa5058d12fa2d18dd37d1bf6638b7176f79fdc97f262968888895eb168d5"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: all 12 checks pass; escrow payouts compare the recovered address with a fixed signer, and no setter changes that signer."
  claims: "c975aa5058d12fa2d18dd37d1bf6638b7176f79fdc97f262968888895eb168d5"
related: []
---

## What happens

Bidders deposit ETH with makeBid, and it leaves only by cancelBid or claimBid; all three need an ECDSA signature of a signer written into the code. The signer key is a constant no setter changes, and the bidders cannot make its account vouch once it takes code that does not.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4714b2f2379ddc19d19be84e982da707f4ecfc61#code) compares the recovered address with the constant 0x51d87492c2fef5a0edf6e23208d9a02c61b0d08b and reverts with bad-signature.

## Reviewer notes

### Mechanism

makeBid, cancelBid and claimBid each recover a signature with ecrecover and require it to equal the constant 0x51d8…d08b, else revert bad-signature. cancelBid and claimBid then send the stored bid amount to the caller, claimBid also a fee to the constant; the three CALLs in the code forward all gas. The other functions are setFee, renounceOwnership and transferOwnership, owner-only; none moves ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An owner rescue: the owner functions only set the fee or change the owner.
- Ruled out: Replacing the signer: it is a constant in the code and the contract is not a proxy; no selector among the dispatcher's nine writes it, so the bidders cannot revive the check and this stays unfixed: third-party.
- Ruled out: A 2,300-gas limit on payouts: the bytecode's CALLs pass all remaining gas.

### Questions

- Which bids are open at the block (needs the contract's Bidded, BidCanceled and BidClaimed events).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
