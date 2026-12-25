---
id: liqdlending-e3e0e805-entry-by-own-signature-only
format: 2
title: Liqd loan offers stop working for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the borrower or lender loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  name: LiqdLending
  code: verified
  code_url: https://etherscan.io/address/0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell lenders and borrowers to sign offers only from accounts without real code; such accounts can still
  take offers.
evidence_level: source
checks:
- id: sender-branch
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  lines:
  - 79
  - 91
  has: if (msg.sender == _payload.borrower) {
  says: createLoan is sent by the borrower or the lender, and checks the other party's signature; any other sender
    reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-lender
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  line: 81
  has: ECDSA.recover(messageHash, _sig) == _payload.lender
  says: when the borrower sends, the lender's address must be recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: recover-borrower
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  line: 86
  has: ECDSA.recover(messageHash, _sig) == _payload.borrower
  says: when the lender sends, the borrower's address must be recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: coffer
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  line: 109
  has: require(msg.sender == _payload.borrower, "The caller is not borrower");
  says: createCOffer is sent only by the borrower
  for:
  - action
  - evidence-2
  - what
- id: coffer-recover
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  line: 128
  has: ECDSA.recover(messageHash, _sig) == _payload.lender
  says: createCOffer recovers the lender's signature with ECDSA
  for:
  - evidence-2
- id: escrow
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  lines:
  - 171
  - 180
  has: escrow[_payload.nftAddress][_payload.nftTokenId] = _payload.borrower;
  says: a loan escrows the borrower's NFT in this contract
  for:
  - whose
- id: pay-borrower
  source: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  file: contracts/LiqdLending.sol
  lines:
  - 182
  - 187
  has: _payload.lender,
  says: the loan is paid from the lender to the borrower
  for:
  - whose
- id: open
  call: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  fn: onlyExitLoan()(bool)
  args: []
  is: false
  says: new loans are not switched off at the block
  for:
  - what
- id: loans-made
  call: '0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94'
  fn: id()(uint256)
  args: []
  is: 47
  says: 47 loans were opened before the block
  for:
  - notes
- id: owner-eoa
  code: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: owner-live
  nonce: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: 491
  says: the owner has sent 491 transactions
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3e0e805, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LiqdLending: createLoan and createCOffer check the other party''s offer signature with ECDSA only
    (no ERC-1271), and the sender must be the borrower or the lender (lines 79-91, 109), so the signer cannot relay
    its own offer; new loans are still open (onlyExitLoan false). PQ-21 INFORMATIONAL migration notice with unfixed:
    no-vouch under the lead''s interim rule (15:00 UTC on #209) (the old note said third-party). Refuter agrees;
    no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. LiqdLending: createLoan and createCOffer check the other party's offer signature with ECDSA only (no ERC-1271), and the sender must be the borrower or the lender (lines 79-91, 109), so the signer cannot relay its own offer; new loans are still open (onlyExitLoan false). PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209) (the old note said third-party). Refuter agrees; no corrections."
  claims: "21511803780c04a0682e6eaba7da65834f1e67e9aace5e35af1f550d0cf3b41b"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the borrower or lender sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the borrower or lender loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "6100319f9c820f0dd78547cfa8c9a33ad73cc3a21472649c0fba226619e8ee4a"

related: []
---

## What happens

Liqd opens an NFT-backed loan when one party sends the other party's ECDSA-signed offer. The party that sends it loses the loan if the signer's signature fails, so it can call the signer's wallet first. An EIP-7702 delegation keeps working. New loans are open.

## Evidence

- [createLoan](https://etherscan.io/address/0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94#code) needs the caller to be one party and recovers the other party's signature with ECDSA.
- [createCOffer](https://etherscan.io/address/0xe3e0e805cbc94d59547c36a9eb6d09c7d5425f94#code) needs the borrower as caller and the lender's ECDSA signature.

## Reviewer notes

### Mechanism

createLoan (LiqdLending.sol, lines 53-95) hashes the loan payload with the Ethereum signed-message prefix. If msg.sender is the payload's borrower it requires ECDSA.recover to return the lender; if msg.sender is the lender it requires the borrower; any other sender reverts (lines 79-91). createCOffer (lines 101-134) requires msg.sender to be the borrower and recovers the lender. _createLoan then escrows the borrower's NFT in this contract and pays the loan from the lender to the borrower. So the signer of an offer never sends the call that checks its signature: the counterparty does, and no relayer that is not a party can send it. The borrower or lender sends the call and loses by it (the loan does not open); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. An account with real code can still open a loan as the sender against an offer an EOA signed. Repayment (repayLoan, msg.sender is the borrower) and liquidation (liquidateLoan, anyone after the end time) take no signature, so open loans are not affected. The owner can stop new loans with setOnlyExitLoan; onlyExitLoan is false at the block and id() is 47.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: createLoan and createCOffer only call ECDSA.recover (lines 81, 86, 128) and there is no isValidSignature call.
- Ruled out: a closed path: onlyExitLoan() is false and the owner is an account with no code that has sent 491 transactions, so new loans can be opened.
- Ruled out: a rated issue: no gas amount is fixed in the code (OpenZeppelin ECDSA.recover forwards all gas), and no signature is checked again after a party acted on it; the ETH payouts use call with all gas.
- Ruled out: a relayer path: the sender must be the borrower or the lender, so the signer cannot send the call as a non-party relayer.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
