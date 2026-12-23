---
id: eatreapaymentsplitter-ea35cb87-fixed-signer
format: 2
title: Order payments fail if the order server's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks if the signer's account takes real code, which its holder would do itself; the contract cannot
  take a new signer.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  name: EatreaPaymentSplitter
  code: verified
  code_url: https://etherscan.io/address/0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the order server's account free of real code (a 7702 delegation still works); a new deployment can
  change the signer.
evidence_level: source
checks:
- id: src-sig
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  line: 34
  has: address public immutable orderSigner;
  says: the signer key is an immutable address
  for:
  - what
- id: src-set
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  line: 58
  has: orderSigner = orderSigner_;
  says: the key is set in the constructor, the only line that writes it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-compare
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  line: 72
  has: if (err != ECDSA.RecoverError.NoError || signer != orderSigner) revert InvalidSignature();
  says: pay reverts unless the recovered address equals the key
  for:
  - evidence-1
  - justification
  - what
- id: src-pay
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  line: 62
  has: function pay(Order calldata order, bytes calldata signature) external payable nonReentrant {
  says: pay has no check on who calls it
  for:
  - what
- id: src-send
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  lines:
  - 76
  - 77
  has: if (order.payeeAmount > 0) _send(order.payee, order.payeeAmount); if (order.feeAmount > 0) _send(treasury,
    order.feeAmount);
  says: after the check, pay sends the payee's share and the fee to treasury
  for:
  - notes
- id: src-call
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  line: 89
  has: '(bool ok, ) = to.call{value: amount}("");'
  says: the only external call is a value transfer to the given address
  for:
  - what
- id: src-server
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: EatreaPaymentSplitter.sol
  line: 33
  has: 주문에 서명하는 서버 주소
  says: the source names the key as the address of the server that signs orders
  for:
  - action
- id: src-zero
  source: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  file: ECDSA.sol
  line: 191
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an InvalidSignature error
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'EIP-8151 (amended): real code recovers nothing unless its own code vouches; a 7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: bytecode-key
  bytecode: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  has: 000000000000000000000000f2e4259a12b3d30596f3c00d3c730c099bd2f29c
  says: the deployed code holds the signer address as a constant
  for:
  - what
- id: no-set-1
  selector: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner(address)
  for:
  - action
  - justification
  - what
- id: no-set-2
  selector: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  fn: setOrderSigner(address)
  absent: true
  says: the code has no setOrderSigner(address)
  for:
  - justification
  - what
- id: no-upgrade-1
  selector: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo(address)
  for:
  - action
  - justification
  - what
- id: no-upgrade-2
  selector: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall(address,bytes)
  for:
  - what
- id: no-pause
  selector: '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  fn: pause()
  absent: true
  says: the code has no pause()
  for:
  - what
- id: signer-code
  code: '0xf2e4259a12b3d30596f3c00d3c730c099bd2f29c'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xf2e4259a12b3d30596f3c00d3c730c099bd2f29c'
  is: 0
  says: the signer's account has sent no transaction at the block
  for:
  - evidence-2
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea35cb87, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: ''pay() pays out after the check'' is not the reason the holder cannot vouch. The card
    should say that pay() accepts a signed order from any account (line 62, the call is not restricted by caller),
    so the holder cannot make its own code run first in the payer''s transaction.; unfixed: third-party rests on
    what-3. As written it does not show why the holder, whose account could vouch and who is also a loser, is not
    covered by the amended text. The lead should decide coverage on the corrected reason; the card should n (the
    card was edited after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EatreaPaymentSplitter (verified, not a proxy): pay() recovers an ECDSA order signature against immutable
    orderSigner set only in the constructor (lines 34, 58, 72); no setter, upgrade, pause or ERC-1271. The signer
    has no code and nonce 0 at the block; the contract holds no ETH or priced tokens. pay() is open to all callers
    and calls nothing on the signer, so the payer sends the order and loses if the signer takes real code; the payer
    cannot make it vouch: unfixed third-party (the signer does not lose), INFORMATIONAL, impact liveness. Refuter
    objected to the what-3 reason and to third-party; reader corrected what-3 to ''pay() calls nothing on the signer'',
    added the 7702 delegation and new-deployment route to action, re-verified, and kept third-party under the lead
    rule (no-vouch only when the signer loses and someone else sends).'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: pay() recovers an ECDSA order signature against immutable orderSigner set only in the constructor, with no setter, upgrade, pause or ERC-1271; pay() is open to all callers and calls nothing on the signer, so the payer loses and cannot make the signer vouch: unfixed: third-party is right."
  claims: "031eb887f046b9458a7ebcb5f35e2c5829bf241a54f7b1b3ca6379af0e7e58fb"
related: []
---

## What happens

Payments need an order from one key, fixed in the code. If that account takes real code, its orders are refused; an EIP-7702 delegation keeps working. The payer cannot make it vouch: pay() calls nothing on the signer. At 2026-11-18 the account has no code and sent nothing, so its orders pass.

## Evidence

- [The contract's code page](https://etherscan.io/address/0xea35cb8754dd25b1dfaa7b0707f6ee78ced2293a#code): the key is set in line 58 and checked in line 72 of the verified source.
- [The signer's account](https://etherscan.io/address/0xF2e4259a12B3D30596f3C00D3c730c099Bd2f29C): no code and no transaction at the 2026-11-18 block, so its orders pass.

## Reviewer notes

### Mechanism

pay (line 62) recovers the signer with ECDSA.tryRecover over the EIP-712 order hash (line 71; ECDSA.sol lines 61-76 and 170-195, which call the ecrecover precompile with no gas amount of their own, line 190). A zero recovery is an InvalidSignature error (ECDSA.sol lines 191-193), and pay reverts on it (line 72). The recovered address is compared with orderSigner (line 72). orderSigner is an immutable (line 34) set only in the constructor (line 58); the deployed code holds that address (bytecode check), and it has no setter, upgrade or pause selector (absent checks). After the check, pay sends the payee's share and the fee to treasury (lines 76-77, _send at 88-91). pay is open to all callers (line 62), so the payer who holds a signed order sends it and loses the purchase if the signer's account takes real code. pay calls nothing on the signer: its only external call is the value transfer in _send (line 89), and it runs after the check. A vouch needs the account's own code to run first in the same transaction (the EIP's Vouching section, ref check), which this call never does. The signer's account has no code and no transactions at the block, so its orders recover today. The path is open at the block: the key is set and the code has no pause. Owner and admin give no answer (facts).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the recovery passes no gas amount of its own (ECDSA.sol line 190), so no fixed gas value is the cause.
- Ruled out: Vouch: pay calls nothing on the signer before the check; the only calls are value transfers after it (lines 72, 76-77, 89).
- Ruled out: Setter, upgrade or pause: absent selectors, and the verified source writes orderSigner only in the constructor (line 58).
- Ruled out: ERC-1271: pay uses plain ECDSA recovery and has no contract-signature branch (lines 71-72).
- Ruled out: Value: the contract holds 0 ETH at the block (getEthBalance check), so no funds are stuck by this path.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
