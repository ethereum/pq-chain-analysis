---
id: payments-00c8162c-fixed-signer
format: 2
title: Temporal upload payments stop if the fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the fixed signer takes real code; then payments revert and no function can replace that
  key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00c8162c86a977edc10c641636bdff1c59327983'
  name: Payments
  project: rtrade-technologies
  code: verified
  code_url: https://etherscan.io/address/0x00c8162c86a977edc10c641636bdff1c59327983#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa80cd01dd37c29116549aa879c44c824b703828a'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a payment contract whose signer can be replaced before moving this signer's account to real code.
evidence_level: source
checks:
- id: team
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  line: 62
  has: RTrade Technologies Ltd
  says: the source names RTrade Technologies Ltd as the author
  for:
  - project
- id: purpose
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  line: 111
  has: Used to submit a payment for TEMPORAL uploads
  says: makePayment is for paying for Temporal uploads
  for:
  - what
- id: signer-const
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  line: 72
  has: address constant private SIGNER = 0xa80cD01dD37c29116549AA879c44C824b703828A;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: payer-sends
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  line: 245
  has: abi.encodePacked(msg.sender, _paymentNumber, _paymentMethod, _chargeAmountInWei)
  says: the signed hash names the caller, so the payer itself sends the call
  for:
  - what
- id: compare
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  lines:
  - 146
  - 148
  has: require(signer == SIGNER, "recovered signer does not match");
  says: makePayment recovers the signature and reverts unless it gives the constant signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay-eth
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  lines:
  - 158
  - 163
  has: HOTWALLET.transfer(msg.value);
  says: an ETH payment goes from the caller to the operator's hot wallet
  for:
  - what
  - whose
- id: pay-rtc
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  line: 165
  has: RTI.transferFrom(msg.sender, HOTWALLET, _chargeAmountInWei)
  says: an RTC payment is pulled from the caller to the operator's hot wallet
  for:
  - what
  - whose
- id: functions-pay
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  lines:
  - 107
  - 167
  has: payments[msg.sender][_paymentNumber] = ps;
  says: the constructor sets only the admin, and makePayment writes only payment records
  for:
  - justification
  - what
