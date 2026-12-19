---
id: laborxcontract-3a7f0721-signed-shortcut-lost
format: 2
title: LaborX freelancers whose accounts take real code lose signed refunds
status: confirmed
severity: INFORMATIONAL
justification: A freelancer loses only the signed refund, and only by moving to real code; its direct refund call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  name: LaborXContract
  code: verified
  code_url: https://etherscan.io/address/0x3a7f072141d048154749fa73d03cd1085d3fc6df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e03a5121ee73160e4faa03192d458de303cb29a'
value:
  usd: 2253
  whose: mixed
  basis: held
activity:
  txs_90d: 55
impact: liveness
action: Tell freelancers that signed refunds stop once their account takes real code; refundToCustomerByFreelancer
  keeps working.
evidence_level: source
checks:
- id: signed-refund
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  lines:
  - 182
  - 185
  has: function refundToCustomerWithFreelancerSignature(
  says: the customer's refund with the freelancer's signature is defined here and only the customer may call it
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  line: 186
  has: address signerAddress = _contractId.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  line: 187
  has: require(signerAddress == contracts[_contractId].freelancer, "Freelancer signature is incorrect");
  says: the recovered address must be the job's freelancer
  for:
  - evidence-1
  - justification
  - what
- id: direct-refund
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  lines:
  - 145
  - 147
  has: ) external onlyFreelancer(_contractId) onlyCreatedState(_contractId) {
  says: the freelancer can refund the customer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-refund-fn
  selector: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  fn: refundToCustomerByFreelancer(bytes32)
  says: the deployed code has the direct refund function
  for:
  - action
  - evidence-2
- id: escrow-in
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  lines:
  - 89
  - 94
  has: IERC20(_token).safeTransferFrom(_msgSender(), address(this), amountWithFee);
  says: createContract takes the customer's payment into the contract
  for:
  - what
  - whose
- id: weth-held
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  is: '1082130000000000000'
  says: the contract holds 1.08213 WETH
  for:
  - what
  - whose
- id: fees-weth
  call: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  fn: serviceFeesAccum(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0'
  says: none of the WETH held is accumulated service fees
  for:
  - whose
- id: no-1271
  bytecode: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  is: '299296670'
  says: the contract holds 299.29667 USDT
  for:
  - what
  - whose
- id: fees-usdt
  call: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  fn: serviceFeesAccum(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '49050690'
  says: 49.05069 USDT of it is service fees owed to the operator
  for:
  - what
  - whose
- id: fees-usdc
  call: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  fn: serviceFeesAccum(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0'
  says: no USDC service fees are accumulated
  for:
  - whose
- id: fees-wbtc
  call: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  fn: serviceFeesAccum(address)(uint256)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '0'
  says: no WBTC service fees are accumulated
  for:
  - whose
- id: fee-withdraw
  source: '0x3a7f072141d048154749fa73d03cd1085d3fc6df'
  file: contracts/LaborXContract.sol
  lines:
  - 235
  - 245
  has: IERC20(token).safeTransfer(serviceFeesRecipient, amount);
  says: accumulated service fees are paid to the operator's fee recipient
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3a7f0721, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: of the 299.30 USDT held, 49.05 USDT is accumulated service fees owed to the operator (serviceFeesAccum[USDT]);
    value.whose should be mixed, not users (the card was edited after this answer)'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LaborX escrow: a freelancer can refund the customer by ECDSA signature or directly with refundToCustomerByFreelancer;
    only the signed route stops if the freelancer''s account takes real code. INFORMATIONAL PQ-19 notice, not LOW.
    Refuter objected that whose was users while 49.05 of 299.30 USDT are operator fees: reader corrected whose to
    mixed with fee checks for every listed token.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refundToCustomerWithFreelancerSignature requires the recovered signer to be the freelancer (LaborXContract.sol:186-187); refundToCustomerByFreelancer (145-161) does the same refund by direct call."
  claims: "906d295b756215f7dd18316fff169c956e9a7e5a56343deea3e368b66eb4f63b"
related: []
---

## What happens

LaborX escrows customers' job payments beside fees owed to its operator. The customer can take a refund with the freelancer's ECDSA signature, or the freelancer refunds by a direct call. A freelancer whose account takes real code can no longer sign refunds; an EIP-7702 delegation keeps working.

## Evidence

- [refundToCustomerWithFreelancerSignature](https://etherscan.io/address/0x3a7f072141d048154749fa73d03cd1085d3fc6df#code) recovers the signer with ECDSA and requires it to equal the job's freelancer.
- [refundToCustomerByFreelancer](https://etherscan.io/address/0x3a7f072141d048154749fa73d03cd1085d3fc6df#code) lets the freelancer refund the customer by its own call, without a signature.

## Reviewer notes

### Mechanism

refundToCustomerWithFreelancerSignature (LaborXContract.sol, lines 182-201) may be called only by the job's customer while the job is in the created state; it recovers the signer of the EIP-191 hash of the job id with the bundled ECDSA library (line 186, which calls ecrecover and reverts on a zero result) and requires it to equal the job's freelancer (line 187), then returns the amount plus fee to the customer. refundToCustomerByFreelancer (lines 145-161) does the same refund when the freelancer calls it directly. refundToCustomerByCustomer (lines 163-180) lets the customer refund itself after the deadline plus extraDuration (172,800 seconds at the block). Under EIP-8151 a freelancer whose account has real code recovers no address, so line 187 fails; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a freelancer with code: neither isValidSignature selector is in the code, and lines 182-201 have no such branch.
- Ruled out: a rechecked signature (another party acting on it before the on-chain check): the refund signature is checked in the same call that pays the customer, and the customer can refund itself after the deadline plus extraDuration (lines 163-180).
- Ruled out: a path closed or unused: the dossier lists 55 transactions calling the address in the 90 days to the block; it holds 1.08213 WETH (no WETH fees accumulated) and 299.29667 USDT, of which 49.05069 USDT is accumulated service fees owed to the operator; USDC and WBTC fees are 0, so the holdings are mixed.
- Ruled out: another signed function: the source recovers a signature only in refundToCustomerWithFreelancerSignature.
- Ruled out: outside this card: payouts in WETH jobs go to the customer and freelancer by a 2,300-gas transfer (lines 127, 153, 172, 193), which is not an effect of the recovery change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
