---
id: liqdlending-d77b1231-entry-by-own-signature-only
format: 2
title: Liqd loan offers signed by accounts with real code can no longer be taken
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the borrower or lender loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  name: LiqdLending
  code: verified
  code_url: https://etherscan.io/address/0xd77b1231dc5a7eb8bc8232439caf0789d364299b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users, before reopening new loans, that an account with real code can still take offers but can no
  longer sign them.
evidence_level: source
checks:
- id: sender
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  lines:
  - 73
  - 85
  has: revert("INVALID_SENDER");
  says: only the payload's borrower or lender can send createLoan, and the signature checked is always the other
    party's
  for:
  - action
  - evidence-1
  - what
  - justification

- id: lender-sig
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  line: 75
  has: recoverSigner(messageHash, _sig) == _payload.lender
  says: when the borrower sends, the recovered address must be the lender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: borrower-sig
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  line: 80
  has: recoverSigner(messageHash, _sig) == _payload.borrower
  says: when the lender sends, the recovered address must be the borrower
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LendingCore.sol
  line: 162
  has: return ecrecover(_message, v, r, s);
  says: the signature is checked by ecrecover alone, with no ERC-1271 path
  for:
  - evidence-1
  - what
- id: gate
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  line: 51
  has: require(!onlyExitLoan, "ONLY_EXIT_LOAN");
  says: createLoan reverts while onlyExitLoan is set
  for:
  - evidence-2
  - what
- id: onlyexit
  call: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  fn: onlyExitLoan()(bool)
  is: true
  says: new loans are switched off at the block
  for:
  - evidence-2
  - what
- id: setter
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  lines:
  - 252
  - 254
  has: onlyExitLoan = _value;
  says: the owner can switch new loans back on with setOnlyExitLoan
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  fn: owner()(address)
  is: '0x3381e86306145b062ced14790b01ac5384d23d82'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x3381e86306145b062ced14790b01ac5384d23d82'
  min: 491
  says: the owner has sent transactions, so it is presumed live
  for:
  - what
- id: repay
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  line: 175
  has: require(loan.borrower == msg.sender, "WRONG_MSG_SENDER");
  says: repayLoan is a direct call by the borrower, with no signature
  for:
  - justification
- id: liquidate
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  line: 226
  has: function liquidateLoan(uint256 _loanId) external nonReentrant {
  says: liquidateLoan takes no signature
  for:
  - justification
- id: nft-in
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  lines:
  - 111
  - 113
  has: _payload.borrower,
  says: the borrower's NFT moves into the contract as collateral
  for:
  - whose
- id: funds-move
  source: '0xd77b1231dc5a7eb8bc8232439caf0789d364299b'
  file: contracts/LiqdLending.sol
  lines:
  - 124
  - 128
  has: _payload.lender,
  says: the lender's tokens go to the borrower
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d77b1231, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LiqdLending: createLoan checks the other party''s loan-offer signature with ecrecover only (no ERC-1271),
    and only the borrower or lender who did not sign sends it (lines 73-85, INVALID_SENDER for anyone else); new
    loans are off at the block (onlyExitLoan) but the live owner (no code, 491 transactions) can switch them on;
    0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00
    UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the
    owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. LiqdLending: createLoan checks the other party's loan-offer signature with ecrecover only (no ERC-1271), and only the borrower or lender who did not sign sends it (lines 73-85, INVALID_SENDER for anyone else); new loans are off at the block (onlyExitLoan) but the live owner (no code, 491 transactions) can switch them on; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "4eef6306513eae57dbb08efd2fecc145fe2ebd9d22afaea884208f3a93a89d32"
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
  claims: "2eeb1a28c932c443f24f73045d0a813b2644b69341453db88f48894a83fa5ad5"

related: []
---

## What happens

Liqd's lending contract opens a loan only when the borrower or lender sends it with the other's ECDSA signature. The party that sends loses the loan if the signature fails, so it can call the signer's wallet first. New loans are off now; the owner can reopen them.

## Evidence

- [createLoan](https://etherscan.io/address/0xd77b1231dc5a7eb8bc8232439caf0789d364299b#code) takes the borrower or lender as sender and recovers the other's signature with ecrecover; no ERC-1271 path.
- [onlyExitLoan](https://etherscan.io/address/0xd77b1231dc5a7eb8bc8232439caf0789d364299b#readContract) is true, so createLoan reverts; the owner, an account without code, can clear it with setOnlyExitLoan.

## Reviewer notes

### Mechanism

createLoan (LiqdLending.sol, lines 45-163) first requires onlyExitLoan to be false (line 51), then hashes the payload with the personal-sign prefix. If msg.sender is the payload's borrower, the recovered address must equal the lender (line 75); if msg.sender is the lender, it must equal the borrower (line 80); any other sender reverts INVALID_SENDER (line 84). recoverSigner (LendingCore.sol, lines 139-163) calls ecrecover and nothing else: no ERC-1271 and no code-size branch. On success the borrower's NFT moves into the contract and the lender's tokens or ETH go to the borrower. The borrower or lender sends the call and loses by it (the loan fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. An account with real code can still open a loan as the sender against an offer the other party signed. repayLoan and liquidateLoan take no signature. setOnlyExitLoan (line 252) is owner-only; the owner is an account without code that has sent 491 transactions; id() is 22 loans made.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: recoverSigner has none (LendingCore.sol lines 139-163).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a path closed for good: onlyExitLoan is true at the block, but the owner is an account without code and with a non-zero nonce, and setOnlyExitLoan can clear it.
- Ruled out: a rechecked signature (another party relying on a held signature): the signature is checked in the same call that opens the loan; the signer can cancel it with setCancelledSignature before use.
- Ruled out: a direct path: an account with real code can still be the sender and take an offer the other party signed, but it cannot place a signed offer itself.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
