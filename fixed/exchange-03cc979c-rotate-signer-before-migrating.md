---
id: exchange-03cc979c-rotate-signer-before-migrating
format: 2
title: Options exchange's fee rebate signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's key moves to real code; the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x03cc979c46b030c4abd7d4063cd075cb38cd0919#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5baa39204292f844fd6d76b2c199611446687906'
value:
  usd: 24289
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move ownership to a new key with setOwner before the owner's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  file: Exchange.sol
  line: 774
  has: address signer = ecrecover(h, v, r, s);
  says: the rebate voucher's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: isauth
  source: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  file: Exchange.sol
  line: 776
  has: require(isAuthorized(signer, msg.sig));
  says: the recovered signer must be the owner or allowed by the authority
  for:
  - evidence-1
  - justification
  - what
- id: setowner
  source: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  file: Exchange.sol
  lines:
  - 69
  - 74
  has: owner = owner_;
  says: an authorised caller can replace the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  fn: owner()(address)
  is: '0x5baa39204292f844fd6d76b2c199611446687906'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x5baa39204292f844fd6d76b2c199611446687906'
  is: 183
  says: the owner is an account that has sent 183 transactions
  for:
  - action
- id: deposit
  source: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  file: Exchange.sol
  lines:
  - 154
  - 156
  has: _addEth(msg.value, msg.sender);
  says: ETH deposits are credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  file: Exchange.sol
  lines:
  - 165
  - 169
  has: _subEth(amount, msg.sender);
  says: ETH leaves only from the caller's own balance
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  is: 13460000000000000000
  says: the exchange holds 13.46 ETH
  for:
  - whose
- id: fees
  call: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  fn: feesCollected()(uint256)
  is: 320960000000000000000
  says: fees collected at the block
  for:
  - what
- id: fees-old
  call: '0x03cc979c46b030c4abd7d4063cd075cb38cd0919'
  fn: feesCollected()(uint256)
  is: 320960000000000000000
  at: 7000000
  says: the same fees collected at block 7,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-03cc979c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An options Exchange (verified): fee rebates are credited to a caller on a voucher that ECDSA
    recovers to the owner or a key its authority contract allows (both ecrecover sites forward all gas, no ERC-1271);
    setOwner (auth) hands the role to a new key, and the owner is live (nonce 183, no code). A signer that takes
    real code stops vouchers: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL; not PQ-15,
    since the owner can void unclaimed vouchers by rotating first. Dormant: the fee counter has not moved since
    block 7,000,000 (2019); the 13.46 ETH of user deposits leaves without a signature. Signed maker orders (_getMaker)
    may be a separate issue, not covered here. The refuter agreed. Read by the reader; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimFeeRebate (Exchange.sol:771-781) requires isAuthorized(ecrecover signer); only it credits feeRebates; setOwner (69-74) lets the EOA owner rotate"
  claims: "c50a49db8afea134413d400b0548626053826f9727800c731303feaf4a33a990"
related: []
---

## What happens

This options exchange credits fee rebates to a caller on a voucher signed with ECDSA by the owner or a key its authority allows. If that key's account takes real code, vouchers stop working; an EIP-7702 delegation keeps working. Its fee counter has not moved since block 7,000,000 (2019).

## Evidence

- [claimFeeRebate](https://etherscan.io/address/0x03cc979c46b030c4abd7d4063cd075cb38cd0919#code) recovers the voucher's signer and requires it to be authorised.
- [setOwner](https://etherscan.io/address/0x03cc979c46b030c4abd7d4063cd075cb38cd0919#code) lets the owner hand the role to another address.

## Reviewer notes

### Mechanism

claimFeeRebate (lines 771-781) hashes amount, nonce and msg.sender, recovers the signer with ecrecover and requires isAuthorized(signer, msg.sig): true for the contract itself, the owner, or an address the authority contract allows (lines 90-100). It then adds up to 1000 rebate units to the caller. setOwner and setAuthority (lines 69-83) are auth-gated, so the owner (an EOA with nonce 183 at the block) can move the role. Users' ETH and DAI deposits leave by withdraw/withdrawDai on the caller's own balance, with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: isAuthorized compares the recovered address only, no contract signature path (lines 90-100, 771-781).
- Ruled out: direct path for the same act: no function credits feeRebates to a user without the voucher (only line 778 adds to it).
- Ruled out: users' funds: withdraw (line 165) and withdrawDai (line 172) need no signature; withdraw pays ETH by transfer to an address the user picks.
- Ruled out: maker orders (_getMaker, lines 807-809) recover the order maker; that signed order path is a separate issue, not this card's.
- Ruled out: the authority 0x9f7804cee67f293f29b7ecb40f6ea2c470e271db has code; canCall for recovered signer 0x2921bb36b33d92acb6987a3def013bd1ca9d1d9f on claimFeeRebate returns false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
