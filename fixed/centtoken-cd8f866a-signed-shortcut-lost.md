---
id: centtoken-cd8f866a-signed-shortcut-lost
format: 2
title: CENT holders lose gasless signed transfers and approvals if they take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder with real code; the owner sends and is paid the signed fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  name: CENTTOKEN
  code: verified
  code_url: https://etherscan.io/address/0xcd8f866ae90cef4c046101a1bc032cebecfaaa42#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Warn holders to finish signed transfers or approvals before moving their accounts to real code; direct calls
  still work.
evidence_level: source
checks:
- id: owner
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: owner()(address)
  is: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  says: the owner that alone can submit the pre-signed functions
  for:
  - what
- id: owner-code
  code: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: 449
  says: the owner key is live with 449 transactions
  for:
  - evidence-3
  - what
- id: sig-transfer
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 367
  - 368
  has: require(from == _from, 'Invalid _from address');
  says: transferPreSigned recovers the signer with ecrecover and requires it to equal _from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 359
  - 362
  has: onlyOwner
  says: 'transferPreSigned is onlyOwner: only the contract owner can submit it'
  for:
  - action
  - evidence-1
  - what
- id: fee
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  line: 372
  has: balanceOf[msg.sender] = balanceOf[msg.sender].add(_fee);
  says: transferPreSigned pays the fee to msg.sender, the submitting owner
  for:
  - what
- id: sig-approve
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 404
  - 405
  has: require(from != address(0), 'Invalid _from address');
  says: approvePreSigned recovers the signer with ecrecover and requires it non-zero
  for:
  - action
  - what
- id: onlyowner-approve
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 396
  - 399
  has: onlyOwner
  says: approvePreSigned is onlyOwner too
  for:
  - what
- id: sig-transferfrom
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 514
  - 515
  has: require(spender != address(0), 'Invalid _from address');
  says: transferFromPreSigned recovers the spender with ecrecover and requires it non-zero
  for:
  - what
- id: no-call-holder
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 364
  - 377
  has: balanceOf[from] = balanceOf[from].sub(_value).sub(_fee);
  says: the body only touches the holder's balance; it never calls the holder
  for:
  - what
- id: transfer-direct
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 160
  - 163
  has: _transfer(msg.sender, _to, _value);
  says: transfer moves the caller's tokens directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-direct
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 190
  - 195
  has: allowance[msg.sender][_spender] = _value;
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom-direct
  source: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  file: CENTTOKEN.sol
  lines:
  - 174
  - 180
  has: require(_value <= allowance[_from][msg.sender]);
  says: transferFrom spends the caller's allowance directly, with no signature
  for:
  - evidence-2
  - what
- id: safeguard
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: safeguard()(bool)
  is: false
  says: the token is not halted at the block; direct calls are open
  for:
  - evidence-2
  - justification
  - what
