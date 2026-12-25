---
id: usdblending-c001160d-entry-by-own-signature-only
format: 2
title: Borrowers and lenders whose accounts take real code cannot open a loan here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the counterparty sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  name: UsdbLending
  code: verified
  code_url: https://etherscan.io/address/0xc001160d7e90e8534aa6d719d20f0e5425c25b40#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell borrowers and lenders to finish opening loans here before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: create
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLending.sol
  lines:
  - 44
  - 49
  has: function createLoan(LoanPayload memory _payload, bytes memory _sig)
  says: createLoan is external and takes the loan payload and signature
  for:
  - justification
  - what
- id: branch
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLending.sol
  lines:
  - 70
  - 80
  has: recoverSigner(messageHash, _sig) == _payload.lender,
  says: createLoan checks the lender's signature when the borrower sends and the borrower's otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLendingCore.sol
  line: 153
  has: return ecrecover(_message, v, r, s);
  says: recoverSigner calls ecrecover
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: zero
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLendingCore.sol
  lines:
  - 135
  - 137
  has: return (address(0));
  says: recoverSigner returns the zero address for a bad signature length
  for:
  - evidence-3
- id: transfer
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLending.sol
  lines:
  - 118
  - 122
  has: IERC20(_payload.currency).safeTransferFrom(
  says: createLoan pulls the lender's tokens to the borrower
  for:
  - evidence-2
- id: fee
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLending.sol
  lines:
  - 123
  - 129
  has: IERC20(_payload.currency).safeTransferFrom(
  says: createLoan sends the platform fee to the DAO
  for:
  - evidence-2
- id: cancel
  source: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  file: contracts/UsdbLending.sol
  line: 247
  has: function setCancelledSignature(bytes memory _sig) external returns (bool) {
  says: setCancelledSignature only marks a signature cancelled
  for:
  - notes
- id: no-1271
  selector: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: code
  code: '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  is: contract
  bytes: 9086
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc001160d7e90e8534aa6d719d20f0e5425c25b40'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 28 recoveries on this code, the last at block 15,689,092
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c001160d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UsdbLending 0xc001160d: createLoan (UsdbLending.sol 44-154) is external and hashes the payload (54-69);
    when msg.sender == borrower it requires recoverSigner(messageHash, _sig) == lender (70-74), otherwise == borrower
    (75-80). recoverSigner (UsdbLendingCore.sol 130-154) calls ecrecover (153) and returns address(0) for a bad
    signature. Passing transfers the borrower''s NFT to the contract (102-109) and pulls the lender''s tokens to
    the borrower (118-122) and the platform fee to the DAO (123-129). PQ-21 entry-by-own-signature-only, migration
    notice, INFORMATIONAL, liveness: a borrower or lender whose account takes real code cannot open a loan; the
    signer is never the sender and the signer''s account is never called before the check, so the signer cannot
    vouch; unfixed: no-vouch (lead ruling #4197). No ERC-1271 path; contract holds 0 ETH. Refuter r-c001160d agreed;
    draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: createLoan checks the lender's or borrower's ecrecover against the named party, pulls the lender's tokens to the borrower, there is no ERC-1271 path, and 0 ETH is held."
  claims: "e65500813f3fd146ba028af95909be120bb26d125a3df7b62337f4773fd82b96"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the counterparty sends the call and loses the loan when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The counterparty sends the call and loses the loan if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "f9db56456497fd2db4537bc879596bcad90fda8daf0bbe3bf1ea83b21bec3705"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: branch shows the sender is the counterparty and loses the loan when the other's signature fails, so it calls that wallet first: covered"
  claims: "f9db56456497fd2db4537bc879596bcad90fda8daf0bbe3bf1ea83b21bec3705"
related: []
---

## What happens

createLoan opens a loan when ECDSA recovers the lender or the borrower, whichever did not send it. The counterparty sends the call and loses the loan if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [UsdbLending.sol](https://etherscan.io/address/0xc001160d7e90e8534aa6d719d20f0e5425c25b40#code) recovers the lender when the borrower sends createLoan and the borrower otherwise, requiring it to equal the named party; no ERC-1271 path.
- [createLoan](https://etherscan.io/address/0xc001160d7e90e8534aa6d719d20f0e5425c25b40#code) then pulls the lender's tokens to the borrower and the platform fee to the DAO.
- [UsdbLendingCore.sol](https://etherscan.io/address/0xc001160d7e90e8534aa6d719d20f0e5425c25b40#code) recovers with ecrecover and returns the zero address for a bad signature, so a signer with real code fails.

## Reviewer notes

### Mechanism

UsdbLending.sol: createLoan (44-154) is external and nonReentrant. It hashes the payload (54-69), then: if msg.sender == _payload.borrower it requires recoverSigner(messageHash, _sig) == _payload.lender (70-74); otherwise it requires recoverSigner(messageHash, _sig) == _payload.borrower (75-80). recoverSigner (UsdbLendingCore.sol 130-154) splits the 65-byte signature and calls ecrecover (153), returning address(0) for a bad length or v (135-137, 149-151). Neither ERC-1271 selector is in the runtime code, so an empty recovery does not equal the named party and the require reverts. Passing transfers the borrower's NFT to the contract (102-109) and pulls the lender's tokens to the borrower (118-122) and the platform fee to the DAO (123-129). The signer is never the sender: when the borrower sends, the lender signs; otherwise the borrower signs. The counterparty sends the call and loses the loan when the signer's signature fails, so it can call the signer's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 28 recoveries on this code, the last at block 15,689,092.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for borrowers or lenders with real code: the runtime code has neither isValidSignature selector and recoverSigner recovers with ecrecover only.
- Ruled out: a direct call for the loan: createLoan is the only function that opens a loan and it needs the other party's signature (70-80).
- Ruled out: the signer is the caller: the borrower's call needs the lender's signature (70-74) and any other caller's call needs the borrower's (75-80), so the signer is never the sender.
- Ruled out: the signer is called first: createLoan checks the signature before any transfer (102-129) and never calls the signer's account.
- Ruled out: setCancelledSignature replaces the loan: it only marks a signature cancelled (247-250) and opens nothing.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (UsdbLendingCore.sol 153).
- Ruled out: a closed path: the contract is not a proxy and the census records 28 recoveries, the last at block 15,689,092.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
