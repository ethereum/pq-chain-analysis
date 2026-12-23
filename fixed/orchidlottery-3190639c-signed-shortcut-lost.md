---
id: orchidlottery-3190639c-signed-shortcut-lost
format: 2
title: Orchid lottery signers lose signed tickets once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the signer can still pay recipients directly with
  give.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3190639cd79936b82385856ef6637c588aae392f'
  name: OrchidLottery
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0x3190639cd79936b82385856ef6637c588aae392f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell ticket signers to pay recipients through give, or use a fresh signer key with push, before their account
  takes real code.
evidence_level: source
checks:
- id: team
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 2
  has: The Orchid Authors
  says: the verified source is copyright The Orchid Authors
  for:
  - project
- id: win
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 230
  has: require(uint128(uint256(keccak256(abi.encode(reveal, nonce)))) <= ratio);
  says: grab requires the ticket to win the ratio check
  for:
  - what
- id: commit
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 229
  has: require(keccak256(abi.encode(reveal)) == commit);
  says: grab requires the reveal to match the commit
  for:
  - notes
- id: ticket
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  lines:
  - 233
  - 234
  has: assembly { ticket := chainid() } ticket = keccak256(abi.encode(commit, issued, nonce, address(this), ticket,
    amount, ratio, start, range, funder, recipient, receipt));
  says: grab hashes the ticket with the chain id and this address
  for:
  - notes
