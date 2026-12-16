---
id: contract-215e278c-claim-signer
format: 2
title: Referral Claim payouts rest on one forgeable ECDSA signer key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim and no other scheme is accepted, so the fix is an upgrade by the admin.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x215e278c44787dffd33b58311a0e9bb0657c1d8d#code
  proxy_of: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
value:
  usd: 89196
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the claim check to a post-quantum signature, or withdraw the ETH and USDC with emergencyWithdraw.
evidence_level: bytecode
checks:
- id: impl
  storage: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001a1423ec086f0097fa322247c5c136cfd0a54355"
  says: the proxy runs implementation 0x1a1423ec
  for: [evidence-1]
- id: name
  bytecode: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  has: 526566657272616c20436c61696d
  says: the code's EIP-712 domain name is Referral Claim
  for: [what]
- id: rec
  bytecode: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  has: 60015afa1561115e57
  says: the claim signature is recovered by a call to the ECDSA precompile
  for: [what, evidence-1, justification]
- id: role
  bytecode: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  has: 6001600160a01b031660009081527fed82e8858f919528fd86c81da277f0812ef4876fae8bc5251645af9640d3f49f60205260409020546117de9060ff16611ca456
  says: the recovered address must be a member of the signer role
  for: [what, evidence-1, justification]
- id: invalid
  bytecode: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  has: 6d24b73b30b634b21039b4b3b732b960911b
  says: a non-member reverts with Invalid signer
  for: [evidence-1]
- id: no1271
  bytecode: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for: [evidence-1, justification, action]
- id: no1271-legacy
  bytecode: "0x1a1423ec086f0097fa322247c5c136cfd0a54355"
  has: 20c13b0b
  absent: true
  says: the implementation never asks the legacy isValidSignature
  for: [justification, notes]
- id: srcount
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "1"
  says: the signer role has one member
  for: [what, evidence-2]
- id: srmember
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0"]
  is: "0x403bbcd597cb3e55251fcd8cbb7eec6490af063c"
  says: the one signer key is 0x403bbcd5
  for: [evidence-2, notes]
- id: sg-code
  code: "0x403bbcd597cb3e55251fcd8cbb7eec6490af063c"
  is: empty
  says: the signer key is a plain account
  for: [notes]
- id: paused
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  fn: paused()(bool)
  is: "false"
  says: claims are not paused at the block
  for: [notes]
- id: tx
  tx: "0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8"
  to: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  ok: true
  says: a real batch claim sent to this proxy succeeded
  for: [evidence-2]
- id: admcount
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000"]
  is: "1"
  says: the default admin role has one member
  for: [evidence-3, admin]
- id: adm
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"]
  is: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  says: the default admin is 0x7a4a50b2
  for: [evidence-3, admin, action, justification, notes]
- id: adm-code
  code: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  is: empty
  says: the admin is a plain account
  for: [evidence-3]
- id: adm-nonce
  nonce: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  is: 3
  says: the admin account has sent transactions
  for: [evidence-3]
- id: upgrade
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  data: "0x4f1ef2860000000000000000000000001a1423ec086f0097fa322247c5c136cfd0a5435500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  is: "0x"
  says: the admin can upgrade the proxy at the block
  for: [evidence-3, upgradeable, action, justification]
- id: upgrade-other
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  data: "0x4f1ef2860000000000000000000000001a1423ec086f0097fa322247c5c136cfd0a5435500000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  says: an account without the admin role cannot upgrade
  for: [evidence-3]
- id: grant
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  data: "0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  is: "0x"
  says: the admin can grant the signer role to another key
  for: [evidence-3]
- id: ew-eth
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  data: "0x6ff1c9bc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  is: "0x"
  says: the admin can withdraw the ETH without a signature
  for: [action, notes, whose]
- id: ew-usdc
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  data: "0x6ff1c9bc000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  from: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  is: "0x"
  says: the admin can withdraw the USDC without a signature
  for: [action, notes, whose]
- id: ew-usdt
  call: "0x215e278c44787dffd33b58311a0e9bb0657c1d8d"
  data: "0x6ff1c9bc000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"
  from: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  reverts: true
  says: emergencyWithdraw reverts for USDT at the block
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x215e278c44787dffd33b58311a0e9bb0657c1d8d"]
  is: "35803880410000000072"
  says: the contract holds 35.80 ETH
  for: [what]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x215e278c44787dffd33b58311a0e9bb0657c1d8d"]
  is: "19808008656"
  says: the contract holds 19,808.01 USDT
  for: [what]
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x215e278c44787dffd33b58311a0e9bb0657c1d8d"]
  is: "18930876310"
  says: the contract holds 18,930.88 USDC
  for: [what]
