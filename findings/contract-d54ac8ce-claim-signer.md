---
id: contract-d54ac8ce-claim-signer
format: 2
title: USDT claim contract pays any claim signed by one forgeable ECDSA key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every USDT claim; the fix is an upgrade by the admin, who is that same key.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  name: CashClaim
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc#code
  proxy_of: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
value:
  usd: 16220
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the claim check to a post-quantum scheme, or move the USDT out with emergencyWithdraw until then.
evidence_level: bytecode
checks:
- id: name
  bytecode: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  has: "43617368436c61696d"
  says: the EIP-712 domain name in the implementation is CashClaim
  for: [name]
- id: claim
  bytecode: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  has: 5b610b5e3385858585610fdd565b610b9e57
  says: claim passes the caller and its arguments to the signature check and reverts unless it returns true
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  has: 6001549092506001600160a01b03808416911614
  says: the recovered address is compared with the signer in storage slot 1
  for: [what, evidence-1]
- id: no1271
  bytecode: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature, so the signer is an ECDSA key
  for: [justification, evidence-1]
- id: signer
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  fn: signer()(address)
  is: "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
  says: the stored signer key at the block
  for: [what, notes]
- id: token
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  fn: token()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the token paid out is USDT
  for: [what]
- id: balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"]
  is: "16235240000"
  says: the contract holds 16,235.24 USDT
  for: [what, evidence-2]
- id: paused
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  fn: paused()(bool)
  is: "false"
  says: claims are not paused
  for: [notes]
- id: tx
  tx: "0xe57b4075066494759144bd6db7e55a1aaf13744e31a009f535a7d252e559cb34"
  to: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  ok: true
  says: a real claim call to this contract succeeded
  for: [evidence-1]
- id: forged
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  data: "0x8127bcf200000000000000000000000000000000000000000000000000000003c7b21a40690da5c3f2ec2607e6989d5b686ce472b6816c0fc39c499b32addd775a5dfa5f0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004158a7a84b638aa85e913d70e5c5c72f06c75a41d833e69c7f716d8d822296402d4362af2b7b626438b834623ed7fce314909887c3a51be8b857a67ceb44cd82d91c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000001": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key as the signer, its signed claim of all the USDT to a new address succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  data: "0x8127bcf200000000000000000000000000000000000000000000000000000003c7b21a40690da5c3f2ec2607e6989d5b686ce472b6816c0fc39c499b32addd775a5dfa5f0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004158a7a84b638aa85e913d70e5c5c72f06c75a41d833e69c7f716d8d822296402d4362af2b7b626438b834623ed7fce314909887c3a51be8b857a67ceb44cd82d91c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Invalid signature
  says: the same claim with the real signer in place reverts
  for: [evidence-2]
- id: admin
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"]
  is: "true"
  says: the signer key holds the default admin role
  for: [admin, evidence-3, action, notes]
- id: admin-code
  code: "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
  is: empty
  says: the signer and admin is a plain account
  for: [evidence-3]
- id: upgrade-admin
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  data: "0x4f1ef286000000000000000000000000aa33699962095f16a4e4a4a44e60c325e6a526dc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
  is: "0x"
  says: the admin can upgrade the implementation at the block
  for: [action, justification, evidence-3]
- id: upgrade-other
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  data: "0x4f1ef286000000000000000000000000aa33699962095f16a4e4a4a44e60c325e6a526dc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  says: another account cannot upgrade
  for: [evidence-3]
- id: wd-admin
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  data: "0x6ff1c9bc0000000000000000000000008d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
  from: "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
  is: "0x"
  says: the admin can withdraw the USDT without a signature
  for: [notes, action]
- id: wd-other
  call: "0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc"
  data: "0x6ff1c9bc0000000000000000000000008d283d4114f2e55f4b7f0bf8f084e93890d57eeb"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  says: another account cannot withdraw
  for: [notes]
- id: fund-wallet
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000060397eb65358adb1d6ff3895baf57c5a002c9cd5", "0x000000000000000000000000d54ac8ce537d1a0e1a406f60704b61b65e3c1afc"]
  from: 26542122
  to: 26542122
  min: 1
  has: "00000000000000000000000000000000000000000000000000000002540be400"
  says: wallet contract 0x60397eb6 tops the contract up with 10,000 USDT at block 26,542,122
  for: [whose, notes]
- id: fund-wallet-admin
  call: "0x60397eb65358adb1d6ff3895baf57c5a002c9cd5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb"]
  is: "true"
  says: the funding wallet contract has the same admin key as this contract, so it is the operator's
  for: [whose, notes]
