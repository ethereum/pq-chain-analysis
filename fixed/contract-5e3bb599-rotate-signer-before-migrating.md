---
id: contract-5e3bb599-rotate-signer-before-migrating
format: 2
title: USDT payments revert once the authorizer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the authorizer's account takes real code; the owner can restore payments by
  replacing the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  code: bytecode
  code_url: https://etherscan.io/address/0x5e3bb5996327544c47503400b0fdc8ff335d4427#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Rotate the stored key before its account takes real code; the owner sets a new one with setAuthorizer, and
  a 7702 delegation keeps working.
evidence_level: bytecode
checks:
- id: runtime-code
  code: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  is: contract
  bytes: 3692
  says: the address holds the 3,692-byte contract whose byte checks below read
  for:
  - evidence-2
- id: typehash-in-code
  bytecode: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  has: '0xb08e2f0f7e6789684d2508dc9064615a827ead179436c74526324c44831fa43d'
  says: the transfer-authorization typehash is in the runtime code, where the payment call hashes the payment details
  for:
  - notes
- id: domain-in-code
  bytecode: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  has: '0x91ffb156f921774dd271e240d2be8699a94395f846940c41d4c4dfaf97891499'
  says: the EIP-712 domain separator is in the runtime code beside the typehash
  for:
  - notes
- id: usdt-in-code
  bytecode: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  has: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: USDT is hardcoded as the token the code reads and moves
  for:
  - what
- id: token-usdt
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token getter returns USDT
  for:
  - what
- id: typehash-getter
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: TRANSFER_AUTHORIZATION_TYPEHASH()(bytes32)
  is: '0xb08e2f0f7e6789684d2508dc9064615a827ead179436c74526324c44831fa43d'
  says: the typehash getter returns the same constant the payment hash uses
  for:
  - notes
- id: domain-getter
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x91ffb156f921774dd271e240d2be8699a94395f846940c41d4c4dfaf97891499'
  says: the domain separator getter returns the same constant
  for:
  - notes
- id: stored-key
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: authorizer()(address)
  is: '0xb9c060fae32112777b04f452964803643cdcf56e'
  says: the one stored authorizer key at the block
  for:
  - action
  - evidence-2
  - what
- id: key-was-stored
  storage: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  slot: '0x01'
  is: '0x000000000000000000000000b9c060fae32112777b04f452964803643cdcf56e'
  at: 25975034
  says: the same key sat in storage when the latest payment ran
  for:
  - notes
- id: owner
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: owner()(address)
  is: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  says: the owner that can replace the key
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  is: empty
  says: the owner is an externally owned account
  for:
  - evidence-3
  - what
- id: owner-active
  nonce: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  min: 1
  says: 'the owner has sent transactions: a live key'
  for:
  - justification
  - what
- id: signer-eoa
  code: '0xb9c060fae32112777b04f452964803643cdcf56e'
  is: empty
  says: the authorizer key's account is an externally owned account, which can take real code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpaused
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: paused()(bool)
  is: 'false'
  says: the service is not paused at the block
  for:
  - justification
- id: fee-recipient
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: feeRecipient()(address)
  is: '0x5aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  says: the stored fee recipient is the owner's address
  for:
  - notes
- id: fee-cap
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: maxFeeBps()(uint16)
  is: 300
  says: the fee cap the code exposes is 300 basis points
  for:
  - notes
- id: auth-used
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  fn: usedAuthorizations(bytes32)(bool)
  args:
  - '0x0967e1c2f5e32b0e84d62ccd845a0858c63770eee6fc378a4ee47a70df1270b4'
  is: true
  says: the latest payment's authorization hash is marked used, which the code does only after its signature verified
  for:
  - evidence-1
  - what
- id: payment-tx
  tx: '0xb07b5c6bb321eeb46d9a3f262acf5aa04ab25ab8ccbf827e641d5c5e12b87132'
  to: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  ok: true
  says: the latest payment call succeeded at block 25,975,034
  for:
  - evidence-1
  - justification
  - what
- id: payment-tx-2
  tx: '0x1fdbc4149fb08c94f47a53daec0ae29c546e079655f910dfa904873d12dffe0a'
  to: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  ok: true
  says: an earlier payment the same day also succeeded
  for:
  - notes
- id: payment-tx-3
  tx: '0xe2d30bd62368b5e46ad17ddc9e3c0b41e8b780d7e70cbbf76a92154a5173a762'
  to: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  ok: true
  says: a third payment the same day also succeeded
  for:
  - notes
- id: payment-event
  logs: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  topic: '0xb5294184456cbd008244a9b17531f7d087b4473eaf0d19a7b88249b8505bfe02'
  from: 25975034
  to: 25975034
  count: 1
  has: '0x0967e1c2f5e32b0e84d62ccd845a0858c63770eee6fc378a4ee47a70df1270b4'
  says: the payment event in that block carries the authorization hash as its first topic
  for:
  - evidence-1
- id: usdt-moved
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a3'
  - '0x0000000000000000000000005aacaa8ec6ac85681d6fa9b97fabaece6b4de533'
  from: 25975034
  to: 25975034
  count: 2
  says: 'the payment pulled USDT from the payer to the recipient twice: the amount and the fee'
  for:
  - what
- id: wrong-sig-reverts
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  data: '0xe993de53000000000000000000000000918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a30000000000000000000000005aacaa8ec6ac85681d6fa9b97fabaece6b4de53300000000000000000000000000000000000000000000000000000000000f4fec0000000000000000000000000000000000000000000000000000000000000dac00000000000000000000000000000000000000000000000000000000ffffffffeee5b6b506fcacfec74627a0b85b1c5c5e4a54ec13be6ea27fecb7ae6c3191ae00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041175d316ad9de00ef22affd4a73f38e255f83132cc60732c3cdea9b93a54ba974513cba54d7da628cc3f00abb56fe03a2baa84a40822de68dbde5f37e441fac931c'
  from: '0x918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a3'
  reverts_with: '0x8baa579f'
  says: the real payment's calldata with a fresh expiry, so its signature no longer matches, reverts with InvalidSignature
  for:
  - evidence-2
  - what
