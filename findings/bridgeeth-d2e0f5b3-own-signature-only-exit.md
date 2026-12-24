---
id: bridgeeth-d2e0f5b3-own-signature-only-exit
format: 2
title: BridgeEth cannot credit bridged tokens to users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the admin sends mint and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11faf4470d0294c263ec695e23fdc469046393d4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Credit each user's pending bridged amounts with mint before that user's account takes real code.
evidence_level: source
checks:
- id: gate
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: require(msg.sender == admin, "only admin");
  says: mint can be sent only by the admin
  line: 140
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: require(recoverSigner(message, signature) == to , 'wrong signature');
  says: mint reverts unless the signature recovers to the user it credits
  line: 142
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: return ecrecover(message, v, r, s);
  says: the signer comes from the ecrecover precompile alone; no contract signer is asked
  line: 176
  for:
  - evidence-1
  - justification
  - what
- id: credit
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: accounts[to] += amount;
  says: mint adds the amount to that user's balance, the one line that raises a balance
  line: 146
  for:
  - action
  - what
- id: withdraw
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: uint256 amount = accounts[msg.sender];
  says: withdraw pays the caller its credited balance and takes no signature
  lines:
  - 118
  - 131
  for:
  - evidence-3
- id: need-credit
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: require(accounts[msg.sender] > 0, "invalid amount");
  says: a user with no credit cannot withdraw
  line: 119
  for:
  - what
- id: sweep
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: bool succ = token.transfer(msg.sender, amount);
  says: the admin can take the whole token balance to itself without a user signature
  lines:
  - 202
  - 207
  for:
  - evidence-3
- id: set-admin
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  has: admin = _admin;
  says: the admin can hand its role to another address
  lines:
  - 66
  - 69
  for:
  - notes
- id: admin-now
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  fn: admin()(address)
  is: '0x11faf4470d0294c263ec695e23fdc469046393d4'
  says: the admin at the block
  for:
  - action
  - what
- id: admin-eoa
  code: '0x11faf4470d0294c263ec695e23fdc469046393d4'
  is: empty
  says: the admin is an account without code, so it can send transactions
  for:
  - what
- id: token-now
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  fn: token()(address)
  is: '0x309c1b3282c49e4dc6796644417f8c76b7c8233c'
  says: the token the bridge pays out
  for:
  - what
- id: token-name
  call: '0x309c1b3282c49e4dc6796644417f8c76b7c8233c'
  fn: symbol()(string)
  is: F11
  says: that token is F11
  for:
  - evidence-3
  - what
- id: held
  call: '0x309c1b3282c49e4dc6796644417f8c76b7c8233c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  is: '24046586731569540077787334732694'
  says: the bridge holds about 24.05 trillion F11 (18 decimals)
  for:
  - evidence-3
- id: open-admin
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  data: '0x731133e9000000000000000000000000f29b8277ec247a899b2056f307534ea70b4c74100000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004189286a37c167688fef0979e9e3e3cdae2361033c1c1f167a7716cbaeb27722f03d960debff9431fdc51736ef7c24ae0bd658925b8eca63f114b94aae35404a801b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x11faf4470d0294c263ec695e23fdc469046393d4'
  is: 0x
  says: 'at the block, a credit for a throwaway test account that signed it passes when the admin sends it: the
    path is open'
  for:
  - action
  - what
- id: open-user
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  data: '0x731133e9000000000000000000000000f29b8277ec247a899b2056f307534ea70b4c74100000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004189286a37c167688fef0979e9e3e3cdae2361033c1c1f167a7716cbaeb27722f03d960debff9431fdc51736ef7c24ae0bd658925b8eca63f114b94aae35404a801b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf29b8277ec247a899b2056f307534ea70b4c7410'
  reverts_with: only admin
  says: the same credit reverts when the signer sends it itself
  for:
  - justification
  - what
- id: real-tx
  tx: '0x42d48e6df65bdd138b0d4ad2c66cc75550b96526a563c6eae744af204ae6c45c'
  to: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  ok: true
  says: a real credit
  for:
  - evidence-2
- id: real-admin
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  data: '0x731133e900000000000000000000000052e55ce4734fadd3a17a25ebb4fa4799e4996009000000000000000000000000000000000000014dcf08812306c56094b06400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000412fd32deb0f7f6c1de9da6391cfa27d5f6384f3916a9de389f18ef7eb09f51dfc3e08b1c179373da32328657976ad821a15f07ba772b7a08d08a09fc4627e88ec1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x11faf4470d0294c263ec695e23fdc469046393d4'
  at: 14357800
  is: 0x
  says: the call of that transaction, one block earlier, passes from the admin
  for:
  - evidence-2
- id: real-user
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  data: '0x731133e900000000000000000000000052e55ce4734fadd3a17a25ebb4fa4799e4996009000000000000000000000000000000000000014dcf08812306c56094b06400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000412fd32deb0f7f6c1de9da6391cfa27d5f6384f3916a9de389f18ef7eb09f51dfc3e08b1c179373da32328657976ad821a15f07ba772b7a08d08a09fc4627e88ec1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x52e55ce4734fadd3a17a25ebb4fa4799e4996009'
  at: 14357800
  reverts_with: only admin
  says: the same call reverts when the credited user sends it
  for:
  - evidence-2