- id: fund-cex
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000f89d7b9c864f589bbf53a82105107622b35eaa40", "0x000000000000000000000000d54ac8ce537d1a0e1a406f60704b61b65e3c1afc"]
  from: 26195686
  to: 26195686
  min: 1
  has: "00000000000000000000000000000000000000000000000000000003a876f470"
  says: account 0xf89d7b9c sends the contract 15,711.27 USDT at block 26,195,686
  for: [notes]
- id: cex-nonce
  nonce: "0xf89d7b9c864f589bbf53a82105107622b35eaa40"
  min: 1000000
  says: that sender has sent over a million transactions, a pattern of an exchange hot wallet
  for: [notes]
- id: orders
  selector: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  fn: claimedOrders(bytes32)
  says: the implementation keeps a record of used order ids
  for: [whose, notes]
- id: no-deposit
  selector: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  fn: deposit(uint256)
  absent: true
  says: the implementation has no deposit function
  for: [whose, notes]
- id: no-end
  selector: "0xaa33699962095f16a4e4a4a44e60c325e6a526dc"
  fn: endTime()
  absent: true
  says: the implementation has no claim end time
  for: [whose, notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares the ecrecover result with slot 1; checks re-read ok; whose kept open as a question"
  claims: "150506213087633d047d341f60d46a2d9f205ad788693dcc2d07b485506b23db"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer; whose operator: top-ups from a wallet whose admin is the signer key (hasRole, log at 26542122), only used order ids stored"
  claims: "59aa381070af84662a16e4a19ef405205a6388b26ba881f49ec1bc745fa2bc26"
related:
- contract-d54ac8ce-rotate-signer-before-migrating
---

## What happens

This contract pays USDT to a caller who presents a claim for an amount and order id signed by one stored key, checked with ECDSA only. It holds 16,235 USDT. A quantum attacker who recovers that key can sign claims of what it holds to fresh addresses.

## Evidence

- [A real claim](https://etherscan.io/tx/0xe57b4075066494759144bd6db7e55a1aaf13744e31a009f535a7d252e559cb34) succeeded; [the code](https://etherscan.io/address/0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc#code) compares the recovered signer with one stored key and never asks ERC-1271.
- On [this contract](https://etherscan.io/address/0xd54ac8ce537d1a0e1a406f60704b61b65e3c1afc), with a test key as the signer, a claim of all 16,235.24 USDT to a new address succeeds; with the real signer in place, it reverts.
- [The signer key](https://etherscan.io/address/0x8d283d4114f2e55f4b7f0bf8f084e93890d57eeb), a plain account, holds the admin role, which can upgrade the contract, replace the signer or withdraw.

## Reviewer notes

### Mechanism

The proxy runs unverified implementation 0xaa33…26dc. claim(uint256 amount, bytes32 orderId, bytes sig) (0x8127bcf2) requires not paused, amount above zero and an unused order id, then builds an EIP-712 digest of (caller, amount, orderId) under typehash 0x2e70076f…e80d and domain CashClaim (separator 0x6c2b42ee…39c3), recovers it with ecrecover and requires the result to equal slot 1 (signer()). It then pays the amount of USDT (slot 0) to the caller. setSigner (0x6c19e783), emergencyWithdraw (0x6ff1c9bc) and upgradeToAndCall check the default admin role.

### Checks

- Recomputing the digest of the real claim from these fields recovers the stored signer, which fixes the struct.
- A claim built with private key 1 (0x7e5f4552) for 16,235,240,000 USDT units to 0x…beef, sent from 0x…beef, succeeds with slot 1 set to that key and reverts 'Invalid signature' without it.
- Default admin role: the only RoleGranted log (block 24,896,261, Blockscout) grants it to 0x8d28…7eeb; no RoleRevoked log. The admin has no code, nonce 2,487, and its upgrade, setSigner and emergencyWithdraw calls succeed; from 0x…beef they revert AccessControlUnauthorizedAccount.
- Whose: the USDT comes mostly from top-ups by wallet contract 0x6039…9cd5 (an index lists about 84,318 USDT in 13 transfers, last 2 x 10,000 at block 26,542,122), whose default admin is the same 0x8d28…7eeb key, so it is the operator's; about 26,707 USDT came from two accounts with over a million transactions each (exchange hot wallets: 0x18e2…82f6, 0xf89d…aa40), sent by an unknown account holder. The code has no deposit function, no claim end time and no per-user amount, only used order ids; the signer picks each amount and the admin can withdraw at any time. Nothing on chain is owed to a named user: the balance is the operator's float.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
- 2026-12-16: whose set to operator from the funding transfers and the absence of any per-user allocation by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
