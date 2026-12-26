---
id: contract-133f9540-fixed-signer
format: 2
title: Deposit address refunds stop if its recovery account takes real code
status: candidate
severity: INFORMATIONAL
justification: Refunds need the recovery address's ECDSA signature, and nothing can change that address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  code: bytecode
  code_url: https://etherscan.io/address/0x133f9540bb8a3c674fc9fb98a962e9f28056f949#code
  copies: 3
  family: 36d8cc56d0f44a348426fa8c8520ac34
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
unfixed: third-party
action: Withdraw any funds sent to this clone with the recovery key before giving that recovery account real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  has: 73f4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a25af4
  says: the address is a minimal clone that delegates every call to the constant implementation 0xf4d5aa8e…a0a2
  for:
  - evidence-1
  - justification
  - upgradeable
- id: no-upgrade
  selector: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - justification
  - upgradeable
- id: ecdsa-compare
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 5b602001516001600160a01b03166102aa8288888080601f0160208091040260200160405190810160405280939291908181526020018383808284375f9201919091525061070f92505050565b6001600160a01b0316146102d1576040516372bf29e760e11b
  says: recoverETH recovers the signer and reverts unless it equals the recovery address field of the clone data
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth-prefix
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 7b0ca2ba3432b932bab69029b4b3b732b21026b2b9b9b0b3b29d051999
  says: the signed hash carries the Ethereum signed-message prefix, an ECDSA signature by an account key
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: recovery-addr
  call: '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  fn: recoveryAddress()(address)
  is: '0x75753e6a0697cc44b3093dd85ab2f50a29022245'
  says: the recovery address fixed in this clone's data
  for:
  - action
  - justification
  - what
- id: recovery-eoa
  code: '0x75753e6a0697cc44b3093dd85ab2f50a29022245'
  is: empty
  says: the recovery address has no code at the block, so its signature still recovers today
  for:
  - action
  - what
- id: swept
  call: '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  fn: swept()(bool)
  is: true
  says: the address has already swept
  for:
  - evidence-2
  - what
- id: resweepable
  call: '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  fn: resweepable()(bool)
  is: false
  says: the clone data does not allow a second sweep
  for:
  - evidence-2
  - what
- id: resweep-guard
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 8060a001516106025760015460ff16156105f557604051630117348560e51b
  says: when resweepable is false the sweep reverts if swept is already set
  for:
  - evidence-2
  - what
- id: sweep-tx
  tx: '0x85ee415fe8644d7ce9a675d14698396bbfbc267d82ede8d4abc5fe698f9c7911'
  to: '0xca11bde05977b3631167028862be2a173976ca11'
  ok: true
  says: the deployment-and-sweep transaction succeeded
  for:
  - evidence-2
- id: sweep-log
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000133f9540bb8a3c674fc9fb98a962e9f28056f949'
  - '0x0000000000000000000000002778e5fee412c53c7c1dd79509d4d4199532a822'
  from: 25931260
  to: 25931260
  count: 1
  says: the sweep transferred DAI from this address to the deposit pool
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x133f9540bb8a3c674fc9fb98a962e9f28056f949'
  is: 0
  says: the address holds no DAI
  for:
  - what
- id: deposit-from
  logs: '0x6b175474e89094c44da98b954eedeac495271d0f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000045aef32573ba60b6ddbdfb47416e77dcb49406c7'
  - '0x000000000000000000000000133f9540bb8a3c674fc9fb98a962e9f28056f949'
  from: 25931250
  to: 25931250
  count: 1
  says: the DAI this address swept arrived from 0x45aef325, an account other than the recovery address
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets an account with real code vouch, but only its own code can
  for:
  - notes
- id: sister-in
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000037fa0923b4715e99a4c9ea8e34da0fadaa955871'
  - '0x00000000000000000000000086b30e4e369dfdc115227c162a322a10ba10ceb0'
  from: 25887324
  to: 25887324
  count: 1
  says: 0x37fa0923 sent USDC to the clone 0x86b30e4e
  for:
  - notes
- id: sister-out
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000086b30e4e369dfdc115227c162a322a10ba10ceb0'
  - '0x00000000000000000000000037fa0923b4715e99a4c9ea8e34da0fadaa955871'
  from: 25891468
  to: 25891468
  count: 1
  says: the clone 0x86b30e4e refunded USDC to the account that had sent it
  for:
  - notes
