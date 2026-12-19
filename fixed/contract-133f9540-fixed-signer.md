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
- id: eth-entry
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 5b47806101ac57604051636aeb820560e01b815260040160405180910390fd5b5f8281526020819052604090205460ff16156101db57604051637969d1f560e11b815260040160405180910390fd5b6040805130602082015246918101919091526001600160a01b0384166060820152608081018390525f906102549060a001
  says: recoverETH begins with the balance and nonce checks and hashes this address, chain id, recipient and nonce, with no caller check
  for:
  - notes
- id: eth-out
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 5b5f83815260208190526040808220805460ff19166001179055516001600160a01b0386169084908381818185875af1
  says: after the match it marks the nonce used and sends the balance to the recipient with all remaining gas
  for:
  - notes
- id: token-hash
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 5b6040805130602082015246918101919091526001600160a01b0380861660608301528416608082015260a08101839052
  says: recoverERC20 hashes this address, the chain id, the recipient, the token and the nonce
  for:
  - notes
- id: token-out
  bytecode: '0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2'
  has: 5b60405163a9059cbb60e01b5f8181526001600160a01b038616600452602485905291602083604481808b5af1
  says: the token leaves by transfer(recipient, amount) with all remaining gas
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
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the recovery key's holder loses what it would recover; anyone, so the holder itself, sends recoverETH 0x4f079834 or recoverERC20 0x76dfb20e (checks eth-entry, token-hash; decoded opcode by opcode to 0x1281, the implementation has no CALLER or ORIGIN instruction) and its wallet vouches first for its signature, recovered and compared with the clone's recovery address (ecdsa-compare, recovery-addr); ETH leaves by a full-gas CALL (eth-out) and tokens by transfer (token-out), both to the signed recipient."
related: []
---

## What happens

This deposit address swept its DAI to a deposit pool once and cannot sweep again. Funds sent here later leave on an ECDSA signature of a fixed recovery address; the clone holds no ETH or DAI now. If that account takes real code, refunds stop; an EIP-7702 delegation keeps working.

## Evidence

- The [code it runs](https://etherscan.io/address/0xf4d5aa8e67a2dc3ef0aa4c1ec74c39b8dfd1a0a2#code) recovers the refund signer with ECDSA and compares it with the recovery address, with no ERC-1271 call.
- Its [sweep](https://etherscan.io/tx/0x85ee415fe8644d7ce9a675d14698396bbfbc267d82ede8d4abc5fe698f9c7911) sent the DAI to the deposit pool; it is marked swept and allows no second sweep.

## Reviewer notes

### Mechanism

The address is a minimal clone that delegates every call to 0xf4d5…a0a2 (unverified) and carries its intent in appended data: intent hash, recovery address 0x7575…2245, rollup version, deposit pool 0x2778…a822, a fee contract, and a resweepable flag (false). recoverETH(bytes,address,bytes32) and recoverERC20(bytes,address,address,bytes32) require a non-zero balance and an unused nonce, hash (this address, chain id, recipient[, token], nonce) with the EIP-191 prefix, recover it with OpenZeppelin ECDSA.recover (precompile with all gas), require the result to equal the recovery address read from the clone data (bytecode 0x25e-0x2c4 and 0x4d1), mark the nonce and send the whole balance to the recipient. The sweep (0xa764995f) checks the intent hash and the pool's rollup version, and when resweepable is false requires swept to be false before setting it (0x5c8-0x601). Swept is true at the block, so the sweep is closed for good and the refund functions are the way out for anything sent later. The recovery address has no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code; the recovered address is compared directly.
- Ruled out: A direct call by the recovery address: the implementation's code has no CALLER or ORIGIN opcode, so no function checks the sender.
- Ruled out: Upgrade: the clone delegates to a constant address; the implementation has no DELEGATECALL, SELFDESTRUCT or upgrade function.
- Ruled out: Fixed gas: the recovery staticcall forwards all gas (GAS before STATICCALL at 0xdb3).
- Ruled out: Not in use: the address ran its own sweep in its deployment transaction at block 25,931,260; it is not a bare implementation.
- Ruled out: Root issue: the row was filed as a signed shortcut beside a direct call, but there is no direct path and the signer is fixed in the clone data, so it is a fixed signer.

### Questions

- Who holds the recovery address 0x75753e6a0697cc44b3093dd85ab2f50a29022245 (the depositor or the service), so that an action can name who must refund before migrating?
- Does the address hold any unpriced token other than DAI at the block? Only ETH, DAI, USDC, USDT and WETH were read (all zero).
- Which team runs this deposit system? The factory and implementation are unverified.
- Whose money would this clone hold: the depositor's or the service's? No check shows whose funds the recovery address refunds, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: anyone, so the recovery key's holder, sends the recovery and its wallet vouches first.
