---
id: contract-24e830d3-claim-signer
format: 2
title: TAStakingV2 pays any USDT claim signed by one forgeable ECDSA key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim and the contract cannot be upgraded, so the fix is a redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  name: TAStakingV2
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x24e830d3205e08bc124d8de8a3cfea28cab8a313#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8a746def6502ae8bab2f2ab024a90788a929ae16"
value:
  usd: 10161
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy staking with claims checked by a post-quantum signature scheme, and move the USDT out with withdrawPool.
evidence_level: bytecode
checks:
- id: name
  bytecode: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  has: "54415374616b696e675632"
  says: the EIP-712 domain name in the code is TAStakingV2
  for: [name]
- id: claim-sel
  bytecode: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  has: 63d5fa19a9
  says: the code has the signed USDT claim function 0xd5fa19a9
  for: [what]
- id: typehash
  bytecode: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  has: b385619f0c6f350c0c4bb882f1fca3f518db25f8b16a54c51cafad41ebf57cd3
  says: the claim typehash that the real claim's digest uses is in the code
  for: [what, notes]
- id: no1271
  bytecode: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature, so the signer is an ECDSA key
  for: [justification, evidence-1]
- id: signer
  storage: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  slot: "0x7"
  is: "0x0000000000000000000000008c722b8a58fbd519c21f2ef8bf09c13e6f85accc"
  says: slot 7 holds the claim signer at the block
  for: [what, evidence-1, notes]
- id: signer-code
  code: "0x8c722b8a58fbd519c21f2ef8bf09c13e6f85accc"
  is: empty
  says: the signer is a plain account
  for: [notes]
- id: paused
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  fn: paused()(bool)
  is: "false"
  says: the contract is not paused
  for: [notes]
- id: tx
  tx: "0xdd30c50b830ab7af0e26a1fd4b8112048d0d72c5969d1ff7e9d61165232d598c"
  to: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  ok: true
  says: a real USDT claim to this contract succeeded shortly before the block
  for: [evidence-1]
- id: balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x24e830d3205e08bc124d8de8a3cfea28cab8a313"]
  is: "10170762421"
  says: the contract holds 10,170.76 USDT
  for: [what, evidence-2]
- id: forged
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0xd5fa19a9000000000000000000000000000000000000000000000000000000025e3984b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a9b0c37ca28aa4e8db0c9a054ced287ff4eee4fb84dd3446f0b129bfe73b8e5c759aebe4e58a5418d4cbe338a2dce60f91334f48bdb8a2a30d683f060c24e0921c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x24e830d3205e08bc124d8de8a3cfea28cab8a313":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000007": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key as the signer, its signed claim of all the USDT to a new address, burning no TA, succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0xd5fa19a9000000000000000000000000000000000000000000000000000000025e3984b500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041a9b0c37ca28aa4e8db0c9a054ced287ff4eee4fb84dd3446f0b129bfe73b8e5c759aebe4e58a5418d4cbe338a2dce60f91334f48bdb8a2a30d683f060c24e0921c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Invalid signature
  says: the same claim with the real signer in place reverts
  for: [evidence-2]
- id: owner
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  fn: owner()(address)
  is: "0x8a746def6502ae8bab2f2ab024a90788a929ae16"
  says: the owner at the block
  for: [admin, evidence-3, action]
- id: owner-code
  code: "0x8a746def6502ae8bab2f2ab024a90788a929ae16"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: the owner is an account with an EIP-7702 delegation
  for: [evidence-3]
- id: set-owner
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x8a746def6502ae8bab2f2ab024a90788a929ae16"
  is: "0x"
  says: the owner can replace the signer, with another key
  for: [evidence-3, justification]
- id: set-other
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef"
  says: another account cannot replace the signer
  for: [evidence-3]
- id: wd-owner
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0x7c4304ff000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x8a746def6502ae8bab2f2ab024a90788a929ae16"
  is: "0x"
  says: the owner can withdraw USDT without a signature
  for: [action, evidence-3]
- id: wd-other
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0x7c4304ff000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef"
  says: another account cannot withdraw
  for: [evidence-3]
- id: stake-count
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  fn: nextStakeId()(uint256)
  is: "898"
  says: the contract has recorded 898 stake orders
  for: [notes]
- id: order-owner
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  data: "0x18daad3b00000000000000000000000000000000000000000000000000000000000001c800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: Not order owner
  says: a stake withdrawal of order 456 from anyone but its staker reverts 'Not order owner'
  for: [whose, notes]
- id: unstake-order
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  fn: stakeOrders(uint256)(address,address,uint256,bool)
  args: [857]
  is: ["0xbf8df2938ee2a02d8d9734be6633d2065ed34a2a", "0xdac17f958d2ee523a2206206994597c13d831ec7", "321000000", true]
  says: stake order 857 was 321 USDT of 0xbf8df293, now withdrawn
  for: [whose, notes]
- id: unstake-tx
  tx: "0x9d3ac528f1249ea15bbe27091e03d085dc82ab18f6a22e6256ac2783f6c1c8f0"
  to: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  ok: true
  says: a staker's signed withdrawal of stake order 857 succeeded
  for: [whose, notes]
- id: unstake-out
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000024e830d3205e08bc124d8de8a3cfea28cab8a313", "0x000000000000000000000000bf8df2938ee2a02d8d9734be6633d2065ed34a2a"]
  from: 26612899
  to: 26612899
  has: "13221240"
  min: 1
  says: that withdrawal paid the order's 321 USDT back to its staker 0xbf8df293
  for: [whose, notes]