- id: sister-key
  call: '0x86b30e4e369dfdc115227c162a322a10ba10ceb0'
  fn: recoveryAddress()(address)
  is: '0xa37a07d8a0166b85adac76ec9cf3f1fece303f9a'
  says: the refund of 0x86b30e4e was signed by a separate recovery key, not by the depositing account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-133f9540, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should say the recovery key holder
    recovers any funds here before giving that account code; whose: the card does not say whose the refunds would
    be; leave it empty with a question, or back it with a check (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17): a swept deposit clone whose ETH and ERC-20 refunds need an ECDSA
    signature from a fixed recovery address. The refuter agreed with the move; its objections are resolved (action
    now tells the key holder to withdraw first; whose stays a question).'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative or action hold. A migration notice at INFORMATIONAL, a candidate with its questions."
  claims: "9221818b53839d25046072cefef1a66e29d8fcd11ce8eb7b5fb07c44a1a2e529"
- who: "skylenet:T-01a2a539-a197-7707-a85c-246592eaa32d, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recoveryAddress, ecdsa-compare, no-1271, swept and resweepable hold at the block; the refund path is the only exit; deposit-from shows the DAI came from 0x45aef325"
  claims: "499e4a7f61ec1bf71becb02a74cb9f62142c26bd0fdbd0fce282cdc1eafc4e67"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: refunds need the clone's fixed recovery key. The sister clone's refund shows a separate key signs, not who holds it, so unfixed third-party with the question open."
  claims: "13f5fc29aba13bce77bfcd12424b29350540b0c51e11874914c86327bac857dc"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims only a swept clone whose refunds need the fixed recovery key (ecdsa-compare, no-1271, no-upgrade, swept, empty balances); whose is empty, loser question left open; no caller opcode in logic."
  claims: "9035f8bc3f96e2d34e0ff096133a6db16019936ff7f1788d467133e780973045"
related: []
---

## What happens

This deposit address swept its DAI to a deposit pool once and cannot sweep again. Funds sent here later leave on an ECDSA signature of a fixed recovery address; the clone holds no ETH or DAI now. If that account takes real code, refunds stop; an EIP-7702 delegation keeps working.

## Evidence

- The [code it runs](https://etherscan.io/address/0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2#code) recovers the refund signer with ECDSA and compares it with the recovery address, with no ERC-1271 call.
- Its [sweep](https://etherscan.io/tx/0x85ee415fe8644d7ce9a675d14698396bbfbc267d82ede8d4abc5fe698f9c7911) sent the DAI to the deposit pool; it is marked swept and allows no second sweep.

## Reviewer notes

### Mechanism

The address is a minimal clone that delegates every call to 0xf4d5…a0a2 (unverified) and carries its intent in appended data: intent hash, recovery address 0x7575…2245, rollup version, deposit pool 0x2778…a822, a fee contract, and a resweepable flag (false). recoverETH(bytes,address,bytes32) and recoverERC20(bytes,address,address,bytes32) require a non-zero balance and an unused nonce, hash (this address, chain id, recipient[, token], nonce) with the EIP-191 prefix, recover it with OpenZeppelin ECDSA.recover (precompile with all gas), require the result to equal the recovery address read from the clone data (bytecode 0x25e-0x2c4 and 0x4d1), mark the nonce and send the whole balance to the recipient. The sweep (0xa764995f) checks the intent hash and the pool's rollup version, and when resweepable is false requires swept to be false before setting it (0x5c8-0x601). Swept is true at the block, so the sweep is closed for good and the refund functions are the way out for anything sent later. The recovery address has no code and has sent no transaction. Amended text: not covered, because no check shows that the depositor, who is owed the funds, holds the recovery key.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code; the recovered address is compared directly.
- Ruled out: a direct call by the recovery address: the code has no CALLER or ORIGIN opcode, so no function checks the sender.
- Ruled out: upgrade: the clone delegates to a constant address; the implementation has no DELEGATECALL or upgrade function.
- Ruled out: Fixed gas: the recovery staticcall forwards all gas (GAS before STATICCALL at 0xdb3).
- Ruled out: not in use: it ran its own sweep in its deployment transaction at block 25,931,260.
- Ruled out: a signed shortcut: no direct path.

### Questions

- Who holds the recovery address 0x75753e6a0697cc44b3093dd85ab2f50a29022245 (the depositor or the service)? Its DAI came from 0x45aef325. Clone 0x86b30e4e refunded its depositor in block 25,891,468, signed by a separate key: that does not say who holds the key.
- Does the address hold any unpriced token other than DAI at the block? Only ETH, DAI, USDC, USDT and WETH were read (all zero).
- Which team runs this deposit system? The factory and implementation are unverified.
- Whose money would this clone hold: the depositor's or the service's? No check shows whose funds the recovery address refunds, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: unfixed third-party until a check shows who holds the key (the lead's ruling, #4943).
- 2026-12-26: #5535: Part B: no check shows who holds the key or who is owed the funds, so it stays a candidate with that question; INFORMATIONAL, funds-locked and unfixed third-party stand.
