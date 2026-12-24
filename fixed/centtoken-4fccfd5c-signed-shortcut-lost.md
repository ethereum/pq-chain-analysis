---
id: centtoken-4fccfd5c-signed-shortcut-lost
format: 2
title: CENT holders whose accounts take real code lose signed transfers and approvals
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  name: CENTTOKEN
  code: verified
  code_url: https://etherscan.io/address/0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to have pending signed calls submitted before moving to real code, then use transfer and approve
  directly.
evidence_level: source
checks:
- id: sig-transfer
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 367
  - 368
  has: require(from == _from, 'Invalid _from address');
  says: transferPreSigned recovers the signer with ecrecover and requires the named holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-approve
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 404
  - 406
  has: require(from != address(0), 'Invalid _from address');
  says: approvePreSigned recovers the holder with ecrecover, refuses an empty answer and sets the recovered holder's
    allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate-transfer
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 350
  - 362
  has: onlyOwner
  says: transferPreSigned carries the onlyOwner modifier
  for:
  - evidence-2
  - what
- id: gate-approve
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 388
  - 399
  has: onlyOwner
  says: approvePreSigned carries the onlyOwner modifier
  for:
  - evidence-2
  - what
- id: gate
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 75
  - 78
  has: require(msg.sender == owner);
  says: onlyOwner refuses every sender except the stored owner
  for:
  - evidence-2
  - what
- id: owner
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: owner()(address)
  is: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  says: the one account that can send the signed calls
  for:
  - evidence-2
  - what
  - justification

- id: owner-eoa
  code: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: empty
  says: the owner is a plain account
  for:
  - what
- id: owner-nonce
  nonce: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: 449
  says: the owner account has sent 449 transactions
  for:
  - what
