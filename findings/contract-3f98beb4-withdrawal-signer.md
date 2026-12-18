---
id: contract-3f98beb4-withdrawal-signer
format: 2
title: Withdrawal vault pays any signed amount on one forgeable ECDSA signer role
status: confirmed
severity: MEDIUM
justification: Any signer-role ECDSA key releases the whole balance; the code cannot change, so the fix is a new vault.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3f98beb42c618d31c4f60008de15401bdc84f83f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 381873
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a vault that checks withdrawals with a post-quantum scheme and move the funds there with managerWithdraw.
evidence_level: bytecode
checks:
- id: withdrawsel
  selector: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: withdraw((bytes,address,uint256,uint256,uint48))
  says: the code has the signed withdraw function, which takes token, amount, nonce and deadline
  for: [what, evidence-1]
- id: prefix
  bytecode: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the withdrawal hash is signed as an eth_sign message
  for: [what]
- id: rolemap
  bytecode: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  has: 7f059f08e7d7ba1c82eddc57afae67f80df851baf38a099607a779825038c3ce5b
  says: the recovered address is looked up in the SIGNER_ROLE member mapping
  for: [what, evidence-1, justification]
- id: invsig
  bytecode: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  has: 7f8baa579f
  says: withdraw reverts InvalidSignature when the recovered address lacks the role
  for: [what, evidence-1]
- id: no1271
  bytecode: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call, so only ECDSA keys sign
  for: [what, justification]
- id: noproxy
  bytecode: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  has: 3659cfe6
  absent: true
  says: the code has no upgradeTo selector
  for: [justification]
- id: signer1
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x9f596b4125f2b40fb3c6de4b679e7de1c443d47d"]
  is: true
  says: 0x9f596b41 holds the signer role
  for: [what, notes]
- id: signer2
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x68382d6819f7e3033b273694cd95d4be833edbee"]
  is: true
  says: 0x68382d68 holds the signer role
  for: [notes]
- id: s1code
  code: "0x9f596b4125f2b40fb3c6de4b679e7de1c443d47d"
  is: empty
  says: signer 0x9f596b41 is a plain key account
  for: [what, notes]
- id: s2code
  code: "0x68382d6819f7e3033b273694cd95d4be833edbee"
  is: empty
  says: signer 0x68382d68 is a plain key account
  for: [notes]
- id: paused
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: paused()(bool)
  is: false
  says: withdrawals are not paused
  for: [what, evidence-2]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x3f98beb42c618d31c4f60008de15401bdc84f83f"]
  is: 203907659322
  says: the vault holds 203,907.66 USDT
  for: [what, evidence-2]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x3f98beb42c618d31c4f60008de15401bdc84f83f"]
  is: 112100001124
  says: the vault holds 112,100.00 USDC
  for: [what]
- id: forged
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  data: "0xd833caee000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000002f79d7f63a000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000412a138471820da7537e2e8a8a7e1ee19769ebefdd42531e3e19f8130a36423d2c1b0304a6ab5f8028f4271aec9c04c88c894d707ca774221dfb18a50b00b1f2d01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0x3f98beb42c618d31c4f60008de15401bdc84f83f":
      stateDiff:
        "0x49ed226e824de17f909ccf6ec0d74b307a936011b24dd5efe8c38ff6b71fa76e": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: ""
  says: with a test key given the signer role, its signed withdrawal of all the USDT to a new caller succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  data: "0xd833caee000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000002f79d7f63a000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000412a138471820da7537e2e8a8a7e1ee19769ebefdd42531e3e19f8130a36423d2c1b0304a6ab5f8028f4271aec9c04c88c894d707ca774221dfb18a50b00b1f2d01c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x8baa579f"
  says: the same withdrawal without that role is refused with InvalidSignature
  for: [evidence-2]
- id: roleadmin
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the default admin role administers the signer role
  for: [evidence-3, action]
- id: admin
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb"]
  is: true
  says: 0xa07ae4bd holds the default admin role
  for: [evidence-3, action]
- id: admincode
  code: "0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb"
  is: empty
  says: the admin is a plain key account
  for: [evidence-3]
- id: adminnonce
  nonce: "0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb"
  min: 60
  says: the admin has sent transactions
  for: [evidence-3]
- id: fm
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0b84ee281e5cf521a9ad54a86fafe78946b157177e231bd8ae785af4d3b3620f", "0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb"]
  is: true
  says: the admin also holds FUND_MANAGER_ROLE
  for: [evidence-3, action]
