---
id: liquidiumloancore-ec79b5dc-rotate-signer-before-migrating
format: 2
title: NFT loan contract stops opening loans if its oracle key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account takes real code, and the admin can set a new oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  name: LiquidiumLoanCore
  code: bytecode
  code_url: https://etherscan.io/address/0xec79b5dc18c5b859b785afd0f6914b479b295f9b#code
  proxy_of: '0x3cb36c89294c569fe7af143be00cd6fc3409d267'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9e8e73cf04e5c1552b9ea6698ddab986ace147a4'
value:
  usd: 28
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new oracle key with setOracleSigner before the current oracle key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x3cb36c89294c569fe7af143be00cd6fc3409d267'
  has: 0152606082015282805260015afa156111ae57
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x3cb36c89294c569fe7af143be00cd6fc3409d267'
  has: 5b61568e565b909291926159dd565b
  says: the loan-opening path recovers the valuation signer with the tryRecover routine and reverts on a recover
    error
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x3cb36c89294c569fe7af143be00cd6fc3409d267'
  has: 5f516020615b5a5f395f51905f52546001600160a01b039182169160289190911c16810361136e57
  says: the recovered address is compared with the oracle signer stored in the packed slot, and a mismatch jumps
    to a revert
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x3cb36c89294c569fe7af143be00cd6fc3409d267'
  has: 5b5f516020615a7a5f395f51905f52546001600160a01b031633036114e557
  says: setOracleSigner requires the caller to be the address in the admin slot
  for:
  - action
  - evidence-2
  - justification
- id: setsel
  selector: '0x3cb36c89294c569fe7af143be00cd6fc3409d267'
  fn: setOracleSigner(address)
  says: the implementation exposes setOracleSigner
  for:
  - evidence-2
- id: signer
  call: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  fn: oracleSigner()(address)
  is: '0x79b5b63a313f6a6c8d83ae979f46d3422d4019a1'
  says: the stored oracle key at the block
  for:
  - action
- id: signercode
  code: '0x79b5b63a313f6a6c8d83ae979f46d3422d4019a1'
  is: empty
  says: the oracle key's account has no code at the block, so it signs today
  for:
  - justification
- id: admin
  call: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  fn: admin()(address)
  is: '0x9e8e73cf04e5c1552b9ea6698ddab986ace147a4'
  says: the admin who can call setOracleSigner
  for:
  - action
  - evidence-2
  - justification
- id: adminslot
  storage: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  slot: '0x7d284816da49ac77730c3f6ae6e051f6b2b6190801af93c248f2b0952aa84f0e'
  is: '0x0000000000000000000000009e8e73cf04e5c1552b9ea6698ddab986ace147a4'
  says: the slot setOracleSigner checks holds the admin Safe
  for:
  - notes
- id: safe
  call: '0x9e8e73cf04e5c1552b9ea6698ddab986ace147a4'
  fn: getThreshold()(uint256)
  is: 4
  says: the admin is a Safe that needs 4 owner signatures
  for:
  - evidence-2
- id: paused
  call: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  fn: originationPaused()(bool)
  is: false
  says: opening loans is not paused at the block
  for:
  - what
- id: loans
  call: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  fn: lastLoanId()(uint256)
  is: 4
  says: four loans have been opened
  for:
  - what
- id: domain
  call: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - LiquidiumLoanCore
  - '1'
  - 1
  - '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain names it LiquidiumLoanCore
  for:
  - name
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  is: 15604306849315068
  says: the contract holds 0.0156 WETH
  for:
  - whose
- id: fees
  call: '0xec79b5dc18c5b859b785afd0f6914b479b295f9b'
  fn: protocolFees(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 15604306849315068
  says: all of that WETH is recorded as protocol fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ec79b5dc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidiumLoanCore proxy (unverified implementation 0x3cb36c89): opening a loan recovers the oracle
    signature with ECDSA only and compares it with the stored oracle key; the admin, a 4-of-6 Safe 1.4.1, can replace
    it with setOracleSigner. LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode). The lender offer
    check tries ERC-1271 for signers with code, so it is not part of the card. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: loan opening recovers the oracle signer and compares with the stored key (ecrec, recover, compare); the admin Safe can replace it (setter, admin, safe)"
  claims: "4847ada27a855cb68776649507cbd3cbc07985f727b8094d3b8f5d5997d3ba21"
related: []
---

## What happens

This NFT loan contract opens a loan only with a valuation signed by its stored oracle key, recovered with ECDSA. Origination is not paused and four loans exist. If the oracle key's account takes real code, new loans stop; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x3cb36c89294c569fe7af143be00cd6fc3409d267#code) recovers the valuation signer and reverts unless it equals the stored oracle key.
- Only the [admin](https://etherscan.io/address/0x9e8e73cf04e5c1552b9ea6698ddab986ace147a4), a 4-of-6 Safe, can replace the oracle key with setOracleSigner.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an OpenZeppelin ERC1967Proxy. In the loan-opening function (selector 0xcadcc916), after expiry and nonce checks, the code hashes the valuation (EIP-712, domain LiquidiumLoanCore), calls an ECDSA tryRecover routine (offset 0x568e; ecrecover precompile at 0x594a with all remaining gas), reverts on a recover error, then loads the namespaced slot 0x7d28...4f00, takes the address stored at bit 40 (the oracle signer, 0x79b5b63a, an account with no code and nonce 0) and reverts with error 0xbdbf4fb8 unless it equals the recovered address (offsets 0xb3f-0xb75). setOracleSigner (0x28bff9db) requires the caller to be the address in slot 0x7d28...4f0e, which admin() returns, and rejects the zero address, then writes the new key into the same packed slot. The admin is a Safe 1.4.1 with 4 of 6 owners.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the oracle key: the valuation check calls tryRecover directly and compares the result with the stored key (offsets 0xb3f-0xb75); the ERC-1271 call (selector 0x1626ba7e built at 0x554f) sits only in a separate signature routine (0x550e) used once, at 0x40b1, for the loan offer's own signer.
- Ruled out: the offer signer is not this card's issue: routine 0x550e tries ECDSA first, then, if that fails and the signer has code (EXTCODESIZE at 0x5534), asks ERC-1271, so an offer signer whose account takes real code can still sign through ERC-1271. It is not a stock OpenZeppelin 5.1+ SignatureChecker (which branches on code first); the library and version cannot be named from unverified bytecode.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (0x5940-0x5952), so nothing breaks with nobody migrating.
- Ruled out: a direct path to open a loan without the oracle's valuation (PQ-19 step 3): no other function in the selector list takes loan terms; onERC721Received only accepts tokens during the contract's own transfers. This rests on the bytecode, not verified source.
- Ruled out: the path being closed: originationPaused() is false at the block and lastLoanId() is 4; the setter is callable by a live 4-of-6 Safe.
- Ruled out: NFT collateral as value held here: the MAYC token 12886 of loan 2 is owned by another address at the block, so the card does not claim collateral is held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
