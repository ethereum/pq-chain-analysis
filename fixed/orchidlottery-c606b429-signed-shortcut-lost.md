---
id: orchidlottery-c606b429-signed-shortcut-lost
format: 2
title: Orchid lottery tickets stop paying once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a ticket signer's account takes real code (an EIP-7702 delegation still works); give
  still pays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  name: OrchidLottery
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0xc606b429f93dd85594f36b07141f995cd5f60014#code
  copies: 2
  family: d8e299316c6189e883fd45c7fec6187f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell ticket signers that once their account takes real code, signed tickets stop paying and they pay recipients
  by calling give.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  line: 229
  has: address signer = ecrecover(
  says: grab recovers the ticket's signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  line: 230
  has: require(signer != address(0));
  says: a recovery that returns no address makes grab revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: take
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  line: 256
  has: take(funder, signer, recipient, amount, ratio, receipt);
  says: grab pays the ticket from the pot of the funder and the recovered signer
  for:
  - evidence-1
  - what
- id: pay
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  lines:
  - 184
  - 207
  has: require(token_.transfer(recipient, amount));
  says: take debits the pot and transfers the tokens to the recipient
  for:
  - what
- id: give
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  lines:
  - 259
  - 262
  has: address signer = msg.sender;
  says: give pays from the caller's own pot to any recipient, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: push
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  lines:
  - 127
  - 138
  has: require(token_.transferFrom(funder, address(this), total));
  says: any caller funds its own pot for a signer it names, so the pots hold users' tokens
  for:
  - whose
- id: token
  call: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  fn: what()(address)
  is: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  says: the lottery's pots use this token
  for:
  - evidence-3
- id: token-name
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: name()(string)
  is: TestToken
  says: the token is named TestToken
  for:
  - evidence-3
- id: balance
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc606b429f93dd85594f36b07141f995cd5f60014'
  is: '19999218750000000000'
  says: the lottery holds 19.99921875 of the token
  for:
  - evidence-3
- id: all-gas
  bytecode: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  has: 6020604051602081039080840390855afa
  says: the recovery's STATICCALL is given all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: pull
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  lines:
  - 286
  - 287
  has: require(pot.unlock_ - 1 < block.timestamp);
  says: pull waits for the unlock time only when it takes escrow; the amount comes out at once
  for:
  - notes
- id: team
  source: '0xc606b429f93dd85594f36b07141f995cd5f60014'
  file: lottery.sol
  line: 2
  has: The Orchid Authors
  says: the source is copyright the Orchid authors
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-c606b429, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Orchid OrchidLottery (another deployment; it holds about 20 OTT, an unpriced test token): grab pays
    a recipient on a ticket whose signer comes from ecrecover, with no ERC-1271 path. Not PQ-15: the signer can
    already move the pot''s amount to any address, itself included, at once with give (lottery.sol 259-262); only
    the escrow waits for warn. Moved from PQ-15 CRITICAL to PQ-19 signed-shortcut-lost, INFORMATIONAL. Project slug
    orchid from the copyright header of the verified source. The refuter agreed with every part.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grab recovers the signer by ecrecover and requires non-zero (lottery.sol:229-230); give (259-262) pays from msg.sender's pot directly; node checks of token and balance hold"
  claims: "0db6c6a34cc32e594f3bc46301baa4f7039bb5aeb81c7696bf9b76d4898787c4"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 2 of lottery.sol in the verified source reads \"Copyright (C) 2017-2019  The Orchid Authors\"."
  claims: "2c1d0a1e522fc530b3bc547cf280227d606a05f3187fe4849aadfb83a9ea085e"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: orchid: lottery.sol:2 reads \"The Orchid Authors\"; all 12 checks and the header facts hold on the node"
  claims: "e292157e4d45d0e8bd65c10739b0915e0595dd16800db0b492945f74fbbb1cb1"
related: []
---

## What happens

This Orchid lottery pays a recipient from a funder's pot when it redeems a winning ticket signed with ECDSA by the pot's signer key. If that signer's account takes real code, its tickets stop paying; the signer still pays recipients by calling give directly.

## Evidence

- [grab](https://etherscan.io/address/0xc606b429f93dd85594f36b07141f995cd5f60014#code) recovers the ticket's signer with ecrecover, rejects a zero result and pays from that signer's pot.
- [give](https://etherscan.io/address/0xc606b429f93dd85594f36b07141f995cd5f60014#code) lets the signer, as caller, pay any recipient from its pot with no signature.
- At the block the [lottery](https://etherscan.io/address/0xc606b429f93dd85594f36b07141f995cd5f60014#code) holds 19.99921875 of a token named TestToken (OTT), the token its pots use.

## Reviewer notes

### Mechanism

grab (lottery.sol, lines 212-257) hashes the ticket, recovers the signer with ecrecover (line 229) and requires a non-zero result (line 230); the compiler zeroes the output word before the call, so an empty answer from the precompile gives zero and grab reverts. It then pays the ticket from the pot of (funder, recovered signer) through take (lines 184-208). give (lines 259-262) runs the same take with msg.sender as the signer, so the signer, whatever code its account holds, pays a recipient directly. A recipient holding tickets relies on that pot, but the signer can already empty it without migrating: give to its own address takes the whole amount at once, and the funder's pull (lines 279-296) withdraws the amount with no waiting (only the escrow waits for warn and one day).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a rated voided-by-migration finding (the row's old claim): the signer can already take back what a ticket holder relies on, by give to its own address (lines 259-262), and the funder by pull of the amount with no unlock (lines 279-296), so migrating adds nothing.
- Ruled out: an ERC-1271 path for a signer with real code: grab has none (lines 229-230).
- Ruled out: a fixed gas amount: the recovery call passes all remaining gas (GAS then STATICCALL in the runtime code).
- Ruled out: an implementation behind proxies: the address is no proxy target by itself; it was deployed with its token in the constructor and holds tokens of its own.
- Team: line 2 of lottery.sol in the verified source reads "Copyright (C) 2017-2019  The Orchid Authors".

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