- id: ecdsa
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 235
  has: address signer = ecrecover(keccak256(
  says: grab recovers the ticket's signer with ecrecover over the eth-signed ticket hash
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 236
  has: require(signer != address(0));
  says: a recovery that returns no address makes grab revert
  for:
  - evidence-1
  - justification
  - what
- id: pays
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 262
  has: take(funder, signer, recipient, amount, receipt);
  says: grab pays from the pot of the funder and the recovered signer
  for:
  - evidence-1
  - what
- id: pot
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 185
  has: Pot storage pot = find(funder, signer);
  says: take reads the pot of the funder and the signer
  for:
  - evidence-1
  - evidence-2
  - what
- id: pay
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 209
  has: require(token_.transfer(recipient, amount));
  says: take transfers the pot's tokens to the recipient
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: give
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  lines:
  - 265
  - 268
  has: address signer = msg.sender; take(funder, signer, recipient, amount, receipt);
  says: give calls take with the caller as the signer, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull-wait
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  lines:
  - 292
  - 293
  has: if (escrow != 0) require(pot.unlock_ - 1 < block.timestamp);
  says: pull waits for the unlock time only when it takes escrow
  for:
  - notes
- id: pull-pay
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 301
  has: require(token_.transfer(target, total));
  says: pull transfers the requested amount and escrow to the target
  for:
  - notes
- id: push-funder
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 128
  has: address funder = msg.sender;
  says: push sets the funder to the caller
  for:
  - action
  - whose
- id: push-token
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  line: 138
  has: require(token_.transferFrom(funder, address(this), total));
  says: push takes the tokens from the funder
  for:
  - action
  - whose
- id: grab-public
  source: '0x3190639cd79936b82385856ef6637c588aae392f'
  file: lottery.sol
  lines:
  - 220
  - 228
  has: ) public {
  says: grab is public
  for:
  - notes
- id: no-1271
  bytecode: '0x3190639cd79936b82385856ef6637c588aae392f'
  has: 1626ba7e
  absent: true
  says: the deployed bytecode has no ERC-1271 selector
  for:
  - notes
- id: all-gas
  bytecode: '0x3190639cd79936b82385856ef6637c588aae392f'
  has: 6020604051602081039080840390855afa
  says: the recovery STATICCALL is given all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: no-proxy
  storage: '0x3190639cd79936b82385856ef6637c588aae392f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: token
  call: '0x3190639cd79936b82385856ef6637c588aae392f'
  fn: what()(address)
  is: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  says: the lottery's pots use the token at 0xff9978b7b309021d39a76f52be377f2b95d72394
  for:
  - evidence-3
- id: token-name
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: name()(string)
  is: TestToken
  says: the token is named TestToken
  for:
  - evidence-3
- id: token-symbol
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: symbol()(string)
  is: OTT
  says: the token's symbol is OTT
  for:
  - evidence-3
- id: balance
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3190639cd79936b82385856ef6637c588aae392f'
  is: '9999218750000000000'
  says: the lottery holds 9.99921875 OTT at the block
  for:
  - evidence-3
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless it vouches, and an EIP-7702
    delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3190639c, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: Orchid lottery (verified source) is not PQ-15: grab recovers the ticket signer in the same
    call that pays the recipient, and the signer can already empty the pot to itself with give (the funder can pull
    it), so nothing another party relied on is lost by migrating. A signer whose account takes real code loses the
    signed ticket path, but give keeps the payment open; PQ-19 signed-shortcut-lost, migration notice, INFORMATIONAL.
    The lottery holds 9.999 TestToken (OTT), an unpriced token, so value.usd is 0. Fix: keep the EIP-7702 delegation,
    or pay with give before taking real code. Refuter agreed; confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grab recovers the ticket signer with ecrecover and reverts on a zero result, while give pays the same pot directly as msg.sender; the signed path is live and the direct path remains, so the PQ-19 migration notice holds."
  claims: "9a29cc3e5a2bd4693984622c137310acac5e841d2e85c3c90388ab35125a6f15"
related: []
---

## What happens

This Orchid lottery pays a recipient from a funder's pot for a winning ticket signed with ECDSA by the pot's signer. If the signer's account takes real code, its tickets stop paying; an EIP-7702 delegation still recovers. The signer can still pay recipients from the pot by calling give.

## Evidence

- [grab](https://etherscan.io/address/0x3190639cd79936b82385856ef6637c588aae392f#code) recovers the ticket's signer with ecrecover, requires a non-zero result and pays from that signer's pot.
- [give](https://etherscan.io/address/0x3190639cd79936b82385856ef6637c588aae392f#code) lets the signer, as the caller, pay a recipient from its pot with no signature.
- At the block the [lottery](https://etherscan.io/address/0x3190639cd79936b82385856ef6637c588aae392f#code) holds 9.99921875 OTT (TestToken), the token its pots use.

## Reviewer notes

### Mechanism

grab (lottery.sol lines 220-263) checks the reveal and win ratio (lines 229-230), hashes the ticket with the chain id and this address (lines 233-234), recovers the signer with ecrecover (line 235) and requires a non-zero result (line 236). It calls take(funder, signer, recipient, amount, receipt) (lines 238-262). take (lines 184-216) reads lotteries_[funder].pots_[signer] (line 185), debits pot.amount_ (clearing escrow_ if amount exceeds it, lines 187-198) and transfers the token to the recipient (line 209). give (lines 265-268) calls the same take with signer = msg.sender, so the signer pays a recipient directly with no signature. pull (lines 285-302) lets the funder withdraw amount_ at once; only escrow waits for the unlock time (lines 292-293). push (lines 127-139) funds a pot from the funder's tokens (line 138). Under EIP-8151 ecrecover returns no address when the signer's account has real code (an EIP-7702 delegation still recovers), so grab reverts at line 236 and the ticket path stops; the signer can still pay through give. The signer can already empty pot.amount_ with give and the funder can pull amount_ at once, so a ticket holder relied on nothing they could not already take back: a migration notice. The amended EIP-8151 lets a signer's account with real code vouch in the redeeming transaction; give was never lost. grab is public (line 228); the deployed bytecode has no ERC-1271 selector, gives the recovery all gas, and the EIP-1967 implementation slot is empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not a signature another party relied on that is checked again later (PQ-15): the signer can already empty pot.amount_ to itself with give (lines 265-268) and the funder can pull amount_ at once (lines 285-302; only escrow waits for the unlock time), so a ticket holder relied on nothing the signer or funder could not already take back without migrating; migrating adds nothing.
- Ruled out: An ERC-1271 path for a signer with real code: the deployed bytecode has no ERC-1271 selector 0x1626ba7e.
- Ruled out: A fixed gas amount: the recovery STATICCALL forwards all remaining gas (GAS then STATICCALL); the source calls ecrecover directly with no gas cap.
- Ruled out: An upgrade or owner path: the EIP-1967 implementation slot is empty; the header facts read upgradeable no and an empty admin.
- Ruled out: This address is in use: it holds the pot token at the block and grab is public.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
