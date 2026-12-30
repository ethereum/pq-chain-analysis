---
id: sportcrypt-37304b0a-signed-orders
format: 2
title: "Forged bets take the deposits in SportCrypt"
status: candidate
severity: HIGH
justification: "A forged order bets a depositor's ETH away; nobody can change the check or stop trading."
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x37304b0ab297f13f5520c523102797121182fb5b"
  name: "SportCrypt"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 33938
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Tell depositors to withdraw, and don't take new deposits; the contract itself can't be changed."
evidence_level: executed
checks:
- id: sig
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  line: 105
  has: '!= o.addr) return false;'
  says: an order's signature must recover to its maker
  for:
  - evidence-1
  - what
  - justification
- id: tradesig
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  lines:
  - 175
  - 177
  has: if (!validateOrderSig(o, r, s, v)) {
  says: trade rejects an order whose signature fails
  for:
  - evidence-1
- id: deposit
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  line: 132
  has: balances[msg.sender] = newAmount;
  says: the ETH held is traders' deposits
  for:
  - what
  - whose
- id: zero-wait
  source: "0x37304b0ab297f13f5520c523102797121182fb5b"
  file: SportCrypt.sol
  line: 251
  has: "uint recoveryTimestamp = uint(m.firstTradeTimestamp) + ((matchId & 0xFF) * 7 * 86400);"
  says: "the match number sets the wait, which can be zero weeks"
  for: [notes]
- id: zero-result
  source: "0x37304b0ab297f13f5520c523102797121182fb5b"
  file: SportCrypt.sol
  line: 254
  has: "uint8 finalPrice = uint8((matchId & 0xFF00) >> 8);"
  says: "and the result paid when nobody reports one"
  for: [notes]
- id: largest
  call: "0x37304b0ab297f13f5520c523102797121182fb5b"
  fn: getBalance(address)(uint256)
  args: ["0x15f76bc8510b6573d4db6dbfe95eb337ac482578"]
  is: 3984556350626118069
  says: "the largest depositor's ETH, 18 decimals"
  for: [evidence-2]
- id: no-pause
  selector: "0x37304b0ab297f13f5520c523102797121182fb5b"
  fn: pause()
  absent: true
  says: "the code has no pause()"
  for: [evidence-3, justification, action]
- id: no-upgrade
  selector: "0x37304b0ab297f13f5520c523102797121182fb5b"
  fn: upgradeTo(address)
  absent: true
  says: "the code has no upgradeTo(address)"
  for: [evidence-3, justification, action]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x37304b0ab297f13f5520c523102797121182fb5b"]
  is: 21563625609170321650
  says: "the contract's ETH, 18 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  value: 44272848340290200
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000004620001395f395f5f620000045f7f000000000000000000000000000000000000000000000000009d49ebc6848a987337304b0ab297f13f5520c523102797121182fb5b5af16200005b573d5f5f3e3d5ffd5b620000e46200013d5f395f5f620000e45f5f7337304b0ab297f13f5520c523102797121182fb5b5af162000091573d5f5f3e3d5ffd5b620000a4620002215f395f5f620000a45f5f7337304b0ab297f13f5520c523102797121182fb5b5af1620000c7573d5f5f3e3d5ffd5b62000024620002c55f395f5f620000245f5f7337304b0ab297f13f5520c523102797121182fb5b5af1620000fd573d5f5f3e3d5ffd5b62000024620002e95f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af162000134573d5f5f3e3d5ffd5b60205ff3d0e30db0b15a3647000000000000000000000000000000000000000000000000009d49ebc6848a98e48288b91dc5d7a50631047ba80f6aaba3cef6324802967c9ae8b12a08510000000000000000000000000000000000000000000000000000374bfce3ca98b9b5006b33136b0000000001630157bf419acd70a6502d4612f80726234a094a6bf34d98f6eea28ca961e7ef42b474b8cd069603059508ce7b8d16fa715a053acb0a121b026f5b80b7dabfa83453018667933ffbbdebdbc17c770846ec2eccf9a198000000000000000000000000000000000000000000000000000000000000001b641bbdfee48288b91dc5d7a50631047ba80f6aaba3cef6324802967c9ae8b12a085100000000000000000000000000000000000000000000000000000000000000000000f0d3911d8deffaf8eb5aff7ed7ba72e52048ef8c1f9df918064234bd7733dbfc0d2caa0cceda504fc571f3be3b55f12595c8bb4297f5aed3299c2838442ffdc0000000000000000000000000000000000000000000000000000000000000001c2e1a7d4d00000000000001000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ac"
    "0x37304b0ab297f13f5520c523102797121182fb5b":
      stateDiff:
        "0x853257a028ca80fa29d97b720d6f2efbcd73f3e15e38d381b0b6724d6ac3fb81": "0x000000000000000000000000000000000000000000000000374bfce3ca98b9b5"
        "0xdda4007123fdcef2b83aaa6191a41816e76b99a99f406b273e0b53c3f1889710": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000037e946cf911d444c"
  says: "with a test key holding the largest deposit, a forged bet moves it to the attacker"
  for: [what, evidence-2, justification]
- id: not-signed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  value: 44272848340290200
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000004620001395f395f5f620000045f7f000000000000000000000000000000000000000000000000009d49ebc6848a987337304b0ab297f13f5520c523102797121182fb5b5af16200005b573d5f5f3e3d5ffd5b620000e46200013d5f395f5f620000e45f5f7337304b0ab297f13f5520c523102797121182fb5b5af162000091573d5f5f3e3d5ffd5b620000a4620002215f395f5f620000a45f5f7337304b0ab297f13f5520c523102797121182fb5b5af1620000c7573d5f5f3e3d5ffd5b62000024620002c55f395f5f620000245f5f7337304b0ab297f13f5520c523102797121182fb5b5af1620000fd573d5f5f3e3d5ffd5b62000024620002e95f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af162000134573d5f5f3e3d5ffd5b60205ff3d0e30db0b15a3647000000000000000000000000000000000000000000000000009d49ebc6848a98e48288b91dc5d7a50631047ba80f6aaba3cef6324802967c9ae8b12a08510000000000000000000000000000000000000000000000000000374bfce3ca98b9b5006b33136b0000000001630157bf419acd70a6502d4612f80726234a094a6bf34d98f6eea28ca961e7ef42b474b8cd069603059508ce7b8d16fa715a053acb0a121b026f5b80b7dabfa83453018667933ffbbdebdbc17c770846ec2eccf9a198000000000000000000000000000000000000000000000000000000000000001b641bbdfee48288b91dc5d7a50631047ba80f6aaba3cef6324802967c9ae8b12a085100000000000000000000000000000000000000000000000000000000000000000000f0d3911d8deffaf8eb5aff7ed7ba72e52048ef8c1f9df918064234bd7733dbfc0d2caa0cceda504fc571f3be3b55f12595c8bb4297f5aed3299c2838442ffdc0000000000000000000000000000000000000000000000000000000000000001c2e1a7d4d00000000000001000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "the same call without the test keys in place is refused"
  for: [evidence-2]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [sportcrypt-37304b0a-entry-by-own-signature-only, sportcrypt-37304b0a-rotate-signer-before-migrating]
---

## What happens

SportCrypt holds bettors' ETH and takes a user's side of a bet on one ECDSA signature. A quantum attacker who recovers a depositor's key signs a losing bet in its name and wins the whole deposit.

## Evidence

- [trade](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code) accepts an order when the ECDSA signature recovers to its maker, and moves both deposits into the bet.
- In a simulation, a test key with the largest deposit loses all 3.98 of the 21.56 ETH in [SportCrypt](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b) to a forged bet; without its signature nothing moves.
- [The verified source](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code) has no pause and no upgrade. The owner can only name the administrators who report results.

## Reviewer notes

### Mechanism

trade (SportCrypt.sol 167) recovers the maker (105) and writes both positions. The attacker picks the match number, which holds the result paid if nobody reports one and how many weeks to wait. With zero weeks and result zero, recoverFunds (244) settles the match in the next block without any administrator. The run settles it in the same call with a test administrator's result instead.

withdraw (139) pays a depositor by its own call, so users can leave. Until they do, their deposits stay forgeable, also after they migrate their account: HIGH.

### Checks

- eth_getCode at block 26,732,540: 7,481 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x37304b0ab297f13f5520c523102797121182fb5b: verified, name SportCrypt
- value at block 26,732,540: 21.56 ETH + 1 priced token = $33,938

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
