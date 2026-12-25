---
id: usdblending-3b566779-entry-by-own-signature-only
format: 2
title: Loans stall when the signing party's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the counterparty sends and loses the loan, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  name: UsdbLending
  code: verified
  code_url: https://etherscan.io/address/0x3b566779ad1d85928dd8af235bde0c00049cfb9a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3381e86306145b062ced14790b01ac5384d23d82'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to finish pending loans before moving accounts to code, or accept ERC-1271 signatures in createLoan.
evidence_level: source
checks:
- id: loan-sig
  source: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  file: contracts/UsdbLending.sol
  line: 71
  has: if (msg.sender == _payload.borrower) {
  says: createLoan picks the lender signature when the borrower sends
  for:
  - action
  - evidence-1
  - justification
  - what
- id: loan-lender
  source: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  file: contracts/UsdbLending.sol
  line: 73
  has: recoverSigner(messageHash, _sig) == _payload.lender,
  says: the borrower-sent branch requires the recovered signer to equal the lender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: loan-borrower
  source: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  file: contracts/UsdbLending.sol
  line: 78
  has: recoverSigner(messageHash, _sig) == _payload.borrower,
  says: the other branch requires the recovered signer to equal the borrower
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  file: contracts/UsdbLendingCore.sol
  line: 153
  has: return ecrecover(_message, v, r, s);
  says: recoverSigner calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: only-exit
  call: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  fn: onlyExitLoan()(bool)
  args: []
  is: true
  says: onlyExitLoan is true at the block, so createLoan reverts ONLY_EXIT_LOAN
  for:
  - evidence-2
  - what
- id: exit-src
  source: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  file: contracts/UsdbLending.sol
  line: 51
  has: require(!onlyExitLoan, "ONLY_EXIT_LOAN");
  says: createLoan reverts while onlyExitLoan is true
  for:
  - evidence-2
  - what
- id: setter
  source: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  file: contracts/UsdbLending.sol
  line: 242
  has: function setOnlyExitLoan(bool _value) external onlyOwner {
  says: setOnlyExitLoan is owner-only and can reopen createLoan
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  fn: owner()(address)
  args: []
  is: '0x3381e86306145b062ced14790b01ac5384d23d82'
  says: owner() returns 0x3381e86306145b062ced14790b01ac5384d23d82 at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: 491
  says: the owner account has sent 491 transactions
  for:
  - evidence-2
  - what
- id: create-reverts
  call: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  fn: createLoan((address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint8),bytes)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: ONLY_EXIT_LOAN
  says: createLoan with empty arguments reverts ONLY_EXIT_LOAN at the block
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3b566779ad1d85928dd8af235bde0c00049cfb9a'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3b566779, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed no-vouch, with the reader''s correction. createLoan
    (UsdbLending.sol 51) reverts ONLY_EXIT_LOAN because onlyExitLoan() is true at the block; setOnlyExitLoan (242)
    is owner-only and the owner 0x3381e863 is a live EOA (nonce 491), so the path is dormant, not closed. When open,
    createLoan requires the recovered signer to be the lender when the borrower sends and the borrower otherwise
    (71-81; recoverSigner ecrecover at UsdbLendingCore.sol 153); the signer is never the sender, so a signer with
    real code cannot vouch. No ERC-1271 selector. Author and refuter agree; no reader correction besides the flag.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "78f707f1b98c964510ac76c05bcd21e425b97bce5df32d3a3a52389b5ee58dcd"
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
  claims: "82edaea82fb4306428136f7c2e85f67ec108c8a84e53d703821830789f84c40a"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: loan-sig and loan-lender show the sender is the counterparty and loses the loan when the other's signature fails: covered"
  claims: "82edaea82fb4306428136f7c2e85f67ec108c8a84e53d703821830789f84c40a"
related: []
---

## What happens

createLoan recovers the lender or the borrower, whichever did not send it. New loans are off at the block; the owner can reopen them. The counterparty sends the call and loses the loan if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [createLoan](https://etherscan.io/address/0x3b566779ad1d85928dd8af235bde0c00049cfb9a#code) compares the recovered signer with the lender when the borrower sends and with the borrower otherwise.
- [onlyExitLoan](https://etherscan.io/address/0x3b566779ad1d85928dd8af235bde0c00049cfb9a#code) is true at the block; setOnlyExitLoan is owner-only and the owner is a live account.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

createLoan (UsdbLending.sol 45-156) first requires !onlyExitLoan (51); onlyExitLoan() returns true at the block, so a call with empty arguments reverts ONLY_EXIT_LOAN. setOnlyExitLoan(bool) is onlyOwner (242-244); owner() is 0x3381e86306145b062ced14790b01ac5384d23d82, an EOA with nonce 491, so the owner can reopen the path. The function hashes the payload (55-67), prefixes it (68-70), then if msg.sender == borrower requires recoverSigner == lender (71-75), else requires recoverSigner == borrower (76-81). recoverSigner (UsdbLendingCore.sol 130-154) splits the 65-byte signature and calls ecrecover at 153 with all gas. The signer is always the non-sender. Neither ERC-1271 selector is in the runtime code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the require reverts INVALID_SIGNATURE once the owner reopens the path; no funds move before the check (NFT transfer at 107, lender transfer at 120). The counterparty sends the call and loses the loan when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: A direct path: no function creates a loan without the signature; repay and liquidate are different paths.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that opens the loan.
- Ruled out: Unused implementation: verified source at the address in use, not a proxy.
- Ruled out: Fixed gas (PQ-14): ecrecover is the builtin, forwarding all gas.
- Ruled out: Closed path: onlyExitLoan is true at the block, but setOnlyExitLoan is owner-only and the owner is a live EOA (nonce 491), so the path can reopen.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
