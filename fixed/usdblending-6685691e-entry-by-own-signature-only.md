---
id: usdblending-6685691e-entry-by-own-signature-only
format: 2
title: NFT loan offers signed by accounts with real code can no longer be taken
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the sender loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  name: UsdbLending
  code: verified
  code_url: https://etherscan.io/address/0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f#code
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
- id: branch
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  lines:
  - 47
  - 51
  has: if (msg.sender == _payload.borrower) {
  says: 'who can send: the borrower on the lender''s signature, or another account on the borrower''s; the signer
    is not the sender'
  for:
  - action
  - evidence-1
  - what
  - justification

- id: lender-sig
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  line: 48
  has: require(recoverSigner(messageHash, _sig) == _payload.lender, "INVALID_SIGNATURE");
  says: when the borrower sends, the recovered address must be the lender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: borrower-sig
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  line: 50
  has: require(recoverSigner(messageHash, _sig) == _payload.borrower, "INVALID_SIGNATURE");
  says: when another account sends, the recovered address must be the borrower
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLendingCore.sol
  line: 139
  has: return ecrecover(_message, v, r, s);
  says: recoverSigner returns what the ecrecover builtin returns
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  line: 39
  has: require(!onlyExitLoan, "ONLY_EXIT_LOAN");
  says: createLoan refuses new loans while onlyExitLoan is true
  for:
  - evidence-2
  - what
- id: flag
  storage: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  slot: 8
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: onlyExitLoan (lowest byte of slot 8) is true at the block
  for:
  - evidence-2
  - what
- id: closed
  call: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  fn: createLoan((address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint8),bytes)(uint256)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000001'
    - 0
    - 1
    - 99999999999
    - 1
    - 1
    - 0
  - 0x
  reverts_with: ONLY_EXIT_LOAN
  says: createLoan reverts with ONLY_EXIT_LOAN at the block
  for:
  - action
  - evidence-2
  - what
- id: setter
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  lines:
  - 157
  - 159
  has: function setOnlyExitLoan(bool _value) external onlyOwner {
  says: the owner can turn new loans off and on
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  fn: owner()(address)
  args: []
  is: '0x3381e86306145b062ced14790b01ac5384d23d82'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: empty
  says: the owner has no code
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x3381e86306145b062ced14790b01ac5384d23d82'
  is: 491
  says: the owner has sent 491 transactions
  for:
  - evidence-2
  - what
- id: repay
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  lines:
  - 104
  - 117
  has: require(loan.borrower == msg.sender, "WRONG_MSG_SENDER");
  says: the borrower repays by a direct call, with no signature
  for:
  - justification
- id: liquidate
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  lines:
  - 137
  - 144
  has: transferNFT(address(this), loan.lender,
  says: after the term a direct call, with no signature, sends the NFT to the lender
  for:
  - justification
- id: pull-nft
  source: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  file: contracts/UsdbLending.sol
  lines:
  - 69
  - 70
  has: transferNFT(_payload.borrower, address(this),
  says: the borrower's NFT is what the contract holds in escrow
  for:
  - whose
- id: loan0
  call: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  fn: loans(uint256)(address,address,address,address,uint8,uint256,uint256,uint256,uint256,uint256,uint8)
  args:
  - 0
  is:
  - '0x5ab9fe90698ff9c90fb86112c64c4f9c041ab935'
  - '0xdfdf66c07d2b72b5c1a7997ffeafa15ca0f6d9ed'
  - '0x0fe2454716e3356b752af87ee064d1e1a5ca6a81'
  - '0x02b5453d92b730f29a86a0d5ef6e930c4cf8860b'
  - 0
  - 6
  - 1659543247
  - 1662135247
  - '5000000000000000000'
  - '5102726696258719086'
  - 0
  says: loan 0 is still marked CREATED, with NFT 6 as collateral and a term that ended in September 2022
  for:
  - whose
- id: escrow
  call: '0x5ab9fe90698ff9c90fb86112c64c4f9c041ab935'
  fn: ownerOf(uint256)(address)
  args:
  - 6
  is: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  says: this contract holds the NFT of loan 0
  for:
  - whose
- id: count
  call: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  fn: id()(uint256)
  args: []
  is: 25
  says: 25 loans were opened here
  for:
  - notes
- id: no-1271
  bytecode: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code that has not vouched, and still recovers
    an EIP-7702 delegation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: usdb
  call: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  fn: availableCurrencies(address)(bool)
  args:
  - '0x02b5453d92b730f29a86a0d5ef6e930c4cf8860b'
  is: true
  says: USDB is an enabled loan currency at the block
  for:
  - notes
- id: weth
  call: '0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f'
  fn: availableCurrencies(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is an enabled loan currency at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6685691e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UsdbLending: createLoan recovers the signature of the party that does not send it. PQ-21 INFORMATIONAL,
    liveness, unfixed no-vouch (lead''s 2026-12-21 interim). Dormant: new loans are switched off and the live owner
    can switch them on. Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. UsdbLending: createLoan recovers the signature of the party that does not send it. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead's 2026-12-21 i"
  claims: "4eef65bdc0f26739a9bd8de0cba7f1b7832f5e3f2295e3c7101deb0b5e09405e"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the sender sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the sender loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "3189607f2c653b5c436bf18447faccb7ca7cbe22c7416554009e23c5cb067a5c"

related: []
---

## What happens

This contract opens an NFT loan on one party's ECDSA signature: the lender's if the borrower sends, else the borrower's. The party that sends loses the loan if the signature fails, so it can call the signer's wallet first. New loans are switched off; the owner can reopen them.

## Evidence

- [createLoan](https://etherscan.io/address/0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f#code) checks the lender's signature when the borrower sends, and the borrower's when another account sends.
- [New loans](https://etherscan.io/address/0x6685691e0370d9b6fc70421d7a64071ed1e2fb2f#readContract) revert with ONLY_EXIT_LOAN; the owner, a live account, can lift this with setOnlyExitLoan.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) refuses signers with real code; an EIP-7702 delegation keeps working.

## Reviewer notes

### Mechanism

createLoan (UsdbLending.sol, lines 35-98) requires onlyExitLoan to be false (39), an unused signature (40) and an unexpired payload (41). It hashes the payload (42-46). When the borrower sends, the recovered address must be the lender (47-48); otherwise it must be the borrower (49-50). recoverSigner (UsdbLendingCore.sol, 120-140) calls the ecrecover builtin. The currency must be enabled (52): USDB and WETH, among others, are at the block. The loan is then stored and the NFT taken into escrow (55-70). At the block onlyExitLoan (slot 8, lowest byte) is true, so createLoan reverts with ONLY_EXIT_LOAN: the signed path is dormant. setOnlyExitLoan (157-159) is owner-only, and the owner is an account without code that has sent 491 transactions, so the path can reopen. id() is 25: loans were opened here. Loan 0 is still marked CREATED and its NFT (CryptoFrogs 6) is held here. Its term ended in September 2022, so repayLoan refuses it (109) and liquidateLoan, which reads no signature and no caller, sends the NFT to the lender (137-144). The borrower or other sender sends the call and loses by it (the loan does not open); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: a direct call that opens a loan without a signature: createLoan is the one function that stores a loan, and both of its branches require a recovered address (47-51). A signer that moves to real code can still be the sender on the other party's signature; it can no longer make the offer itself.
- Ruled out: an exit that needs a signature: repayLoan and liquidateLoan (104-153) read none.
- Ruled out: a path closed for good: the owner's setOnlyExitLoan reopens it; currencies have an owner setter too (UsdbLendingCore.sol, 82-94).
- Ruled out: a signature checked again later: it is checked in the call that opens the loan.
- Ruled out: a fixed gas amount: recoverSigner uses the ecrecover builtin, which forwards the gas left.
- Ruled out: another address of the same code: the dossier lists no copies; the UsdbLending at 0x3b566779ad1d85928dd8af235bde0c00049cfb9a has a card of its own.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