- id: real-withdraw
  tx: '0x397a95cec8fd607271d5d57cce45a5e047ba9c86cbb376f59a1224f4409f915d'
  to: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  ok: true
  says: that user then withdrew with a direct call
  for:
  - notes
- id: user-now
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  fn: accounts(address)(uint256)
  args:
  - '0x52e55ce4734fadd3a17a25ebb4fa4799e4996009'
  is: '0'
  says: that user has no credit left at the block
  for:
  - notes
- id: mint-pay
  source: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  file: BridgeEth.sol
  line: 146
  has: accounts[to] += amount;
  says: mint credits only the user and pays the admin nothing
  for:
  - what
  - justification

- id: fee-wallet
  call: '0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14'
  fn: feeWallet()(address)
  is: '0xcae28d03f6042e57b79790840890b53afdab825a'
  says: withdraw fees go to feeWallet 0xcae2..., not the admin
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
- who: r-d2e0f5b3, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeEth, the Ethereum side of the F11 token bridge: the user signs, only the admin sends mint,
    which recovers the signature and credits the user; the user withdraws a credit by its own call. A user whose
    account takes real code gets no new credit. PQ-16, INFORMATIONAL, unfixed: no-vouch (15:00 interim); the census
    said third-party. whose is empty: the 24.05 trillion F11 it holds has no price, and the source does not separate
    users'' deposits from the team''s tokens. The refuter agreed; the reader then set impact from funds-locked to
    liveness, as on the same code at 0xe9c6e84b: the admin can credit another account of the user, or pay by hand.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. BridgeEth, the Ethereum side of the F11 token bridge: the user signs, only the admin sends mint, which recovers the signature and credits the user; the"
  claims: "0da1e87d811f36425fb7280267ad092f17b694cf475d86ab0190421af6a5fe87"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the admin sends mint; mint credits only the user and withdraw fees go to feeWallet 0xcae2, not the admin, so the admin is a set party that earns nothing and no-vouch stays"
  claims: "541dbccf1cb54c67e52e59f8494da83d1eef810b408b7d8d52c730216408f29d"
related: []
---

## What happens

BridgeEth credits bridged F11 tokens to a user only when its admin submits that user's own ECDSA signature. The admin is a set party and earns nothing by mint. A user with real code cannot vouch in the admin's call, so the credit fails; credits are open today.

## Evidence

- [mint](https://etherscan.io/address/0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14#code) accepts only the admin as sender and reverts unless the signature recovers to the user it credits.
- The admin sent this [real credit](https://etherscan.io/tx/0x42d48e6df65bdd138b0d4ad2c66cc75550b96526a563c6eae744af204ae6c45c); the same call reverts when the credited user sends it.
- The [contract](https://etherscan.io/address/0xd2e0f5b373fca57b6b9ebaa4227e03e2a5cced14#code) holds about 24 trillion F11. Credited amounts leave by a direct withdraw; the admin can also take the whole balance.

## Reviewer notes

### Mechanism

mint (134-156) requires msg.sender to be admin (140), recovers the signer of (to, amount, nonce) with ecrecover (141-142, 165-177) and requires it to equal to. It then marks the nonce and adds the amount to accounts[to] (143-146), the only line that raises a balance. withdraw (118-132) pays the caller its credited balance, less a fee, with no signature. With real code at the user's account the recovery is empty and mint reverts. The user signs and loses; the admin sends. The admin is a set party that earns nothing by mint: mint credits only the user (check mint-pay) and withdraw fees go to feeWallet, a different address (check fee-wallet). The admin loses nothing if the check fails, so the user cannot count on a vouch and no-vouch stays under the owner's sender ruling. State: no pause, cap or window guards mint; the admin is a live account without code, and a signed test credit passes from it at the block. Partial ways round, all in the admin's hands: name another account of the user that signs for itself; take the tokens with emergencyWithdrawTokens (202-207) and pay by hand; hand the admin role (66-69) to a contract that calls the user's wallet first. None is a right of the user. Amounts already credited are not affected. Impact is liveness for that reason.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call by the user: the same credit reverts with 'only admin' from the signer, at the block and for the real credit.
- Ruled out: an ERC-1271 path or a code-size branch: none in the source (134-200).
- Ruled out: a stored signer key (the rotate or fixed-signer issues): the recovered address is compared with the user named in the call (142).
- Ruled out: third-party as the reason: the user who signs is the one who loses, not someone else.
- Ruled out: a signature relied on by another party and checked later: the admin holds the signature, but the signer bears the loss.
- Ruled out: a lock on credited balances: withdraw needs no signature (118-132), and the user of the real credit withdrew by a direct call.
- Ruled out: deposit: it takes a signature but only emits it (87-105), so nothing there is recovered on this chain.
- Ruled out: a gas fault: the recovery is a plain Solidity ecrecover, which forwards all remaining gas.
- Ruled out: whose money the F11 is: the source does not separate users' deposits from tokens the team put in, so it is left empty. F11 has no price in the tool, hence $0.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the admin sends mint and earns nothing; stays no-vouch.
