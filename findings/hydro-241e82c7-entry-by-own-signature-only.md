---
id: hydro-241e82c7-entry-by-own-signature-only
format: 2
title: "Hydro traders may be unable to withdraw ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "A trader can still authorize orders, but new wallet code may reject the separate 2,300-gas ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  name: Hydro
  code: verified
  code_url: https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code
  copies: 1
  admin: '0x0a294e9b3af4c3579ea6584f3e26914b2daa72ca'
value:
  usd: 244415
  whose: users
  basis: held
activity:
  txs_90d: 71
  last: 2026-11-10
impact: funds-locked
unfixed: no-signature
action: "Ask traders to withdraw ETH through batch before migrating unless their new wallet accepts ETH with 2,300 gas."
evidence_level: source
checks:
- id: taker-sig
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 713
  has: OrderInfo memory takerOrderInfo = getOrderInfo(state, params.takerOrderParam, params.orderAddressSet);
  says: matchOrders checks the taker order through getOrderInfo
  for:
  - evidence-1
  - what
- id: maker-sig
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 723
  has: OrderInfo memory makerOrderInfo = getOrderInfo(state, params.makerOrderParams[i], params.orderAddressSet);
  says: matchOrders checks every maker order through getOrderInfo
  for:
  - evidence-1
  - what
- id: order-sig
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 810
  - 813
  has: Signature.isValidSignature(orderInfo.orderHash, orderParam.trader, orderParam.signature), "INVALID_ORDER_SIGNATURE"
  says: getOrderInfo reverts unless the order's signature is valid for its trader
  for:
  - action
  - evidence-1
  - what
- id: sig-methods
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 4277
  - 4288
  has: recovered = ecrecover(hash, v, signature.r, signature.s); } else { revert("INVALID_SIGN_METHOD");
  says: the signature is recovered with ecrecover (eth_sign or EIP-712); any other method reverts
  for:
  - evidence-2
  - what
- id: sig-compare
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 4290
  has: return signerAddress == recovered;
  says: the recovered address must equal the order's trader
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-credit
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 4462
  has: transferIn(state, asset, BalancePath.getCommonPath(msg.sender), amount);
  says: a deposit is credited to the depositor's own balance
  for:
  - whose
- id: batch-withdraw
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 1725
  - 1730
  has: Transfer.withdraw( state, msg.sender, asset, amount );
  says: withdraw in batch pays the caller from its own balance, with no signature
  for: [action, evidence-3, justification, what, notes]
- id: batch-transfer
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 1754
  - 1755
  has: require(fromBalancePath.user == msg.sender, "CAN_NOT_MOVE_OTHER_USER_ASSET");
  says: transfer in batch moves only the caller's own balances
  for:
  - notes
- id: batch-repay
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 1841
  - 1847
  has: LendingPool.repay( state, msg.sender, marketID, asset, amount );
  says: repay in batch repays the caller's debt, with no signature
  for:
  - notes
- id: insurance
  call: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  fn: getInsuranceBalance(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000000E'
  is: '742899770597657179'
  says: the protocol's own insurance balance of 0.74 ETH is held here beside users' deposits
  for:
  - notes
- id: signer-delegation
  code: '0x8f13e164e10ff6b87f9a9db4f3e29e7bff6d320d'
  is: delegation
  says: the trader recovered in the traced match holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: window-tx
  tx: '0xc0f233922c661635afbf5b0b36e8597528fa5943b1942be5316238645d401c47'
  ok: true
  says: the traced transaction with a Hydro match succeeded
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: Delegation still recovers. Real code needs a prior vouch in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
- id: eth-transfer
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 4481
  has: payableUser.transfer(amount);
  says: ETH withdrawal pays with a plain transfer, which forwards only a 2,300-gas stipend
  for: [action, evidence-3, justification, what, notes]
- id: insurance-grow
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 2320
  has: state.pool.insuranceBalances[asset] = state.pool.insuranceBalances[asset].add(recentBorrowInterest.sub(recentSupplyInterest));
  says: the insurance balance grows only from the interest rate spread between borrowers and suppliers
  for:
  - whose
- id: insurance-claim
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 1465
  has: LendingPool.claimInsurance(state, auction.debtAsset, actualRepayAmount.sub(actualBidderRepay));
  says: the insurance balance is spent only through claimInsurance, called when a liquidation auction's bidder underpays,
    to cover lenders' bad debt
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
- who: r-241e82c7, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row (also its author)
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Impact corrected by Claude from liveness to funds-locked through submit, for consistency with LocalCoinSwap
    and R1Exchange (findings/README.md: impact if the key holder migrates unprepared; ETH leaves only by a 2,300-gas
    transfer, trading needs the trader''s signature). A fresh refuter agrees on every part; Claude read the changed
    field. Kept; INFORMATIONAL. Another refuter drafted replay checks it never ran and removed them before submitting
    (the fourth such case).'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hydro.sol:1725\u20131730 and 4481 pay the caller by transfer independently of order checks at 810\u2013813."
  claims: "8ee51716c9106bea94bbb5eda4c33f8e5fbeda639b9909d188aa86fc8840bab3"
related: []
---

## What happens

Hydro checks each trader’s signature when matching orders. A wallet can vouch for its signature, but batch withdrawals do not check one. They send ETH to the caller with 2,300 gas. A trader whose new wallet needs more cannot receive the ETH.

## Evidence

- [matchOrders](https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code) checks the taker order and each maker order, and rejects any whose signature does not recover to its trader.
- The [signature check](https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code) takes only ECDSA (signed message or EIP-712) and compares the recovered address with the trader.
- [batch](https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code) withdraws only to the caller, with no signature; ETH goes out by a transfer that forwards 2,300 gas.

## Reviewer notes

### Mechanism

getOrderInfo checks the maker and taker through Signature.isValidSignature (713, 723, 810–813, 4277–4290). A delegation still passes the code check. The batch withdrawal pays the caller, not a recipient chosen in the order. Transfer.withdraw uses transfer for ETH (4481).

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
