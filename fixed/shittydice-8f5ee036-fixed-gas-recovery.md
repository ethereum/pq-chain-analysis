---
id: shittydice-8f5ee036-fixed-gas-recovery
format: 2
title: ShittyDice's fixed 3,000-gas proof check stops every roll from settling for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no setting that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  name: ShittyDice
  code: verified
  code_url: https://etherscan.io/address/0x8f5ee036492342f8f83fdcf9093745c01a1603f2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
value:
  usd: 14
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From the owner account, empty the house with adminwithdrawal so Roll refuses stakes; move the game to code
  giving ecrecover all gas.
evidence_level: source
checks:
- id: gas
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: provableAPI_0.5.sol
  line: 1286
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: provableAPI_0.5.sol
  line: 1152
  has: if (address(uint160(uint256(keccak256(_pubkey)))) == signer) {
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: provableAPI_0.5.sol
  line: 1183
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same recovery call
  for:
  - notes
- id: stake
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: shittydice_new.sol
  lines:
  - 111
  - 112
  has: balance[address(this)] = balance[address(this)].add(amount);
  says: Roll moves the stake from the player's credit to the house before the query
  for:
  - evidence-2
  - what
- id: cb
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: shittydice_new.sol
  lines:
  - 192
  - 200
  has: provable_randomDS_proofVerify__returnCode(
  says: the callback checks the Provable sender and the Ledger proof
  for:
  - what
- id: settle
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: shittydice_new.sol
  lines:
  - 204
  - 215
  has: balance[addr] = balance[addr].add(tmp);
  says: only a passed proof settles a roll and credits a win; a failed one does nothing
  for:
  - evidence-2
  - what
- id: setproof
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: shittydice_new.sol
  line: 68
  has: provable_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: housereq
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: shittydice_new.sol
  line: 105
  has: require(balance[address(this)] >= amount * 4);
  says: Roll needs a house balance of four times the stake
  for:
  - action
- id: wdsrc
  source: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  file: shittydice_new.sol
  lines:
  - 135
  - 138
  has: SHIT.transfer(msg.sender, amount);
  says: players withdraw their own credit without a signature
  for:
  - whose
- id: no-proxy
  storage: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  call: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  fn: owner()(address)
  is: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
  is: 183
  says: the owner has sent transactions
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  is: '7988353811659500'
  says: about 0.008 ETH held at the block
  for:
  - evidence-3
  - whose
- id: clear-owner
  call: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  fn: clearETH()()
  from: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
  is: ''
  says: the owner can take the ETH with clearETH
  for:
  - evidence-3
  - whose
- id: clear-plain
  call: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  fn: clearETH()()
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - evidence-3
  - whose
- id: shitbal
  call: '0xaa7fb1c8ce6f18d4fd4aabb61a2193d4d441c54f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  is: '17117017309575817'
  says: SHIT tokens held at the block
  for:
  - evidence-3
  - whose
- id: house
  call: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  fn: viewbal(address)(uint256)
  args:
  - '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  is: '11209157059575817'
  says: the house's booked share of them; the rest is players' credit
  for:
  - evidence-3
  - whose
- id: hw-owner
  call: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  fn: adminwithdrawal(address,uint256)()
  args:
  - '0xaa7fb1c8ce6f18d4fd4aabb61a2193d4d441c54f'
  - '11209157059575817'
  from: '0x57874469355598002c59ea87ed6ae3ae5bbf4ee1'
  is: ''
  says: the owner can withdraw the whole house balance
  for:
  - action
- id: hw-plain
  call: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  fn: adminwithdrawal(address,uint256)()
  args:
  - '0xaa7fb1c8ce6f18d4fd4aabb61a2193d4d441c54f'
  - '11209157059575817'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - action
- id: cbtx
  tx: '0x0fbc89f9c65a615ade711efba35c7de2c3996b32a6807dbf15e7c82a8005e48a'
  to: '0x8f5ee036492342f8f83fdcf9093745c01a1603f2'
  ok: true
  says: a proof callback (0x38bbfa50) to this contract, sent by 0x00004242181ac91013ba0201202f623f7240e8c5
  for:
  - what
- id: s3unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: '0x0000000000000000000000000000000000000000'
  says: the sender that answered this game is not a registered callback address at the block
  for:
  - what
- id: s3nonce
  nonce: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: 2778
  says: that sender's transaction count at the block
  for:
  - what
- id: s3nonce13m
  nonce: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: 2778
  at: 13000000
  says: unchanged since block 13,000,000 (2021-08-10)
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-8f5ee036, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: ShittyDice: the proof recovers with a fixed 3,000 gas, no update path; Roll moves the stake to
    the house before the query and a failed proof settles nothing; its callbacks came from Provable''s third sender,
    unregistered and silent since 2021; whose mixed (the owner''s ETH via clearETH; house SHIT plus players'' credit,
    which players withdraw themselves). Whether any roll is still unanswered stays a question (the logs span 1.13M
    blocks). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
related: []
---

## What happens

ShittyDice settles token rolls in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 no roll settles and each stake stays with the house. The callback sender that answered it, silent since 2021, is not registered today; Provable's admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x8f5ee036492342f8f83fdcf9093745c01a1603f2#code) calls the precompile with a fixed 3,000 gas.
- [Roll and __callback](https://etherscan.io/address/0x8f5ee036492342f8f83fdcf9093745c01a1603f2#code) move the stake to the house first; only a passed Ledger proof settles the roll.
- [The contract](https://etherscan.io/address/0x8f5ee036492342f8f83fdcf9093745c01a1603f2#code) holds 0.008 ETH the owner alone takes with clearETH, and SHIT tokens: house balance and players' credit.

## Reviewer notes

### Mechanism

Players deposit SHIT tokens as credit. Roll (no pause) checks the house holds four times the stake, moves the stake from the player's credit to the house (lines 111-112) and sends a Provable randomDS query. __callback (lines 185-222) checks the Provable sender, then provable_randomDS_proofVerify__returnCode. Every Ledger proof signature goes through verifySig (line 1152 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1286, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and the callback does nothing: the roll never settles, no win is credited, and the stake stays in the house balance. The proof type is set only in the constructor (line 68); setprovablegasprice and setgasforcallback change only price and callback gas; no proxy. The owner, an account with no code that has sent transactions, takes the ETH with clearETH and the house tokens with adminwithdrawal; players withdraw their credit themselves. The path is dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and no function changes the proof type.
- Ruled out: locked funds: the owner can withdraw the ETH (clearETH, simulated) and the house tokens (adminwithdrawal, simulated); players withdraw their own credit with withdrawal, without a signature.
- Ruled out: the two known Provable senders as this game's answerer: its callback came from a third sender, 0x00004242181ac91013ba0201202f623f7240e8c5, unregistered and silent since block 13,000,000.
- Ruled out: the fixed Ledger key as its own issue: it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- Unsettled rolls: does any playerRoll event of 0x8f5ee036492342f8f83fdcf9093745c01a1603f2 lack a later rolloutcome event with the same queryId? Such a stake already sits in the house balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
