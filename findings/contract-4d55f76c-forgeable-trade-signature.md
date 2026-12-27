---
id: contract-4d55f76c-forgeable-trade-signature
format: 2
title: "An EtherDelta copy sells deposits on order signatures that could be forged"
status: confirmed
severity: LOW
justification: "Forged ECDSA orders sell deposits for nothing; the admin can stop all trades with one setting."
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4499514831219df01cf5d6b66c76ca9d76ac4f74"
value:
  usd: 3865740
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Halt trading by pointing accountLevelsAddr at a contract that throws, give up the admin role, and ask depositors to withdraw."
evidence_level: executed
checks:
- {"id": "forged", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "from": "0x000000000000000000000000000000000000beef", "data": "0x0a19b14a00000000000000000000000000000000000000000000000000000000000070c000000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000005f5e0ff000000000000000000000000000000000000000000000000000000000000000700000000000000000000000037450a9cf39ceabc68ea6f9066fa2180965270f0000000000000000000000000000000000000000000000000000000000000001bf53431ad3d291a7d24730a3736f3822a651074c592306edd6362e260d3d15a627b0e2b95669a6abbf729dc88623a7d76284f91b96989eabeed272a939f691fa900000000000000000000000000000000000000000000000000000000000003e8", "override": {"0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b": {"stateDiff": {"0x68c3598e5b32dfed11ffa0bf4b1210b815a93d683e348ff68b2d49957bdc3e17": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000", "0xa389eba584c41e6616b6af24e4b65de0c5f7b54e6b27e80994cbe5b923e30fd7": "0x00000000000000000000000000000000000000000000000000000000000003e8"}}}, "is": "0x", "says": "a test depositor's signed order sells its 100 ETH for 1,000 units of a token that does not exist", "for": ["what", "evidence-1", "justification", "notes"]}
- {"id": "other-key", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "from": "0x000000000000000000000000000000000000beef", "data": "0x0a19b14a00000000000000000000000000000000000000000000000000000000000070c000000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000005f5e0ff000000000000000000000000000000000000000000000000000000000000000700000000000000000000000037450a9cf39ceabc68ea6f9066fa2180965270f0000000000000000000000000000000000000000000000000000000000000001ccde3c8e1b43643e4cfd28d1d900465c677966f2cd6fafc915005d5340559dd615b7053314a8f4bf2453edb87191140fe82aba0cc7dc029e4423143fe1533578000000000000000000000000000000000000000000000000000000000000003e8", "override": {"0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b": {"stateDiff": {"0x68c3598e5b32dfed11ffa0bf4b1210b815a93d683e348ff68b2d49957bdc3e17": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000", "0xa389eba584c41e6616b6af24e4b65de0c5f7b54e6b27e80994cbe5b923e30fd7": "0x00000000000000000000000000000000000000000000000000000000000003e8"}}}, "reverts": true, "says": "the same trade signed by another key is refused, so the signature is what lets it through", "for": ["what", "evidence-1", "notes"]}
- {"id": "halted", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "from": "0x000000000000000000000000000000000000beef", "data": "0x0a19b14a00000000000000000000000000000000000000000000000000000000000070c000000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000005f5e0ff000000000000000000000000000000000000000000000000000000000000000700000000000000000000000037450a9cf39ceabc68ea6f9066fa2180965270f0000000000000000000000000000000000000000000000000000000000000001bf53431ad3d291a7d24730a3736f3822a651074c592306edd6362e260d3d15a627b0e2b95669a6abbf729dc88623a7d76284f91b96989eabeed272a939f691fa900000000000000000000000000000000000000000000000000000000000003e8", "override": {"0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b": {"stateDiff": {"0x68c3598e5b32dfed11ffa0bf4b1210b815a93d683e348ff68b2d49957bdc3e17": "0x0000000000000000000000000000000000000000000000056bc75e2d63100000", "0xa389eba584c41e6616b6af24e4b65de0c5f7b54e6b27e80994cbe5b923e30fd7": "0x00000000000000000000000000000000000000000000000000000000000003e8", "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000004d55f76ce2dbbae7b48661bef9bd144ce0c9091b"}}}, "reverts": true, "says": "with accountLevelsAddr set to a contract that throws, the same trade fails", "for": ["action", "justification", "evidence-2", "notes"]}
- {"id": "no-1271", "selector": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "isValidSignature(bytes32,bytes)", "absent": true, "says": "the code refers to no signature check but ECDSA", "for": ["what", "notes"]}
- {"id": "setter", "selector": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "changeAccountLevelsAddr(address)", "says": "the code has the setting that every trade calls", "for": ["action", "justification", "evidence-2"]}
- {"id": "setter-guard", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "changeAccountLevelsAddr(address)()", "args": ["0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b"], "reverts": true, "from": "0x000000000000000000000000000000000000beef", "says": "an account other than the admin cannot change it", "for": ["justification", "evidence-2"]}
- {"id": "setter-admin", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "changeAccountLevelsAddr(address)()", "args": ["0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b"], "is": "0x", "from": "0x4499514831219df01cf5d6b66c76ca9d76ac4f74", "says": "the admin can change it", "for": ["action", "justification", "evidence-2"]}
- {"id": "unset", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "accountLevelsAddr()(address)", "is": "0x0000000000000000000000000000000000000000", "says": "the address is not set, so trades run today", "for": ["notes"]}
- {"id": "admin", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "admin()(address)", "is": "0x4499514831219df01cf5d6b66c76ca9d76ac4f74", "says": "the admin at the block", "for": ["justification", "action", "evidence-2"]}
- {"id": "admin-eoa", "code": "0x4499514831219df01cf5d6b66c76ca9d76ac4f74", "is": "empty", "says": "the admin is an account without code", "for": ["notes", "justification"]}
- {"id": "admin-nonce", "nonce": "0x4499514831219df01cf5d6b66c76ca9d76ac4f74", "is": 165, "says": "it has sent 165 transactions, so its key is presumed live", "for": ["notes", "justification"]}
- {"id": "withdraw", "selector": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "withdraw(uint256)", "says": "depositors withdraw ETH with a call of their own", "for": ["action", "notes"]}
- {"id": "held", "call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b"], "is": 2479058373654758448669, "says": "the exchange holds 2,479 ETH of deposits", "for": ["whose", "evidence-3", "notes"]}
- {"id": "exit-after-halt", "call": "0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b", "fn": "withdraw(uint256)()", "args": ["7950000183418849333"], "is": [], "from": "0xca265ba510b38121adb5e09cf8243b6aef06d6f4", "override": {"0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000004d55f76ce2dbbae7b48661bef9bd144ce0c9091b"}}}, "says": "with the halt set, a depositor still withdraws its 7.95 ETH", "for": ["notes"]}
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forged ECDSA order sells a depositor's 100 ETH, another key's order is refused, no ERC-1271, admin EOA can set accountLevelsAddr; 2,479.06 ETH at the $1,559.36 feed is $3,865,740."
  claims: "c9e00b6def412380cc704bfa39f4db5f8818b041f2f8f28519916d81b2a7066b"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check holds at 26,700,000: forged order passes, other key refused, admin EOA sets accountLevelsAddr; new exit-after-halt shows a depositor still withdraws 7.95 ETH"
  claims: "9fb7a3f6618eca9392f6116d447f4f6a11b7b6545bfe29e2a8af912aa7d27e06"
related:
- contract-4d55f76c-signed-shortcut-lost
- etherdelta-8d12a197-order-signature
---

## What happens

This unverified copy of the EtherDelta exchange moves a depositor's balance on an order signed with ECDSA. A quantum computer that recovers a depositor's key signs an order selling the whole deposit for a worthless token. Moving the account to new keys does not stop it.

## Evidence

- The [trade function](https://etherscan.io/address/0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b#code) accepts an order whose signature recovers to the depositor; signed by any other key, the same trade fails.
- One [admin account](https://etherscan.io/address/0x4499514831219df01cf5d6b66c76ca9d76ac4f74) can set the address that every trade calls, and so stop all trades.
- The [exchange](https://etherscan.io/address/0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b) holds 2,479 ETH of deposits at the block.

## Reviewer notes

### Mechanism

The bytecode has EtherDelta's functions. trade() hashes the order with sha256(this, ...) and accepts it if the maker posted it with order(), or if ecrecover over the signed-message hash returns the maker. It then swaps the balances at the price the order names. The attacker is the taker, so it needs only the depositor's key; it withdraws the ETH with withdraw().

### Checks

- Executed on a fork of block 26,700,000 with a test key: a trade took a test depositor's 100 ETH for a worthless token, and the attacker withdrew it. The depositor's account ran code by then. Another key's signature was refused. The checks repeat the trade with test balances written into the contract's storage (tokens at slot 6, accountLevelsAddr at slot 2).
- Halt, run on the same fork: the admin pointed accountLevelsAddr at a contract that throws; the forged trade then failed and a depositor still withdrew 100 ETH.
- One known operator changes a setting and nothing is stranded: LOW, as on etherdelta-8d12a197-order-signature. The admin's own key is ECDSA too, so after the halt it should hand the role to an address nobody controls.
- contract-4d55f76c-signed-shortcut-lost is about a depositor whose account has code under EIP-8151; this card is about a forged key.
- eth_getCode at block 26,700,000: 14,079 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,700,000: 0x4499514831219df01cf5d6b66c76ca9d76ac4f74
- Sourcify and Etherscan for 0x4d55f76ce2dbbae7b48661bef9bd144ce0c9091b: not verified
- value at block 26,700,000: 2,479.06 ETH + 1 priced token = $3,865,740

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written; the forged trade and the halt executed on a fork.
- 2026-12-26: finder: checks added for facts the notes stated without one.
