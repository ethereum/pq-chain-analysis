---
id: contract-4b12309f-rotate-signer-before-migrating
format: 2
title: Brighter vault's PnL signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b12309f7d86895c996619323c02ea133d275c28'
  code: bytecode
  code_url: https://etherscan.io/address/0x4b12309f7d86895c996619323c02ea133d275c28#code
  proxy_of: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  copies: 1
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new PnL signer with setTradingPnlSigner before moving the owner and signer account to real code.
evidence_level: bytecode
checks:
- id: sel-settle
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 6217eab81461042357
  says: the dispatcher routes selector 0x0017eab8, settleEpoch(uint256,uint256,bytes), to its code
  for:
  - evidence-1
  - what
- id: bot-gate
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 5b5f546001600160a01b03163314801590610d8f
  says: settleEpoch starts by comparing the caller with the bot in slot 0, else the owner
  for:
  - what
- id: recover
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ECDSA recovery precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 5b6001549091506001600160a01b03808316911614612c8f576040516310c74b03
  says: the recovered address must equal the PnL signer in slot 1, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 check either
  for:
  - what
- id: setter
  selector: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  fn: setTradingPnlSigner(address)
  says: the code has a function to replace the PnL signer
  for:
  - action
  - justification
- id: setter-store
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 5b61237d613349565b6001600160a01b0381166123a45760405163e6c4247b60e01b815260040160405180910390fd5b600180546001600160a01b031916
  says: setTradingPnlSigner runs the owner check, refuses the zero address and writes slot 1
  for:
  - action
  - justification
- id: owner-gate
  bytecode: '0x0b502e1f8c7a342e09ff360e610f622b433b9028'
  has: 5b336133526122a0565b6001600160a01b031614611b205760405163118cdaa7
  says: the owner check compares the caller with the stored owner
  for:
  - action
  - justification
- id: owner
  call: '0x4b12309f7d86895c996619323c02ea133d275c28'
  fn: owner()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the vault's owner is 0x6861...392d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x4b12309f7d86895c996619323c02ea133d275c28'
  slot: '0x1'
  is: '0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d'
  says: the PnL signer in slot 1 is the same account
  for:
  - action
  - evidence-2
  - what
- id: bot
  call: '0x4b12309f7d86895c996619323c02ea133d275c28'
  fn: getBotAddress()(address)
  is: '0x686103772635b9930529b4525685b1b2898c392d'
  says: the bot is the same account
  for:
  - evidence-2
  - what
- id: eoa
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: that account has no code at the block
  for:
  - evidence-2
  - what
- id: name
  call: '0x4b12309f7d86895c996619323c02ea133d275c28'
  fn: name()(string)
  is: Brighter Vault
  says: the vault calls itself Brighter Vault
  for:
  - what
- id: shares-owner
  call: '0x4b12309f7d86895c996619323c02ea133d275c28'
  fn: balanceOf(address)(uint256)
  args:
  - '0x686103772635b9930529b4525685b1b2898c392d'
  is: '5000000000000000000'
  says: the owner holds 5e18 shares
  for:
  - whose
- id: supply
  call: '0x4b12309f7d86895c996619323c02ea133d275c28'
  fn: totalSupply()(uint256)
  is: '5000000000000000000'
  says: 5e18 shares exist, all the owner's
  for:
  - whose
- id: pending-owner
  call: '0x4b12309f7d86895c996619323c02ea133d275c28'
  fn: userDepositInEpoch(uint256,address)(uint256)
  args:
  - '1'
  - '0x686103772635b9930529b4525685b1b2898c392d'
  is: '10000000000000000000'
  says: the owner's pending deposit in epoch 1 is 10 USDb
  for:
  - whose
- id: held
  call: '0x8cd35885dfa008f9de79e1f4439895f5bc136942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4b12309f7d86895c996619323c02ea133d275c28'
  is: '15000000000000000000'
  says: the vault holds 15 USDb, its 5 settled plus the owner's 10 pending
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4b12309f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy running an unverified vault implementation: settleEpoch, callable by the bot or
    owner, accepts a PnL report only if ECDSA recovery returns the signer in slot 1, with no ERC-1271 path. One
    account with no code (nonce 1070) is owner, PnL signer and bot; settlement stops only if it moves to real code:
    a migration notice, INFORMATIONAL, PQ-17 (was LOW). The owner replaces the signer with setTradingPnlSigner first.
    The path is live (epoch 1 open). The owner holds all shares and the pending deposit, so the money is the operator''s.
    Bytecode evidence only, so the card stays a candidate. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show settleEpoch recovers via ecrecover and requires slot 1 (no ERC-1271); owner-only setTradingPnlSigner can rotate; owner, signer, bot are one EOA at the block."
  claims: "a3063c959a299bb3ad3d140f97ad68138e5b9c8f577abe371874b89253c1c3ca"
related: []
---

## What happens

This Brighter vault settles an epoch only with a profit-and-loss report signed by its stored PnL signer, an ordinary account that is also its owner and bot. If that account takes real code, the report stops verifying; an EIP-7702 delegation keeps working.

## Evidence

- [The vault's code](https://etherscan.io/address/0x0b502e1f8c7a342e09ff360e610f622b433b9028#code) recovers the report's signer with ECDSA and reverts unless it equals the stored PnL signer.
- [The vault](https://etherscan.io/address/0x4b12309f7d86895c996619323c02ea133d275c28#readProxyContract) names one ordinary account as its owner, PnL signer and bot.

## Reviewer notes

### Mechanism

Read from the disassembly of the unverified implementation 0x0b502e1f behind this EIP-1967 proxy. settleEpoch (0x0017eab8) first requires the caller to be the bot (slot 0) or the owner (ERC-7201 Ownable slot 0x9016...9300), else reverts 0x5f44e953 (code at 0x0d5c). It then hashes chainid, the vault's address, the current epoch id (slot 0x0b) and two report arguments, recovers the signer with OpenZeppelin ECDSA (precompile 1 called with all remaining gas, code at 0x4105-0x411b), and reverts 0x10c74b03 unless the recovered address equals slot 1, the trading PnL signer (code at 0x2c5e). There is no ERC-1271 path. setTradingPnlSigner (0xa856ee74, code at 0x2375) is owner-only (0x3349, error 0x118cdaa7), refuses the zero address and writes slot 1. At the block the owner, PnL signer, bot and fee receiver are all 0x6861...392d, an account with no code and nonce 1,070. The owner check compares the caller, not a signature, so that account can still replace the signer after it moves to real code; settlement reverts in between. The vault is not paused, is in epoch 1 and holds 15 USDb, the asset's whole supply; the owner holds all 5,000,000,000,000,000,000 shares and the 10 USDb deposit pending in epoch 1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: a gas amount fixed in code: the only call to the recovery precompile forwards all remaining gas (GAS before STATICCALL at 0x411a).
- Ruled out: a dormant path: paused() is false and the bot, owner and signer are set to a live account with nonce 1,070.
- Ruled out: users' money at stake: the owner holds every share and the only pending deposit, so the funds are the operator's own.
- Ruled out: a second signature check: the other three STATICCALLs read a token balance, proxiableUUID and a low-level call result; the selector 0x7148d425 (bot or owner only) only sets an epoch phase flag, read from a decompiler's lead.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