- id: stake-tx
  tx: "0x480036144f4740296fcf872d05cde1e9db62873eba39cf9e4c54a169b83ad9c5"
  to: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  ok: true
  says: a user's signed stake call to this contract succeeded
  for: [whose, notes]
- id: stake-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a8ea1b62cec9ecb75a2c191a6b51910c598a697e", "0x00000000000000000000000024e830d3205e08bc124d8de8a3cfea28cab8a313"]
  from: 26410805
  to: 26410805
  has: "53c69c080"
  min: 1
  says: in that stake the user 0xa8ea1b62 paid 22,488.4 USDT into the contract
  for: [whose, notes]
- id: stake-open
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  fn: stakeOrders(uint256)(address,address,uint256,bool)
  args: [456]
  is: ["0xa8ea1b62cec9ecb75a2c191a6b51910c598a697e", "0xdac17f958d2ee523a2206206994597c13d831ec7", "22488400000", false]
  says: stake order 456 records that user's 22,488.4 USDT as staked and not withdrawn
  for: [whose, notes]
- id: stake-big
  call: "0x24e830d3205e08bc124d8de8a3cfea28cab8a313"
  fn: stakeOrders(uint256)(address,address,uint256,bool)
  args: [346]
  is: ["0xc15fbcc12dd3b7aafe6f7ea92ebdc2b42575f8d7", "0xdac17f958d2ee523a2206206994597c13d831ec7", "120000000000", false]
  says: one open stake order alone records 120,000 USDT owed back to its staker, more than the contract holds
  for: [whose, notes]
- id: topup
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000008a746def6502ae8bab2f2ab024a90788a929ae16", "0x00000000000000000000000024e830d3205e08bc124d8de8a3cfea28cab8a313"]
  from: 26587251
  to: 26587251
  has: "9af8da00"
  min: 1
  says: the owner sent 2,600 USDT into the contract by a plain transfer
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
  note: "tools/verify_card.py, another model, from --prepare: claim recovers against slot 7, no 1271; forged claim of the USDT succeeds; owner setSigner and withdrawPool shown; whose kept open as a question"
  claims: "7d0d942a540fafd51c6ffa39fb8011cb6a8707335dfe06be185057d3e0305e71"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only signed claims; whose mixed: staker deposits recorded per order (calls, stake and unstake txs) beside owner top-ups (log at 26587251)"
  claims: "871c3a876ba84db00691f53c6a6cc8995f39f0313f61d64dc78c78a7be75a0e4"
related:
- contract-24e830d3-rotate-signer-before-migrating
- contract-24e830d3-sender-gas-limits
---

## What happens

This staking contract pays USDT to a caller who presents a claim for an amount signed by one stored key, checked with ECDSA only. It holds 10,170 USDT. A quantum attacker who recovers that key can sign claims of what it holds to fresh addresses.

## Evidence

- [A real claim](https://etherscan.io/tx/0xdd30c50b830ab7af0e26a1fd4b8112048d0d72c5969d1ff7e9d61165232d598c) succeeded; [the code](https://etherscan.io/address/0x24e830d3205e08bc124d8de8a3cfea28cab8a313#code) compares the recovered signer with one stored key and never asks ERC-1271.
- On [this contract](https://etherscan.io/address/0x24e830d3205e08bc124d8de8a3cfea28cab8a313), with a test key as the signer, a claim of all 10,170.76 USDT to a new address succeeds; with the real signer in place, it reverts.
- [The owner](https://etherscan.io/address/0x8a746def6502ae8bab2f2ab024a90788a929ae16) can only swap in another signer key or withdraw the USDT; the contract cannot be upgraded.

## Reviewer notes

### Mechanism

Unverified code (12,699 bytes), not a proxy. The USDT claim (0xd5fa19a9) takes (usdt, ta, nonce, deadline, signature), hashes (caller, usdt, ta, nonce, deadline) under typehash 0xb385619f…7cd3 and domain TAStakingV2 1, recovers it with ECDSA and reverts 'Invalid signature' unless it equals slot 7. It pays the USDT to the caller and burns the signed TA amount. The stake, restake and stake withdrawal functions take the same signer. setSigner (0x6c19e783) and withdrawPool (0x7c4304ff, pays the owner) are onlyOwner.

### Checks

- Recomputing the digest of the real claim at block 26,637,524 from these fields recovers the stored signer, which fixes the struct.
- A claim built with private key 1 (0x7e5f4552) for 10,170,762,421 USDT units and 0 TA, nonce 0, sent from 0x…beef, succeeds with slot 7 set to that key and reverts 'Invalid signature' without it.
- Block 26,638,000: signer 0x8c72…accc (no code); owner 0x8a74…ae16 (EIP-7702 delegated, nonce 186); paused false. setSigner and withdrawPool succeed from the owner and revert OwnableUnauthorizedAccount from 0x…beef.
- Team: no check names one, so project stays empty.
- whose mixed: users stake USDT in with a signed call that pulls it by transferFrom and records a stake order (staker, token, amount, withdrawn); only that staker can withdraw the order, and a signed withdrawal pays the amount back to them. Of 898 orders, open USDT orders record more than the balance (one alone 120,000 USDT). The owner also tops the balance up by plain transfers, and the signed USDT claims draw on the same balance. So the USDT is stakers' deposits and the operator's float together.

### History

- 2026-12-16: filed under discover task #2957; the existing cards cover the migration notice and the gas limits.
- 2026-12-16: checked by casparschwa's agent (#2999); stays a candidate while whose is open.
- 2026-12-16: whose set to mixed from users' open USDT stake orders and the owner's top-ups by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
