---
id: contract-cadc52b6-signature-rechecked
format: 2
title: Channel parties can void newer co-signed balances by taking real code
status: confirmed
severity: CRITICAL
justification: "No update path: a party can update an old co-signed balance, and the answer needs that party's signature."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xcadc52b663ef148725ca8b5955d7dc2ef5a72121"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0b14024f6d85dc7e320e98ebf3fe7bff163c769d237029113332bad31e8da38e.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Parties should settle channels with the latest co-signed balances before EIP-8151 activates."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  has: 65206d75737420626520313330206279746573202874776f60448201526b207369676e6174757265732960a01b6064820152608401610167565b5f610fdd602082888a611496565b610fe6916114bd565b90505f610ff760406020898b611496565b611000916114bd565b90505f88886040818110611016576110166114da565b604080515f808252602082018084528a9052949092013560f81c908201819052606082018790526080820186905293506001915060a0016020604051602081039080840390855afa
  says: the runtime recovers both agents' signatures with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: open
  selector: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  fn: openChannel(address,uint256,uint256,uint256)
  says: a party opens a channel with a deposit
  for:
  - what
  - notes
- id: update
  bytecode: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  has: 63414c8f3d
  says: the balance-update entry point is present
  for:
  - what
  - evidence-1
- id: verify
  bytecode: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  has: 6379eef5e4
  says: the co-signature check entry point is present
  for:
  - what
  - notes
- id: settle
  selector: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  fn: settleChannel(bytes32)
  says: after the challenge period the stored balances are paid
  for:
  - what
  - justification
- id: get
  selector: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  fn: getChannel(bytes32)
  says: the channel state can be read
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  is: '0'
  says: the contract holds no ETH
  for:
  - evidence-2
  - whose
- id: no-upgrade
  selector: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: no-owner
  selector: '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - admin
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
  - action
- id: eth-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcadc52b663ef148725ca8b5955d7dc2ef5a72121'
  at: 26670000
  is: '0'
  says: the contract's ETH at block 26,670,000
  for:
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Balance update 0x414c8f3d needs both agents' signatures and a higher nonce, so the answer to a party's old state needs that party's signature; no owner or upgrade; CRITICAL per lead."
  claims: "f0ffa3f7c18e5fe1522d480fd904fabe488e2f9419a44c78f81890c6174583f9"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth-now reads 0 ETH and the decompiled code takes deposits only as msg.value and pays only ETH; update 0x414c8f3d needs both agents' signatures and a higher nonce"
  claims: "10d68de5e6ebc4fd7f620c1e485edffaa38a10a633c76bdcb585fd32e1c5f6e1"
related: []
---

## What happens

A two-party channel records balances signed by both agents. A party can put an old co-signed balance with a higher nonce on chain in its own call; only a still higher balance signed by both replaces it. If that party takes real code, the answer fails and the old balance settles.

## Evidence

- [The balance update](code/0b14024f6d85dc7e320e98ebf3fe7bff163c769d237029113332bad31e8da38e.sol) requires both agents' signatures and a higher nonce; settleChannel pays the stored balances after the challenge period.
- [The contract](https://etherscan.io/address/0xcadc52b663ef148725ca8b5955d7dc2ef5a72121) holds no ETH and has no owner or upgrade.

## Reviewer notes

### Mechanism

openChannel (0xf36bdb49) creates a channel for two agents and a challenge period. The balance update (0x414c8f3d) requires a nonce above the stored one and signatures from both agents, then stores the new balances; settleChannel (0xfd3d3199) pays them after the challenge period. A party whose account has real code can vouch for its own update, but the counterparty's newer balance carries that party's signature, which its code gains by refusing; the old balance settles.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: an ERC-1271 path: the code dispatches neither ERC-1271 selector.
- Ruled out: a fix by an owner or upgrade: neither exists.
- The contract holds no ETH at the block; the issue applies to channels opened through it.

- Stake (block 26,670,000): the contract holds 0 ETH (eth-now) and takes only ETH, so no channel has anything at stake.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