- id: functions-admin
  source: '0x00c8162c86a977edc10c641636bdff1c59327983'
  file: Payments.sol
  lines:
  - 168
  - 261
  has: function goodNightSweetPrince() public onlyAdmin returns (bool) {
  says: the rest of the contract is view and pure helpers and the admin's selfdestruct; none replaces the signer
  for:
  - justification
  - what
- id: signer-live
  code: '0xa80cd01dd37c29116549aa879c44c824b703828a'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - justification
  - what
- id: signer-is-admin
  call: '0x00c8162c86a977edc10c641636bdff1c59327983'
  fn: admin()(address)
  is: '0xa80cd01dd37c29116549aa879c44c824b703828a'
  says: the contract's admin, its deployer, is the same account as the signer
  for:
  - action
- id: wrong-signer
  call: '0x00c8162c86a977edc10c641636bdff1c59327983'
  fn: makePayment(bytes32,uint8,bytes32,bytes32,uint256,uint8,uint256,bool)(bool)
  args:
  - '0xb797391042c713775850969f24c35ac57348721a8a067ade1e8d5bb5caee951b'
  - 28
  - '0xfa0418b7727230347915cc39a2763ae683add8f3e2f23523a915c5451fd40314'
  - '0x47673f68c0585f3908e164dbb7523a1d5cc8fcb484b58e7a2af388e9d37c27dd'
  - 1
  - 1
  - 0
  - false
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: recovered signer does not match
  says: at the block, a payment signed by another key reaches the signer check and reverts there
  for:
  - evidence-1
  - what
- id: real-payment
  tx: '0x95acfd45b6000aa8bbfb72569e0645632d71a353f44fb23ce6c52253b5b1e1a2'
  to: '0x00c8162c86a977edc10c641636bdff1c59327983'
  ok: true
  says: a user's payment to this contract succeeded (block 10,968,136, 2020-10-01)
  for:
  - evidence-2
- id: real-signature
  call: '0x00c8162c86a977edc10c641636bdff1c59327983'
  fn: verifySigner(bytes32,uint8,bytes32,bytes32,uint256,uint8,uint256,bool)(bool)
  args:
  - '0x1430d5b26d60cc52afe101b93d402f08989be737712e907726a8e661325ad36c'
  - 27
  - '0xe33b5e68cd31bdd362c105fadc41b2f6ac2be549a12aa2acbf71999f2f409bd0'
  - '0x4634ba562f5d24600db4536d2cb7ea22ffa3d2f2625f38291bed22ffd4db3ae9'
  - 0
  - 1
  - 55002273202273480
  - true
  from: '0x01a45f7fbf7453092e49b6db137568f9cfab8ead'
  is: true
  says: the signature in that payment still recovers to the constant signer at the block
  for:
  - evidence-2
  - evidence-3
- id: real-record
  call: '0x00c8162c86a977edc10c641636bdff1c59327983'
  fn: numPayments(address)(uint256)
  args:
  - '0x01a45f7fbf7453092e49b6db137568f9cfab8ead'
  is: 1
  says: the contract records that payer's payment
  for:
  - evidence-2
- id: rtc-open
  call: '0xecc043b92834c1ebde65f2181b59597a6588d616'
  fn: transfersFrozen()(bool)
  is: false
  says: RTC transfers are not frozen at the block
  for:
  - notes
- id: hotwallet
  code: '0x3ec6481365c2c2b37d7b939b5854bfb7e5e83c10'
  is: empty
  says: the hot wallet has no code at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00c8162c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: ''users'' is wrong. Payments for uploads are sale proceeds that go to the operator''s
    hot wallet in the same call, and the contract holds no user deposit: set ''operator'', or leave it empty at
    $0.; what-1 (wording, smaller): the card never says in words that the signed path is live at the block, which
    the lane''s rule 6 asks for; the guards show it open, while the only use shown is from October 2020. (the card
    was edited after this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Temporal''s Payments contract takes ETH or RTC only with a signature of one constant key; the
    payer sends the call and nothing replaces the key, so unfixed third-party (the owner''s ruling of 2026-12-19).
    PQ-17 INFORMATIONAL, liveness. The refuter disagreed on two points and the reader corrected both: whose is the
    operator''s (payments go to its hot wallet in the same call), and the card now says payments are open today.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: Temporal's Payments contract takes ETH or RTC only with a signature of one constant key; the payer sends the call and nothing replaces the key, s"
  claims: "a36c460a15617dab35809c27b7c423a1a5902d641eb5d8875b7d91fd3f9a17b6"
related: []
---

## What happens

Users pay for Temporal uploads here in ETH or RTC, each payment with a signature from one key fixed in the code. Payments are open today. If that key's account takes real code, they revert. The payer sends the call and cannot make the signer's account vouch, and the contract has no upgrade.

## Evidence

- [makePayment](https://etherscan.io/address/0x00c8162c86a977edc10c641636bdff1c59327983#code) recovers the signature and reverts unless it gives the constant signer.
- [A user's ETH payment](https://etherscan.io/tx/0x95acfd45b6000aa8bbfb72569e0645632d71a353f44fb23ce6c52253b5b1e1a2) in October 2020 carried this signer's signature.
- [The signer](https://etherscan.io/address/0xa80cd01dd37c29116549aa879c44c824b703828a) has no code, so its signatures still count.

## Reviewer notes

### Mechanism

makePayment (lines 122-167) requires that the caller's payment number is unused, rebuilds the hash from msg.sender, payment number, method and amount (lines 136-145), runs ecrecover (line 146) and requires the constant SIGNER (line 148). It then records the payment and sends the ETH to the constant HOTWALLET (line 161), or pulls RTC from the payer to it (line 165). SIGNER is a compile-time constant (line 72), the contract is not a proxy, and no function writes a signer. The other state-changing function, goodNightSweetPrince (lines 257-260), lets the admin call selfdestruct. The admin is the same account as SIGNER. Once that account has real code, ecrecover returns nothing, line 148 fails and payments revert in both methods. The payer sends the transaction and submits the key's signature, so the party that would have to vouch is not the sender. State at the block: the signed path is live, with no pause, date or cap in makePayment; a call with a valid hash and another key's signature reaches the signer check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path or a second signer: makePayment has one ecrecover and one comparison, with a constant (lines 146-148).
- Ruled out: A setter or an upgrade: after deployment only makePayment and goodNightSweetPrince change state, and neither writes a signer, and the runtime code has no DELEGATECALL.
- Ruled out: An empty answer taken for a match: SIGNER is a nonzero constant, so a failed recovery reverts.
- Ruled out: A direct path: a transfer straight to the hot wallet moves the money but records no payment here; makePayment is the one function that writes payments and numPayments.
- Ruled out: A signature relied on earlier and checked later: the signature is checked in the call that uses it, and a payer whose call reverts keeps the ETH or RTC.
- Ruled out: A fixed gas amount: the runtime code forwards all remaining gas to the recovery (GAS before STATICCALL).
- Ruled out: A closed path: makePayment has no switch, and the RTC token's transfers are not frozen at the block. Whether Temporal's service still issues signatures was not established; the payment cited is from October 2020.
- Ruled out: The hot wallet is also a constant and receives ETH by a 2,300-gas transfer. It has no code at the block. This is a separate dependency from the signer and is not part of this card.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