- id: mwdeny
  call: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  fn: managerWithdraw(address,address,uint256)()
  args: ["0x0000000000000000000000000000000000000000", "0x000000000000000000000000000000000000dEaD", "1"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0b84ee281e5cf521a9ad54a86fafe78946b157177e231bd8ae785af4d3b3620f"
  says: managerWithdraw needs FUND_MANAGER_ROLE
  for: [action, notes]
- id: wlog
  logs: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  topic: "0x8e7cffd3059dabab9850e8d5537f8a291f7c5ed69254d02609751c9afdaaeb1d"
  from: 26344652
  to: 26344652
  min: 1
  says: the vault emitted its withdrawal event at block 26,344,652
  for: [notes]
- id: fundusdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000559432e18b281731c054cd703d4b49872be4ed53", "0x0000000000000000000000003f98beb42c618d31c4f60008de15401bdc84f83f"]
  from: 26637963
  to: 26637963
  min: 1
  has: "00000000000000000000000000000000000000000000000000000004dee4492a"
  says: wallet 0x559432e1 tops the vault up with 20,919.37 USDT at block 26,637,963
  for: [whose, notes]
- id: fundusdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000445f16314284b43dfa1fd3cd77b9dea4a1bebd97", "0x0000000000000000000000003f98beb42c618d31c4f60008de15401bdc84f83f"]
  from: 26629579
  to: 26629579
  min: 1
  says: contract 0x445f1631 tops the vault up with USDC at block 26,629,579
  for: [whose, notes]
- id: mwtx
  tx: "0x8dba006b681ac1e4e9ed88d241cd83913fa33acdf3bdf0a634a8cf7c2f341966"
  to: "0x3f98beb42c618d31c4f60008de15401bdc84f83f"
  ok: true
  says: a managerWithdraw call to the vault succeeded at block 26,548,246
  for: [whose, notes]
- id: mwusdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003f98beb42c618d31c4f60008de15401bdc84f83f", "0x000000000000000000000000559432e18b281731c054cd703d4b49872be4ed53"]
  from: 26548246
  to: 26548246
  min: 1
  has: "0000000000000000000000000000000000000000000000000000005c8cd72060"
  says: that call sent 397,499.90 USDT from the vault back to the funding wallet 0x559432e1
  for: [whose, notes]
- id: mwusdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000003f98beb42c618d31c4f60008de15401bdc84f83f", "0x000000000000000000000000445f16314284b43dfa1fd3cd77b9dea4a1bebd97"]
  from: 26548264
  to: 26548264
  min: 1
  has: "0000000000000000000000000000000000000000000000000000003763f06460"
  says: at block 26,548,264 the vault sent 237,899.90 USDC back to the funding contract 0x445f1631
  for: [whose, notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers with ECDSA and requires SIGNER_ROLE; forged withdrawal of all USDT succeeds; no upgrade path; whose kept open as a question"
  claims: "d93b8e480c1bdf2dfd51f135d4922e60b9e82f9b0ef78b75b7fa282af0d1a087"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only withdrawal signer; whose operator: two funders top it up and managerWithdraw sent funds back to them (logs at 26548246, 26548264)"
  claims: "2c6547c7c3f1ba3ba2609156d7951ebde2d5d22a98a0fa62a7b7ef66f8a68558"
related:
- contract-3f98beb4-rotate-signer-before-migrating
---

## What happens

This vault pays its caller ETH or tokens when a key holding its signer role signs the withdrawal with ECDSA. The signature names the token and amount, with no cap beyond the balance. A quantum attacker who recovers one signer key can sign withdrawals of everything the vault holds.

## Evidence

- The [contract code](https://etherscan.io/address/0x3f98beb42c618d31c4f60008de15401bdc84f83f#code) recovers the withdrawal with ECDSA and requires the signer role; it has no ERC-1271 path.
- With a test key given the role, a withdrawal of all 203,907.66 USDT from [the vault](https://etherscan.io/address/0x3f98beb42c618d31c4f60008de15401bdc84f83f) succeeds; without it, it reverts.
- A plain key account, [0xa07ae4bd](https://etherscan.io/address/0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb), administers the signer role and can move the funds out; the code cannot be upgraded.

## Reviewer notes

### Mechanism

Unverified, 5,581 bytes, not a proxy. withdraw((signature, token, amount, nonce, deadline)) 0xd833caee (non-reentrant, not when paused) checks the deadline, an unused per-caller nonce and a non-zero amount, then hashes abi.encode(this, caller, chainid, token, amount, nonce, deadline), applies the eth_sign prefix, recovers with ECDSA and looks the result up in the SIGNER_ROLE members (slot 0x059f08e7...ce5b); otherwise InvalidSignature 0x8baa579f. It then pays the caller. The encoding was confirmed by recovering signer 0x9f596b41 from the real withdrawal in tx 0x56dfff5b. A fresh caller and nonce per withdrawal means one signer key can drain every balance. The default admin can grant or revoke the role, but only for other ECDSA keys; as FUND_MANAGER_ROLE holder it can also move the funds with managerWithdraw.

### Checks

- Block 26,638,000: 47.00 ETH, 203,907.66 USDT, 112,100.00 USDC (priced total $381,873). Not paused.
- Signers 0x9f596b41 and 0x68382d68 hold SIGNER_ROLE, no code. Admin 0xa07ae4bd: no code, nonce 66, default admin and fund manager.
- Forged withdrawal: private key 1 (0x7e5f4552), token USDT, the whole balance, nonce 7, deadline 1,900,000,000, sent from 0x…beef; it succeeds with the role slot for 0x7e5f4552 set and reverts 0x8baa579f without it.
- Ruled out: an upgrade path (no proxy slots, no DELEGATECALL, no upgradeTo); an ERC-1271 path.
- Team: no verified source, name or tag names one, so project stays empty.
- whose operator: users do not deposit here and nothing on chain is owed to a named user; the amount comes only from the signature. The vault is topped up by wallet 0x559432e1 (USDT, e.g. block 26,637,963) and contract 0x445f1631 (USDC, block 26,629,579), and the admin's managerWithdraw sent 397,499.90 USDT and 237,899.90 USDC back to those same two at blocks 26,548,246 and 26,548,264. It is the operator's float for payouts it signs.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999); stays a candidate while whose is open.
- 2026-12-16: whose set to operator from the funding top-ups and the managerWithdraw returns to the same wallets by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
