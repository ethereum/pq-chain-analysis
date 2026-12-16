---
id: contract-82b9011f-payout-signer
format: 2
title: KechienRewardPayout pays USDT on one forgeable ECDSA signer key
status: candidate
severity: MEDIUM
justification: One ECDSA key signs every payout and the code is not upgradeable, so the fix is a redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  name: KechienRewardPayout
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x82b9011fff28f04028bc66f44f981fe1dfab3cb1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x48a2a023e10e921dc833c78bb1ab896b4e02df4b"
value:
  usd: 66600
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy a payout contract that verifies claims with a post-quantum scheme, then withdraw the USDT and retire this one.
evidence_level: bytecode
checks:
- id: code
  code: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  is: contract
  says: the payout contract has code at the block
  for: [what]
- id: name
  bytecode: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  has: "4b65636869656e5265776172645061796f7574"
  says: the EIP-712 domain name in the code is KechienRewardPayout
  for: [name, what]
- id: rec
  bytecode: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature; the claim is checked with plain ECDSA only
  for: [what, justification, action]
- id: tx
  tx: "0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3"
  to: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  ok: true
  says: a real claim through selector 0x35c3c946 succeeded and paid USDT to its sender
  for: [what, evidence-1]
- id: replay-code
  replay: "0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3"
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the claim reverts, so the check is a single ECDSA recovery
  for: [what, justification, evidence-1]
- id: replay-7702
  replay: "0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3"
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, the claim still succeeds
  for: [what]
- id: is-signer
  call: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x6a7a22116621e786b3a4b73309b1c637a363f59d"]
  is: "true"
  says: the recovered key holds SIGNER_ROLE at the block
  for: [what, evidence-2]
- id: signer-eoa
  code: "0x6a7a22116621e786b3a4b73309b1c637a363f59d"
  is: empty
  says: the signer key is an account with no code; it signs off chain
  for: [notes]
- id: role-admin
  call: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for: [action, justification]
- id: grant
  selector: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  fn: grantRole(bytes32,address)
  says: the code has grantRole, which gives the signer role to a new key
  for: [action, justification]
- id: admin-holds
  call: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x48a2a023e10e921dc833c78bb1ab896b4e02df4b"]
  is: "true"
  says: 0x48a2a023 holds DEFAULT_ADMIN_ROLE at the block
  for: [action, evidence-3, admin]
- id: admin-eoa
  code: "0x48a2a023e10e921dc833c78bb1ab896b4e02df4b"
  is: empty
  says: the admin is an account with no code
  for: [evidence-3]
- id: withdraw-admin
  call: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  data: "0xf3fef3a3000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x48a2a023e10e921dc833c78bb1ab896b4e02df4b"
  is: "0x"
  says: the admin can withdraw the USDT without any signature
  for: [notes, evidence-3, action]
- id: withdraw-other
  call: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  data: "0xf3fef3a3000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  says: an account without the admin role cannot withdraw
  for: [notes]
- id: paused
  call: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  fn: paused()(bool)
  is: "false"
  says: the contract is not paused at the block
  for: [notes]
- id: no-proxy
  storage: "0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the EIP-1967 implementation slot is empty; the code is not behind a proxy
  for: [upgradeable]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"]
  is: "0"
  says: the contract holds no ETH
  for: [notes]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x82b9011fff28f04028bc66f44f981fe1dfab3cb1"]
  is: "66663620000"
  says: the contract holds 66,663.62 USDT
  for: [what, evidence-2]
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
  note: "tools/verify_card.py, another model, from --prepare: real payout recovers SIGNER_ROLE key 0x6a7a2211; checks re-read ok; whose kept open as a question"
  claims: "c0c580f71dbaf8b2421f21fcee0cf7f6c3cddb51a3194a1fd2840f6face7e8b2"
related:
- contract-82b9011f-rotate-signer-before-migrating
---

## What happens

This KechienRewardPayout contract pays USDT to the recipient named in a payout when its one signer key signs the payout, checked with ECDSA only. It holds 66,663 USDT. A quantum computer that recovers that key could sign payouts in its name.

## Evidence

- [A real claim](https://etherscan.io/tx/0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3) succeeded and paid USDT; replayed under EIP-8151 it reverts with real code at the signer, so the only check is one ECDSA recovery.
- The [signer key](https://etherscan.io/address/0x6a7a22116621e786b3a4b73309b1c637a363f59d) holds SIGNER_ROLE and the contract holds 66,663 USDT; the code never asks ERC-1271.
- The one [admin](https://etherscan.io/address/0x48a2a023e10e921dc833c78bb1ab896b4e02df4b) can grant the role to another ECDSA key or withdraw the USDT; others cannot, and the code is not behind a proxy.

## Reviewer notes

### Mechanism

Unverified code (7,415 bytes), not a proxy. Selector 0x35c3c946 takes an id, recipient, amounts, a deadline and a signature; the real transaction 0x656966e5 recovers 0x6a7a2211, which holds SIGNER_ROLE, and transfers USDT from the contract to the recipient. The EIP-712 domain is KechienRewardPayout / version 1 (from eip712Domain()). Recovering the signer of the real claim from that domain and the claim's eight struct words matches 0x6a7a2211 exactly, so the payout is gated by one ECDSA key. The code carries OpenZeppelin AccessControl (grantRole, revokeRole, getRoleAdmin, hasRole) and Pausable but not the enumerable extension. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE, held by 0x48a2a023, which can grant the role to another ECDSA key or call withdraw(address,uint256) to move the USDT out. There is no ERC-1271 path, so a replacement signer is still an ECDSA key; only a redeploy changes the scheme.

### Checks

- Block 26,638,000: SIGNER_ROLE held by 0x6a7a2211 (no code); DEFAULT_ADMIN_ROLE held by 0x48a2a023 (no code); paused() false; EIP-1967 implementation slot empty.
- The admin's withdraw(USDT, 1) succeeds as a call; from 0x…beef it reverts AccessControlUnauthorizedAccount. grantRole is present and administered by DEFAULT_ADMIN_ROLE.
- The current admin's grant is the RoleGranted log at block 26,147,191; an earlier admin 0x88f2d303 was granted then revoked (hasRole false at the block).
- No forged payout was built: a separate per-recipient nonce guard (the unsigned call reverts InvalidNonce) was not reconstructed from the unverified code, so this card makes no claim that a signature can be forged; the single-ECDSA gate rests on the real-signer recovery and the EIP-8151 replay.

### Questions

- whose: the owner or admin can withdraw the balance, which shows who controls it, not whose it is; who funded it and whose the unclaimed balance is are not read.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