- id: owner-sends
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: transferPreSigned(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe4aa162292987c4528B2418d2759122bFda72213'
  - '0x2222222222222222222222222222222222222222'
  - 0
  - 0
  - 1
  - 27
  - '0xfa459e9adb53668d4b81d9c6b54b3ec178c7e215aee6be3b85365abdf985b6da'
  - '0x20fbb894809987e88c48cf50ad1acb38b4aaea710800f7a7ed9d4fb256aa7fc0'
  from: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: true
  says: 'a transfer of zero signed by a test key passes when the owner sends it: the signed path is open'
  for:
  - evidence-2
  - what
  - justification

- id: signer-sends
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: transferPreSigned(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xe4aa162292987c4528B2418d2759122bFda72213'
  - '0x2222222222222222222222222222222222222222'
  - 0
  - 0
  - 1
  - 27
  - '0xfa459e9adb53668d4b81d9c6b54b3ec178c7e215aee6be3b85365abdf985b6da'
  - '0x20fbb894809987e88c48cf50ad1acb38b4aaea710800f7a7ed9d4fb256aa7fc0'
  from: '0xe4aa162292987c4528B2418d2759122bFda72213'
  reverts: true
  says: the same signed transfer reverts when its signer sends it
  for:
  - evidence-2
  - what
- id: owner-sends-approve
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: approvePreSigned(address,uint256,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 0
  - 1
  - 27
  - '0x9a21594edb41540615c88592b87186f28c9d304bd76e08441b7e5a506b5be25b'
  - '0x76767470bfe8ca246d5f58f6f312e4627556343b0433f748a3ba1b71230faf5b'
  from: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: true
  says: an approval signed by a test key passes when the owner sends it
  for:
  - evidence-2
  - what
- id: signer-sends-approve
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: approvePreSigned(address,uint256,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  - 0
  - 1
  - 27
  - '0x9a21594edb41540615c88592b87186f28c9d304bd76e08441b7e5a506b5be25b'
  - '0x76767470bfe8ca246d5f58f6f312e4627556343b0433f748a3ba1b71230faf5b'
  from: '0xe4aa162292987c4528B2418d2759122bFda72213'
  reverts: true
  says: the same signed approval reverts when its signer sends it
  for:
  - evidence-2
  - what
- id: body
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 364
  - 377
  has: balanceOf[from] = balanceOf[from].sub(_value).sub(_fee);
  says: the function moves balances and makes no call to the holder
  for:
  - what
- id: direct-transfer
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 160
  - 163
  has: _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-approve
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 190
  - 195
  has: allowance[msg.sender][_spender] = _value;
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safeguard
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: safeguard()(bool)
  is: false
  says: the switch that halts direct transfers and approvals is off
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approve-runs
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0xe4aa162292987c4528B2418d2759122bFda72213'
  is: true
  says: a direct approve from an ordinary account passes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: transfer-runs
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: true
  says: a direct transfer from a holder passes
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000000000'
  says: the supply is 5,000,000,000 CENT
  for:
  - notes
- id: self-balance
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  is: '4999999997000000000000000000'
  says: the contract itself holds all but 3 CENT
  for:
  - notes
- id: owner-balance
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: '1000000000000000000'
  says: the owner holds 1 CENT, so 2 CENT are held by other accounts
  for:
  - notes
- id: buy-off
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: BuyTokenAllowed()(bool)
  is: false
  says: buy is switched off
  for:
  - notes
- id: sell-off
  call: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  fn: SellTokenAllowed()(bool)
  is: false
  says: sell is switched off
  for:
  - notes
- id: rotate
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  lines:
  - 80
  - 82
  has: owner = newOwner;
  says: the owner replaces its own key by a direct call
  for:
  - notes
- id: no-1271
  bytecode: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch exists only where the signer's own code has run first in the same transaction
  for:
  - what
- id: fee-owner
  source: '0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30'
  file: CENTTOKEN.sol
  line: 372
  has: balanceOf[msg.sender] = balanceOf[msg.sender].add(_fee);
  says: transferPreSigned credits the signed fee to the sender, the owner
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fccfd5c, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The CENT token at this address: a holder signs a transfer or approval, and only the token''s owner
    can send the call that recovers the signature. A holder whose account takes real code loses the signed path;
    direct transfer and approve still work. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim); the
    census said third-party. The refuter agreed; no correction by the reader to the card.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The CENT token at this address: a holder signs a transfer or approval, and only the token's owner can send the call that recovers the signature. A hold"
  claims: "86012c08de11700d37eb271a69774ef9c6bfd152f6b2409879f6ba14e27ec175"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the signed call and earns the signed fee, so it can call the holder's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "d89ec7fee7c0ced02de303679b82e6d645caf85045dd4771e977f4f44adbf885"

related: []
---

## What happens

This token's owner can submit transfers and approvals that holders sign; this path is open. A holder whose account takes real code loses it; an EIP-7702 delegation keeps it. The owner earns the fee and can call the signer's wallet first. Direct calls still work.

## Evidence

- [transferPreSigned](https://etherscan.io/address/0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30#code) requires the recovered signer to be the named holder; approvePreSigned refuses an empty recovery.
- [Both functions](https://etherscan.io/address/0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30#code) accept calls from the token's owner only; a signed call sent by its own signer reverts.
- [transfer and approve](https://etherscan.io/address/0x4fccfd5c1793c3657fc4b283b3d2b9fcec019f30#code) act for the caller without a signature, and the switch that halts them is off.

## Reviewer notes

### Mechanism

transferPreSigned (350-378) is onlyOwner, recovers the signer with ecrecover and requires it to equal _from, then moves _value to _to and _fee to the sender. approvePreSigned (388-414), increaseApprovalPreSigned (423-449), decreaseApprovalPreSigned (458-488) and transferFromPreSigned (497-525) are onlyOwner too; they take the recovered address as the holder (or, in the last, the spender) and refuse zero. With real code at the signer the recovery is empty and each reverts. The owner sends the call and its side earns the signed fee paid to the sender (transferPreSigned credits _fee to msg.sender, the owner (check fee-owner)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Direct transfer (160-163), approve (190-195) and transferFrom (174-180) use msg.sender. They stop while the owner has safeguard on (off now), and transfers refuse an account the owner froze (286-296). Supply is 5,000,000,000 CENT: the contract holds all but 3, the owner 1, other accounts 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signer sending the call itself: a zero-value transfer and an approval signed by a test key pass from the owner and revert from the signer.
- Ruled out: a closed or dormant path: the same calls pass from the owner, which is a plain account with 449 transactions. Whether a holder ever used the path was not read (it needs logs).
- Ruled out: an ERC-1271 path: the five functions only call ecrecover, and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a lock: transfer and approve need no signature and run at the block.
- Ruled out: a signature rechecked later: each is checked in the call that uses it.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: buy and sell (532-576): they check the token owner's key, not a holder's, both are switched off, and the owner can replace that key directly with transferOwnership (80-82).
- Ruled out: mintEthToken (329-341): only the token owner sends it, and mintToken (320-324) mints for the same sender without a signature.
- Ruled out: another card: 0xcd8f866ae90cef4c046101a1bc032cebecfaaa42 is a separate CENT token with the same owner and its own card. Nothing read shows that this address was retired: its signed and direct calls run at the block.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