- id: onlyowner-call
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: transferPreSigned(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 0
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: a non-owner call to transferPreSigned reverts
  for:
  - evidence-1
  - what
- id: owner-sig-call
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: transferPreSigned(address,address,uint256,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 0
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  reverts_with: Invalid _from address
  says: the owner's call runs the recovery and rejects a signature that does not recover _from
  for:
  - evidence-1
  - what
- id: bal-contract
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  is: '465000200000000000000000000'
  says: the contract holds 465,000,200 CENT
  for:
  - evidence-3
- id: total-supply
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: totalSupply()(uint256)
  is: '465000210000000000000000000'
  says: the total supply is 465,000,210 CENT
  for:
  - evidence-3
- id: bal-owner
  call: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1bd539b79f657288ccc48152b77ff02485d583f'
  is: '6000000000000000000'
  says: the owner holds 6 CENT
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch exists only where the signer's own code has run first in the same transaction
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-old
  bytecode: '0xcd8f866ae90cef4c046101a1bc032cebecfaaa42'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: "pays"
  source: "0xcd8f866ae90cef4c046101a1bc032cebecfaaa42"
  file: "CENTTOKEN.sol"
  line: 372
  has: "balanceOf[msg.sender] = balanceOf[msg.sender].add(_fee);"
  says: "the signed fee goes to the owner that sends the call"
  for:
  - what
  - justification
- id: "fee-tx"
  tx: "0x40da457c1fbe81a9f9d5e87f52bc5dae5a57489f7966f3103f99de9afea91b03"
  to: "0xcd8f866ae90cef4c046101a1bc032cebecfaaa42"
  ok: true
  says: "the one signed transfer sent here, with a fee of 1 CENT"
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cd8f866a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CENTTOKEN (verified source, 12,238 bytes, not a proxy, no upgrade, owner EOA 0xa1bd...583f nonce
    449): transferPreSigned, approvePreSigned, increase/decreaseApprovalPreSigned and transferFromPreSigned are
    onlyOwner and recover the holder with ecrecover; transferPreSigned requires the recovery equal _from and pays
    the fee to the submitting owner. A holder whose account takes real code loses those gasless signed paths; an
    EIP-7702 delegation still recovers and direct transfer/approve remain. The owner, not the holder, sends the
    transaction and the functions never call the holder, so the holder''s code cannot run first to vouch: PQ-19
    INFORMATIONAL, impact liveness, unfixed: no-vouch, confirmed (source). Holds 465,000,200 of 465,000,210 CENT
    (unpriced, no ETH); safeguard() false. Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferPreSigned/approvePreSigned and siblings are onlyOwner and recover the holder with ecrecover; the owner sends and never calls the holder, so no vouch; direct transfer/approve remain; holds 465,000,200 CENT unpriced."
  claims: "0eca2e770393f2b03e26b4c005b5b2537b7012d006c4c504a0a5b79f27d79f60"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends the call and is paid the signed fee, so it calls the holder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner sends the call and is paid the signed fee, so by the sender ruling it can call the holder's wallet first: covered."
  claims: "d69338711bedfeda79a1cc20ecd01a0e4ac1e8525d3ea991a405a88da2e3d796"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyowner and fee show the submitting owner is paid the signed fee to msg.sender, so it loses when the signature fails and calls that wallet first: covered"
  claims: "d69338711bedfeda79a1cc20ecd01a0e4ac1e8525d3ea991a405a88da2e3d796"
related: []
---

## What happens

CENT holders can transfer or approve by off-chain ECDSA signature. The owner submits it and is paid the signed fee, so it loses if the signature fails and can call the holder's wallet first, which vouches. Direct calls remain.

## Evidence

- [Verified source](https://etherscan.io/address/0xcd8f866ae90cef4c046101a1bc032cebecfaaa42#code): transferPreSigned recovers the signer with ecrecover and requires it to equal _from; only the owner can submit it.
- [transfer](https://etherscan.io/address/0xcd8f866ae90cef4c046101a1bc032cebecfaaa42#code) and [approve](https://etherscan.io/address/0xcd8f866ae90cef4c046101a1bc032cebecfaaa42#code) act on msg.sender directly, so a holder whose account takes real code keeps both.
- [The contract](https://etherscan.io/address/0xcd8f866ae90cef4c046101a1bc032cebecfaaa42#code) holds 465,000,200 CENT of the 465,000,210 CENT supply; its owner is an EOA with 449 transactions.

## Reviewer notes

### Mechanism

transferPreSigned (CENTTOKEN.sol 350-378) is onlyOwner: it hashes ('transferPreSigned', address(this), _to, _value, _fee, _nonce), recovers with ecrecover and requires from == _from, then moves _value and _fee from _from and pays _fee to msg.sender. approvePreSigned (388-414), increaseApprovalPreSigned (423-449), decreaseApprovalPreSigned (458-488) and transferFromPreSigned (497-525) are onlyOwner too; each recovers the signer and requires it non-zero, then sets its allowance or moves its tokens. The direct transfer (160-163), approve (190-195) and transferFrom (174-180) act on msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so every pre-signed function reverts for a holder with real code. The owner sends the call and is paid the signed fee, so it loses by a failure and can call the holder's wallet first, whose code vouches. The one signed transfer ever sent (XATU) paid 1 CENT; the holder signs the fee, so it could sign 0. At the block safeguard() is false, the contract holds 465,000,200 CENT of 465,000,210 total supply and the owner 6 CENT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: no isValidSignature in CENTTOKEN.sol; selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code.
- Ruled out: a fixed gas amount: ecrecover is called with no gas argument (line 367); the dossier has no replay.
- Ruled out: a signature rechecked later: each recovery runs in the same call that uses it; only the used hash is stored.
- Ruled out: a stored signer key: the recovered address is the holder or spender that signed, not a stored key.
- Ruled out: a lock of funds: direct transfer, approve and transferFrom stay open and safeguard() is false at the block.
- Ruled out: a closed path: the owner 0xa1bd539b79f657288ccc48152b77ff02485d583f is an EOA with 449 transactions and onlyOwner functions are live.
- Ruled out: buy and sell: recover a signer named owner in the call, not the holder acting on its own tokens, and SellTokenAllowed and BuyTokenAllowed are false at the block.
- Ruled out: mintEthToken: onlyOwner, recovers a signer named owner and mints; not a holder shortcut.
- Ruled out: the 2,300-gas ETH transfer: the pre-signed functions move only CENT; the contract holds 0 ETH and the only ETH transfer is in sell, gated by SellTokenAllowed false.
- Ruled out: a copy or proxy: the dossier lists no copies or dependents; the facts log shows no EIP-1967 slot, DELEGATECALL or clone.
- Ruled out: value: value.usd is 0 because CENT is not priced and the contract holds no ETH; it holds 465,000,200 of its own unpriced CENT.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