- id: setter-owner-only
  call: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  data: '0x058a628f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x918cc3c7fbdfdfb0f616f244b4f1bc9e6fc120a3'
  reverts_with: '0x5fc483c5'
  says: 'setAuthorizer from a non-owner reverts with OnlyOwner: the owner alone replaces the key'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  bytecode: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 signature check exists in the code
  for:
  - evidence-2
  - what
- id: no-usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  is: 0
  says: the contract held no USDT at the block
  for:
  - notes
- id: no-eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  is: 0
  says: the contract held no ETH at the block
  for:
  - notes
- id: precompile-gas
  bytecode: '0x5e3bb5996327544c47503400b0fdc8ff335d4427'
  has: '0x5afa'
  says: the ecrecover call takes its gas from the GAS opcode, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5e3bb599, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDT payment service (unverified 3,692-byte runtime code; card stays a candidate on bytecode
    evidence): a payment is accepted only when a 65-byte signature recovers to the one authorizer key stored in
    slot 1, else InvalidSignature; the only other external call is USDT transferFrom inside the same signed flow.
    Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — every payment reverts once the authorizer''s account
    takes real code, until the owner replaces the key with the owner-gated setAuthorizer (simulations: succeeds
    from the live owner EOA, OnlyOwner otherwise). In use: the latest real payment (2026-09-14) succeeded and its
    logged digest recovers to the stored authorizer, an EOA that has never sent a transaction. Held 0 USDT and 0
    ETH at the block; the money at stake through the signed path is the payers'' own token allowances. No ERC-1271
    selector, no fixed recovery gas. Open question kept: no verified source, tag or repository names the team (the
    constructor string says ''ChainMore PaymentTransferAdapterV1''), so project stays empty. Author and refuter
    agree (17 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every re-run check is ok at the block: payments succeed through one stored ecrecover-vs-slot-1 key check, no ERC-1271, setter owner-only; my 3 gateway reads match (key, empty signer code, 3,692-byte code)."
  claims: "5d462bd2e6f0cc2f29a4f99254a2fb0f98e751e6c3afca24414c1e777d3c6239"
related: []
---

## What happens

A payer calls this contract directly with a payment authorization signed by its one stored authorizer key, and the contract then moves the payer's USDT. If that key's account takes real code, its signature stops verifying and every payment reverts until the owner replaces the key.

## Evidence

- A [payment](https://etherscan.io/tx/0xb07b5c6bb321eeb46d9a3f262acf5aa04ab25ab8ccbf827e641d5c5e12b87132) succeeded on 2026-09-14; its authorization hash is marked used, which the code does only after the signature verifies.
- The [code](https://etherscan.io/address/0x5e3bb5996327544c47503400b0fdc8ff335d4427#code) reverts with InvalidSignature unless the signature recovers the stored key; only the owner's setAuthorizer changes it.
- The [stored key](https://etherscan.io/address/0xb9c060fae32112777b04f452964803643cdcf56e) is an externally owned account; the owner, also an externally owned account, can replace it.

## Reviewer notes

### Mechanism

Selector 0xe993de53 is the payment entry: it takes a payer, a recipient, an amount, a fee, an expiry and a 65-byte signature. It checks a re-entry lock, that the amount and fee fit their caps, that the expiry has not passed, and that the caller is the payer the authorization names. It hashes the details with a transfer-authorization typehash baked into the code and wraps that hash with the EIP-712 domain separator also baked in; the hash must be unused. The signature is recovered with the precompile at address 0x01, fed the gas left, and the recovered address must equal the key stored in slot 1 or the call reverts with InvalidSignature. The hash is then marked used, and USDT is pulled from the payer's own allowance: the amount minus the fee to the recipient, the fee to the stored fee recipient. Only setAuthorizer writes slot 1, and it requires the caller to be the owner in slot 0. At the pinned block the authorizer is 0xB9c060...f56e, an externally owned account that never sent a transaction; the owner is 0x5Aacaa...e533, also an externally owned account; the service is not paused; and its latest payment in the 90-day window ran on 2026-09-14, whose logged hash is the value marked used and the signature recovers the stored key over it. Under EIP-8151 the precompile returns nothing once that account holds real code, so every payment reverts until the owner stores another key; a delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector appears in the code; the only address-returning precompile call feeds the stored-key comparison.
- Ruled out: The key is set and is not a contract: an externally owned account, the same value stored when the latest payments ran.
- Ruled out: The path is open: the service is not paused, and its three latest payment calls succeeded on 2026-09-14.
- Ruled out: The setter is reachable: setAuthorizer from a non-owner reverts with OnlyOwner; the owner is a live externally owned account.
- Ruled out: Not a fixed-gas case: the ecrecover call takes the gas left; no replay of this code family is published, so no gas-amount claim is made.
- Ruled out: Not a later re-check: the authorization is verified in the same call that moves the tokens, so this is a notice, not a rated signature finding.
- Ruled out: The authorizer has no direct-call path for the same act: only the payer, who signs nothing, can call.
- Ruled out: A code family of one, nothing depending on it; it held no USDT and no ETH at the block; the money at stake is the payers' own token allowances.

### Questions

- Who runs the service: the deployment's constructor arguments name it 'ChainMore PaymentTransferAdapterV1', but no verified source, explorer tag or public repository names a team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