- id: fund-usdc
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26632367
  to: 26632367
  topics:
  - "0x000000000000000000000000071e944d0ec39b4f8fdc3903824bb99c86cc41c0"
  - "0x000000000000000000000000215e278c44787dffd33b58311a0e9bb0657c1d8d"
  min: 1
  says: fee contract 0x071e944d sent USDC to this contract at block 26,632,367
  for: [whose, notes]
- id: fund-usdt
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26632367
  to: 26632367
  topics:
  - "0x000000000000000000000000071e944d0ec39b4f8fdc3903824bb99c86cc41c0"
  - "0x000000000000000000000000215e278c44787dffd33b58311a0e9bb0657c1d8d"
  min: 1
  says: fee contract 0x071e944d sent USDT to this contract at block 26,632,367
  for: [whose, notes]
- id: fund-tx
  tx: "0x8b5e1053f59302217db049e28fed6129a9043781ccd1b37658e2c1545901db13"
  to: "0x071e944d0ec39b4f8fdc3903824bb99c86cc41c0"
  ok: true
  says: the top-up came in a successful call to the fee contract
  for: [whose, notes]
- id: fc-admin
  call: "0x071e944d0ec39b4f8fdc3903824bb99c86cc41c0"
  fn: getRoleMember(bytes32,uint256)(address)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0"]
  is: "0x7a4a50b24435de698ca3d432c019c906c1e010c3"
  says: the fee contract's default admin is this contract's admin, 0x7a4a50b2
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
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers via precompile 1 and requires the one SIGNER_ROLE member, no 1271; checks re-read ok; whose kept open as a question"
  claims: "fcda8705434917b39ed34055471d4ee50517b1d5344055c3b2b36baa90e8d78c"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer per bytecode checks; whose operator: fee contract under the same admin tops it up (logs at 26632367), no per-user amount, admin withdraws"
  claims: "da701df44ae592f6a2b657d60760110a9a9b0b3fdd7089c4ae63f920da5deb03"
related:
- contract-215e278c-rotate-signer-before-migrating
---

## What happens

This Referral Claim contract pays the recipient, tokens and amounts named in a claim when its one signer key signs it, checked with ECDSA only. It holds 35.80 ETH, 19,808 USDT and 18,930 USDC. A quantum computer that recovers that key could sign claims in its name.

## Evidence

- The [runtime code](https://etherscan.io/address/0x1a1423ec086f0097fa322247c5c136cfd0a54355#code) recovers the claim signer with ECDSA, reverts "Invalid signer" unless it holds the signer role, and never asks ERC-1271.
- [A real batch claim](https://etherscan.io/tx/0xacb425874006d4978d541040d254d9816dd9b5b3be56b4591107f7655b1175f8) succeeded; the signer role has one member, [0x403bbcd5](https://etherscan.io/address/0x403bbcd597cb3e55251fcd8cbb7eec6490af063c).
- The one admin, a [plain account](https://etherscan.io/address/0x7a4a50b24435de698ca3d432c019c906c1e010c3), can upgrade the proxy or grant the role to another ECDSA key; others cannot.

## Reviewer notes

### Mechanism

Unverified; read from bytecode and the decompiled code of the PQ-17 card. The proxy runs UUPS implementation 0x1a1423ec. Claim functions 0x23f03c26 (one token) and 0xf92970eb (a batch: userId, claimId, tokens, amounts, recipient, deadline, signature) require not paused, non-zero ids and recipient, a future deadline and an unused claim id, rebuild an EIP-712 hash (domain name Referral Claim), recover it with ECDSA (precompile 1) and require the recovered address in the signer role, then pay the recipient from the contract's balance. No ERC-1271 path, so a new signer is still an ECDSA key; only an upgrade by the default admin changes the scheme. emergencyWithdraw (default admin only) sends ETH or a token balance to the caller.

### Checks

- Block 26,638,000: signer role has one member 0x403bbcd5 (no code); default admin role has one member 0x7a4a50b2 (no code, nonce 3); paused() false.
- upgradeToAndCall from the admin succeeds as a call; from 0x…beef it reverts with AccessControlUnauthorizedAccount. grantRole from the admin succeeds.
- emergencyWithdraw from the admin succeeds for ETH and USDC and reverts for USDT.
- The EIP-712 struct of a claim was not reconstructed from the unverified code, so no test claim was signed; the card claims no built signature.
- No per-user allocation read was found on the claim path in the decompiled code; whether the backend bounds amounts is not shown on chain.
- whose, operator: the USDC and USDT come from fee contract 0x071e944d (a top-up at block 26,632,367), whose default admin is this contract's admin 0x7a4a50b2. No amount is stored per user; the signer sets each payout, claims carry only their own deadline, and the admin can withdraw ETH and USDC at the block. Nothing on chain is owed to a named claimant.
- Ruled out: an ERC-1271 or legacy isValidSignature call in the implementation.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
- 2026-12-16: whose settled as operator (funded by the team's fee contract, nothing stored per claimant) by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.
