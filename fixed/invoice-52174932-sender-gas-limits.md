---
id: invoice-52174932-sender-gas-limits
format: 2
title: Invoice payments sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Each payment's sender sets its gas limit; a real payment with 811 gas to spare runs out of gas under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  name: Invoice
  code: verified
  code_url: https://etherscan.io/address/0x5217493257fcbf209580342e6929e20d2ac914f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x891ad309b9bab30cee3ef001ac73178812b6de08'
value:
  usd: 27302
  whose: operator
  basis: held
activity:
  txs_90d: 6243
impact: liveness
action: Have payment senders' wallets, or whatever builds their pay transactions, re-estimate gas after EIP-8151
  activates or pad tight limits.
evidence_level: executed
checks:
- id: pay-validate
  source: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  file: Invoice.sol
  line: 88
  has: require(validatePayment(msg.value, gasPrice, expiration, payload, hash, v, r, s, tokenContract), "Only accept
    valid payments");
  says: an ETH payment through pay requires validatePayment to pass
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  file: Invoice.sol
  line: 71
  has: require(ecrecover(payloadHash, v, r, s) == quoteSigner, "Signature mismatch for quote");
  says: validatePayment requires the recovered quote signer to equal quoteSigner
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  fn: quoteSigner()(address)
  is: '0xa97ceb180ca61d124b6a4aadc5530bc53198922f'
  says: the stored quoteSigner is 0xa97ceb18...922f
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xa97ceb180ca61d124b6a4aadc5530bc53198922f'
  is: empty
  says: the quote signer has no code, so its quotes recover today
  for:
  - what
- id: active
  call: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  fn: deactivated()(bool)
  is: false
  says: 'the contract is not deactivated: pay is open'
  for:
  - what
- id: tx
  tx: '0xea4b19eb77f674882703357cf425239920113d0996672499ce7de2d934ef6f98'
  to: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  ok: true
  says: a real pay to this contract, limit 58,298, gasUsed 57,487, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x14531363976829096582f472db8a52541dcc99a9'
  is: empty
  says: 'the payer has no code: its wallet sets its own gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: r-today
  replay: '0xea4b19eb77f674882703357cf425239920113d0996672499ce7de2d934ef6f98'
  run: today
  ok: true
  says: the payment succeeds replayed as sent, 57,487 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xea4b19eb77f674882703357cf425239920113d0996672499ce7de2d934ef6f98'
  run: eip8151
  ok: false
  says: under EIP-8151 the same payment runs out of gas at its limit of 58,298
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  fn: owner()(address)
  is: '0x891ad309b9bab30cee3ef001ac73178812b6de08'
  says: the owner is 0x891ad309...6de08
  for:
  - whose
- id: withdraw
  source: '0x5217493257fcbf209580342e6929e20d2ac914f1'
  file: Invoice.sol
  lines:
  - 105
  - 112
  has: payable(owner).transfer(address(this).balance);
  says: the owner withdraws the ETH and tokens paid in to itself
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5217493257fcbf209580342e6929e20d2ac914f1'
  is: '4362917000000000029'
  says: the contract holds about 4.363 ETH
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5217493257fcbf209580342e6929e20d2ac914f1'
  is: '10540430000'
  says: the contract holds 10,540.43 USDT
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5217493257fcbf209580342e6929e20d2ac914f1'
  is: '8900640000'
  says: the contract holds 8,900.64 USDC
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-52174932, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Invoice: pay requires validatePayment (line 71), ecrecover == quoteSigner with no fixed gas; the
    signer is cold (+3,100). Payment 0xea4b19eb (limit 58,298; smallest passing 57,487 by author''s and refuter''s
    eth_call; 811 spare; no refunds) fails under EIP-8151. Payers set limits; still open at 26,538,999. LOW PQ-18,
    liveness, operator (withdraw pays the owner), candidate (no more-gas run). Refuter agreed with no objection.
    Owner item: the pre-review invoice-52174932-rotate-signer card cites isValidPayment (line 50, a view pay never
    calls) and says nothing breaks unless the signer migrates.'
related: []
---

## What happens

Invoice accepts a payment only with a quote signed by its stored quoteSigner, recovered with ecrecover; the code fixes no gas amount for the recovery. Under EIP-8151 a real payment sent with 811 gas to spare runs out of gas; it succeeds today.

## Evidence

- [pay](https://etherscan.io/address/0x5217493257fcbf209580342e6929e20d2ac914f1#code) requires validatePayment, which requires the quote's ecrecover result to equal quoteSigner.
- [A real payment](https://etherscan.io/tx/0xea4b19eb77f674882703357cf425239920113d0996672499ce7de2d934ef6f98) succeeds replayed today and runs out of gas replayed under EIP-8151 at its sender's limit of 58,298.

## Reviewer notes

### Mechanism

pay (Invoice.sol, lines 76-98) requires validatePayment (lines 54-73), which requires ecrecover(payloadHash, v, r, s) == quoteSigner (line 71). The recovery is a STATICCALL to address 1 given GAS, so the code fixes no gas amount. quoteSigner 0xa97ceb180ca61d124b6a4aadc5530bc53198922f has no code and is only read from storage before the recovery, so its address is cold and EIP-8151 adds 3,100 gas. Transaction 0xea4b19eb (block 26,376,687) is the account 0x14531363976829096582f472db8a52541dcc99a9 calling pay directly with 0.078003 ETH, gas limit 58,298, gasUsed 57,487 (no refunds: isPaid goes from false to true). Reader's bisect with eth_call at block 26,376,686: 57,487 is the smallest passing limit (811 spare); 3,100 more is above the limit, and the eip8151 replay runs out of gas. Not re-runnable. The contract was not deactivated at the block; the owner can deactivate it, replace quoteSigner and withdraw ETH and tokens to itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all but 1/64 of the remaining gas (bytes 855afa after GAS).
- Ruled out: a bundled signature in 0xea4b19eb: it is the sender's direct call of pay with ETH; pay checks only the quote's signature and calls no other contract for ETH payments.
- Ruled out: replay 0xb19b713144336b9a79bea9eb8985d4a0dabb482ca034954a2c42aaf65b2cc586 also fails under EIP-8151: it is a Safe's execTransaction (0xf6c9969b45739e7c32e91f43e4ae246b215f49f8) that checks the Safe owners' signatures too, so it is not cited.
- Ruled out: a claim about every payment: only the replayed payment's margin is measured; limits padded above 3,100 of spare gas, and estimates made after activation, pass.
- Ruled out: the quote signer's migration notice is the separate filed card invoice-52174932-rotate-signer-before-migrating, not folded here.
- Ruled out: the filed format-1 card says the transaction passes with more gas: no more-gas run is in this dossier, so this card stays a candidate.

### Questions

- Replay 0xea4b19eb77f674882703357cf425239920113d0996672499ce7de2d934ef6f98 with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so the gas this payment needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
