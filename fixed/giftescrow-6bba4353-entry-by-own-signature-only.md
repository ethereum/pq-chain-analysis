---
id: giftescrow-6bba4353-entry-by-own-signature-only
format: 2
title: Gifters whose accounts take real code can no longer give through GiftEscrow
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the receiver loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  name: GiftEscrow
  code: verified
  code_url: https://etherscan.io/address/0x6bba43535667607e06b8b99ad54b6610a76f8f53#code
  copies: 1
  upgradeable: 'no'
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
- id: accept
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  lines:
  - 50
  - 61
  has: _validateGift(gift, giftSignature, permit);
  says: acceptGift validates the gift signature before it moves any money
  for:
  - action
  - evidence-1
  - what
- id: sender
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  line: 68
  has: if (msg.sender != gift.receiver) revert UnauthorizedReceiver();
  says: the receiver named in the gift is the only account that can send the call
  for:
  - action
  - evidence-2
  - what
  - justification

- id: token-gate
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  line: 74
  has: if (!allowedGiftTokens[gift.giftToken]) revert InvalidGiftToken();
  says: a gift needs an allowed gift token
  for:
  - evidence-3
- id: compare
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  lines:
  - 88
  - 89
  has: if (signer != gift.gifter) revert InvalidGiftSignature();
  says: the address recovered from the gift signature must be the gifter; there is no other way to approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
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
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  line: 109
  has: permitTransferFrom(permit, transferDetails, gift.gifter, permitSignature);
  says: the USDC comes from the gifter's own wallet, and only after the signature check
  for:
  - justification
  - what
  - whose
- id: payout
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  line: 180
  has: IERC20(giftToken).safeTransfer(msg.sender, giftTokenAmount);
  says: the bought gift token goes to the receiver, who is the sender
  for:
  - what
  - justification

- id: sell
  source: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
  file: src/GiftEscrow.sol
  lines:
  - 191
  - 210
  has: 'recipient: msg.sender,'
  says: sellGift, the other user function, sells the caller's own tokens for the caller
  for:
  - what
- id: xaut-open
  call: '0x6bba43535667607e06b8b99ad54b6610a76f8f53'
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
  args: []
  is: Tether Gold
  says: the allowed token is Tether Gold
  for:
  - evidence-3
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6bba4353, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GiftEscrow: only the receiver sends acceptGift, which recovers the gifter''s signature and pulls
    the gift from the gifter''s own wallet. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21
    interim). The path is live: an allowed gift token and no pause. Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. GiftEscrow: only the receiver sends acceptGift, which recovers the gifter's signature and pulls the gift from the gifter's own wallet. PQ-21 INFORMATIO"
  claims: "edeae501393ed290afaa45576ccca78923c6c69f16f8c8cbe08358bc1090dccf"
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
  claims: "34b413c8c5f4d3b15ef29388e9186939ddd781fa7981e09571b8234207faaa5f"

related: []
---

## What happens

GiftEscrow buys a token for a receiver with USDC from a gifter who signed the gift. The receiver sends the call and loses the gift if the gifter's signature fails, so it can call the gifter's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [acceptGift](https://etherscan.io/address/0x6bba43535667607e06b8b99ad54b6610a76f8f53#code) refuses a gift unless the signature recovers to the gifter it names.
- [The same check](https://etherscan.io/address/0x6bba43535667607e06b8b99ad54b6610a76f8f53#code) refuses any sender other than the receiver named in the gift.
- [Gifts are open](https://etherscan.io/address/0x6bba43535667607e06b8b99ad54b6610a76f8f53#readContract): the contract accepts Tether Gold as a gift token.

## Reviewer notes

### Mechanism

acceptGift (GiftEscrow.sol, lines 50-61) calls _validateGift (63-96), which requires msg.sender == gift.receiver, an unused gift id, an unexpired gift and an allowed gift token. It then recovers the EIP-712 GiftAuthorization with OpenZeppelin ECDSA and requires the result to equal gift.gifter (88-89). An empty recovery reverts in the library. Only then does _executeGiftTransfer pull the gifter's USDC through Permit2 (109), swap it and pay the receiver. The gifter loses the ability to give once its account has real code. The receiver sends the call and loses by it (the gift fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The signed path is live at the block: Tether Gold is an allowed gift token and the code has no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the gift signature: line 88 calls ECDSA recover alone, with no branch on the gifter's code. The second signature, the Permit2 one, is checked by Permit2 and not by this contract; it does not replace the first.
- Ruled out: A direct path: the contract's own external functions are addGiftToken, removeGiftToken, acceptGift and sellGift. sellGift swaps the caller's own tokens to USDC for the caller and gives nothing to anyone else. A gifter can still send tokens to someone outside this contract.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: A signature relied on earlier and checked later (a rated issue): the receiver gives nothing in return in this contract, and nothing is locked here for the gift. The USDC stays in the gifter's wallet until the call that checks the signature.
- Ruled out: A path closed for good: allowedGiftTokens is true for Tether Gold at the block. It is false for the 13 other tokens read (WETH, WBTC, USDT, USDC, PAXG, LINK, PEPE, SHIB, UNI, wstETH, stETH, cbBTC, DAI). The full list, and who holds ADMIN_ROLE, are only in event logs and the card does not rely on them.
- Ruled out: Funds locked here: acceptGift pays the bought tokens and the remaining USDC to the receiver in the same call. ETH and the balances of those 14 tokens are zero at the block; other tokens were not read, so the card does not say that the contract holds nothing.
- Ruled out: Fixed gas on the recovery: the library uses Solidity's ecrecover, which forwards the remaining gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
