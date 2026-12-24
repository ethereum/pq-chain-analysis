---
id: hydro-241e82c7-entry-by-own-signature-only
format: 2
title: Hydro traders with real code trade only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a trader with real code does not vouch: the relayer earns the fees, so it calls the wallet first.'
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
impact: liveness
action: Call a trader's wallet to vouch before sending a match with its order; an EIP-7702 delegation still signs as before.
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
  for:
  - action
  - evidence-3
  - justification
  - what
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
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code and still recovers one with an EIP-7702 delegation
  for:
  - what
- id: eth-transfer
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 4481
  has: payableUser.transfer(amount);
  says: ETH withdrawal pays with a plain transfer, which forwards only a 2,300-gas stipend
  for:
  - notes
- id: match-gate
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 708
  has: require(Relayer.canMatchOrdersFrom(state, params.orderAddressSet.relayer), "INVALID_SENDER");
  says: matchOrders reverts unless the orders' relayer or its delegate sends it
  for:
  - evidence-1
  - notes
  - what
- id: match-sender
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  line: 1200
  has: return msg.sender == relayer || state.relayer.relayerDelegates[relayer][msg.sender] == true;
  says: the sender must be the relayer the orders name, or a delegate that relayer approved
  for:
  - evidence-1
  - notes
  - what
- id: fee-total
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 1143
  - 1145
  has: totalFee = totalFee.add(results[i].makerGasFee).add(results[i].takerGasFee);
  says: a settled match adds up the taker and maker fees and gas fees the orders carry, less the makers' rebates
  for:
  - notes
  - what
  - justification
  - action
- id: fee-to-relayer
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 1151
  - 1156
  has: relayerBalancePath, totalFee
  says: a settled match credits that total to the relayer's balance, so a relayer that sends it earns when it succeeds
  for:
  - notes
  - what
  - justification
  - action
- id: relayer-path
  source: '0x241e82c79452f51fbfc89fac6d912e021db1a3b7'
  file: Hydro.sol
  lines:
  - 1104
  - 1106
  has: "user: orderAddressSet.relayer,"
  says: the fees go to the relayer the orders name, not to a delegate that sends the match for it
  for:
  - notes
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends batch withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the taker who sends matchOrders calls each migrated trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block. Only the relayer or its delegate sends matchOrders (708, 1200), each order needs its trader's plain ECDSA signature, and a settled match credits the fees to the relayer."
  claims: "17813c2624f58340ccf774a90ed2936f5a51d9b9b5d227d397eaa923640230bf"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name, or its delegate, sends matchOrders and the relayer takes the fees (fee-total, fee-to-relayer), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); balances also leave by the trader's own batch call, with no signature."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only the orders' relayer or its delegate sends matchOrders (match-gate, match-sender) and the match credits its fees to the relayer (fee-total, fee-to-relayer); batch withdraws need no signature"
  claims: "18ff739b50b04816b2b6e62c3c7b5a7986ec28ab92eb44d12ac0e0fc9984822d"
related: []
---

## What happens

Hydro matches orders only on each trader's ECDSA signature, and only the orders' relayer, which takes the fees, or its delegate may send the match. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. Balances withdraw by direct call.

## Evidence

- [matchOrders](https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code) takes only the relayer's or its delegate's call, and rejects any order whose signature does not recover to its trader.
- The [signature check](https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code) takes only ECDSA (signed message or EIP-712) and has no path for an account with real code.
- [batch](https://etherscan.io/address/0x241e82c79452f51fbfc89fac6d912e021db1a3b7#code) withdraws to the caller from its own balance, with no signature.

## Reviewer notes

### Mechanism

matchOrders (702-746) requires the caller to be the relayer the orders name or its delegate (708, 1200), then runs getOrderInfo on the taker order (713) and on every maker order (723). getOrderInfo requires Signature.isValidSignature(orderHash, trader, signature) (809-812), which recovers with ecrecover over the eth_sign or EIP-712 hash and compares with the trader (4264-4291). There is no ERC-1271 path, no on-chain order book and no exemption for a trader that is the caller. In batch, withdraw pays msg.sender (1725-1730), transfer moves only msg.sender's balances (1754-1755) and repay acts for msg.sender (1841-1847).

What the sender earns: a settled match credits the taker and maker fees and gas fees, less rebates, to the relayer (1104-1106, 1143-1156). A relayer that sends the match itself earns when it succeeds, if the orders carry fees; the contract pays nothing to a delegate that sends it. A refused match costs the relayer its fees, so the relayer, or its delegate for it, calls the trader's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-vouch (the 2026-12-21 interim, #209): the relayer or its delegate sends the match, and the relayer takes its fees, so it loses by a refused match (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: withdraw, transfer and repay need no signature. ETH leaves by a 2,300-gas transfer (4481) that the holder sends itself, so its code runs first or an access list warms it (#3455).
- Ruled out: a later check: a failed match only leaves the rest of the order unfilled; nobody who relied on the signature loses.
- Ruled out: a closed path: matchOrders has no pause. A match succeeded in block 26,377,003 (0xc0f23392...c47); its trader, 0x8f13...320d, holds an EIP-7702 delegation, which still recovers.
- Ruled out: another's code: not a proxy; the delegate-called libraries do not recover.
- Whose money: deposits credit the depositor (4462). The insurance balance (0.74 ETH) grows from the interest spread (2320) and only covers lenders' bad debt (1465); no owner payout exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: moved to fixed/ as covered by the vouch.
- 2026-12-21: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209)
- 2026-12-21: impact corrected from funds-locked to liveness: the holder sends its own ETH withdrawal (#3455).
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the relayer takes the match's fees, so it calls the trader's wallet first; unfixed dropped.
