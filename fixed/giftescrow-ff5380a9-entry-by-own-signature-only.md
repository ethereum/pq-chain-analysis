---
id: giftescrow-ff5380a9-entry-by-own-signature-only
format: 2
title: Gifters whose accounts take real code can no longer give through this escrow
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the receiver loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xff5380a9158095f7ab95e7ab73e6c051f885e614'
  name: GiftEscrow
  code: verified
  code_url: https://etherscan.io/address/0x87289e36eb3cd32cc434f5619a626afd22bc475d#code
  proxy_of: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x75316eff79f79dca492009d92d4437625cb4c86a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Ask gifters to have pending gifts accepted before their account takes real code, and to give from another
  account after.
evidence_level: source
checks:
- id: impl
  storage: '0xff5380a9158095f7ab95e7ab73e6c051f885e614'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  says: the address runs the GiftEscrow code at this implementation
  for:
  - evidence-1
  - evidence-2
- id: accept
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  lines:
  - 57
  - 68
  has: _validateGift(gift, giftSignature, usdcAuth);
  says: acceptGift validates the gift signature before it moves any money
  for:
  - action
  - evidence-1
  - what
- id: sender
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  line: 75
  has: if (msg.sender != gift.receiver) revert UnauthorizedReceiver();
  says: the receiver named in the gift is the only account that can send the call
  for:
  - action
  - evidence-2
  - what
  - justification

- id: token-gate
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  line: 81
  has: if (!allowedGiftTokens[gift.giftToken]) revert InvalidGiftToken();
  says: a gift needs an allowed gift token
  for:
  - evidence-3
- id: compare
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  lines:
  - 95
  - 96
  has: if (signer != gift.gifter) revert InvalidGiftSignature();
  says: the address recovered from the gift signature must be the gifter; there is no other way to approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 193
  has: if (signer == address(0)) {
  says: the library calls ecrecover and treats an empty answer as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  lines:
  - 113
  - 121
  has: IUSDC(USDC).receiveWithAuthorization(
  says: the USDC comes from the gifter's own wallet, and only after the signature check
  for:
  - justification
  - what
  - whose
- id: payout
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  line: 192
  has: IERC20(giftToken).safeTransfer(msg.sender, giftTokenAmount);
  says: the bought gift token goes to the receiver, who is the sender
  for:
  - what
  - whose
  - justification

- id: sell
  source: '0x87289e36eb3cd32cc434f5619a626afd22bc475d'
  file: src/GiftEscrow.sol
  lines:
  - 203
  - 222
  has: 'recipient: msg.sender,'
  says: sellGift, the other user function, sells the caller's own tokens for the caller
  for:
  - what
- id: xaut-open
  call: '0xff5380a9158095f7ab95e7ab73e6c051f885e614'
  fn: allowedGiftTokens(address)(bool)
  args:
  - '0x68749665ff8d2d112fa859aa293f07a622782f38'
  is: true
  says: Tether Gold is an allowed gift token at the block
  for:
  - evidence-3
- id: xaut-name
  call: '0x68749665ff8d2d112fa859aa293f07a622782f38'
  fn: name()(string)
  is: Tether Gold
  says: the allowed token is Tether Gold
  for:
  - evidence-3
- id: used
  tx: '0xfb0bfcebfa4fbf24edaeed4e169717d5e46ed6ad40ede45c257d39b8db94f4db'
  to: '0xff5380a9158095f7ab95e7ab73e6c051f885e614'
  ok: true
  says: a receiver accepted a gift through this address in December 2025
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ff5380a9, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: GiftEscrow: only the receiver sends acceptGift, which recovers the gifter''s signature. PQ-21
    INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim), as on its sibling giftescrow-6bba4353.
    The path is live: an allowed gift token and no pause. Refuter agreed.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: GiftEscrow: only the receiver sends acceptGift, which recovers the gifter's signature. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead's 20"
  claims: "f3e6e49b0cd70d14fa7018f34e3f69da501ae998e956c4fad77d6d2c61dc57a0"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the receiver sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the receiver loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "5505277183530329f5b7b74f4b2fff7bfcb084a59492a876fc9ab7ca885a7b86"

related: []
---

## What happens

GiftEscrow buys a token for a receiver with USDC from a gifter who signed the gift. The receiver sends the call and loses the gift if the gifter's signature fails, so it can call the gifter's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [acceptGift](https://etherscan.io/address/0xff5380a9158095f7ab95e7ab73e6c051f885e614#code) refuses a gift unless the signature recovers to the gifter it names.
- [The same check](https://etherscan.io/address/0xff5380a9158095f7ab95e7ab73e6c051f885e614#code) refuses any sender other than the receiver named in the gift.
- [A gift](https://etherscan.io/tx/0xfb0bfcebfa4fbf24edaeed4e169717d5e46ed6ad40ede45c257d39b8db94f4db) went through in December 2025, and Tether Gold is still an accepted gift token.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin transparent proxy; the code it runs is GiftEscrow. acceptGift (lines 57-68) calls _validateGift (70-103), which requires msg.sender == gift.receiver (75), an unused gift id, an unexpired gift and an allowed gift token. It recovers the EIP-712 GiftAuthorization with OpenZeppelin ECDSA and requires the result to equal gift.gifter (95-96); an empty recovery reverts in the library. Then _executeGiftTransfer pulls the gifter's USDC with receiveWithAuthorization (113-121), swaps it and pays the receiver. The gifter loses the ability to give once its account has real code. The receiver sends the call and loses by it (the gift fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The receiver loses the gift if the check fails. The signed path is live: Tether Gold is allowed and the code has no pause. The proxy's admin is a ProxyAdmin whose owner is an account without code, so an upgrade could add an ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the gift signature: line 95 calls ECDSA recover alone, with no branch on the gifter's code. The second signature is checked by USDC itself and does not replace the first.
- Ruled out: A direct path: the contract's own external functions are initialize, addGiftToken, removeGiftToken, acceptGift and sellGift. sellGift sells the caller's own tokens for the caller. A gifter can still send tokens to someone outside this contract.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: A signature relied on earlier and checked later: the receiver gives nothing in return, and the USDC stays in the gifter's wallet until the call that checks the signature.
- Ruled out: A path closed for good: allowedGiftTokens is true for Tether Gold at the block.
- Ruled out: Fixed gas on the recovery: the library uses Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: Not read: balances of unpriced tokens sent here; the card claims nothing about them.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
