---
id: contract-d56c14aa-signed-shortcut-lost
format: 2
title: ynETH MAX Withdrawer holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only the signed way breaks, for accounts that take real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  project: yieldnest
  code: bytecode
  code_url: https://etherscan.io/address/0xd56c14aae5d5434076829172a0e22c5c0756a4dd#code
  proxy_of: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1aa590d2b4d2b1e280a0895dbd178049b4f9ac4b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve instead of a signed permit.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009633ff38878a2dfe853cfc6067dd1a241015ee84'
  says: the proxy's implementation slot holds 0x9633ff38
  for:
  - what
- id: admin-slot
  storage: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001aa590d2b4d2b1e280a0895dbd178049b4f9ac4b'
  says: the proxy's admin slot holds 0x1aa590d2
  for:
  - what
  - project
- id: admin-owner
  call: '0x1aa590d2b4d2b1e280a0895dbd178049b4f9ac4b'
  fn: owner()(address)
  is: '0xb5b52c63067e490982874b0d0f559668bbe0c36b'
  says: the proxy admin is owned by 0xb5b52c63
  for:
  - notes
  - project
- id: team-timelock
  ref: https://github.com/yieldnest/yieldnest-vault/blob/680d74bc22bec02b8dd653307339bd067b42e1ae/deployments/ynETHx-1.json#L4
  says: YieldNest's own deployment file names 0xb5b52c63 as its ynETHx timelock, the owner of this proxy's admin
  for:
  - project
- id: timelock-delay
  call: '0xb5b52c63067e490982874b0d0f559668bbe0c36b'
  fn: getMinDelay()(uint256)
  is: 86400
  says: the admin owner is a timelock with a one-day delay
  for:
  - notes
- id: name
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  fn: name()(string)
  is: ynETH MAX Withdrawer
  says: the token's name is ynETH MAX Withdrawer
  for:
  - what
- id: symbol
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  fn: symbol()(string)
  is: ynETHxWithdrawer
  says: the token's symbol is ynETHxWithdrawer
  for:
  - what
- id: paused
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  fn: paused()(bool)
  is: true
  says: the vault is paused
  for:
  - evidence-3
  - what
- id: supply
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  fn: totalSupply()(uint256)
  is: 0
  says: the share supply is zero
  for:
  - evidence-3
  - what
- id: assets
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault reports zero total assets
  for:
  - evidence-3
  - what
- id: get-assets
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  fn: getAssets()(address[])
  is: []
  says: the vault's registered asset list is empty
  for:
  - evidence-3
  - what
- id: permit-sel
  selector: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ECDSA recovery calls the signature precompile with all gas
  for:
  - evidence-1
  - what
- id: ecdsa-half
  bytecode: '0x9633ff38878a2dfe853cfc6067dd1a241015ee84'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery checks s against the ECDSA half-order
  for:
  - evidence-1
- id: permit-accepts
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b110896d3d30a2e7cb647c1bc1ab888a6dee9711da09d09c09a2f166a1d3aaff06f3a3b2ae57da44a304f53c57af7bb7aae11cadac7fbbae94e3d2cdd52cd40a3'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a permit signed by a holder is accepted when another address sends it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong-holder
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b110896d3d30a2e7cb647c1bc1ab888a6dee9711da09d09c09a2f166a1d3aaff06f3a3b2ae57da44a304f53c57af7bb7aae11cadac7fbbae94e3d2cdd52cd40a3'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: the same signature reverts with ERC2612InvalidSigner for another holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad-sig
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0xf645eedf'
  says: a malformed signature reverts with ECDSAInvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-call
  call: '0xd56c14aae5d5434076829172a0e22c5c0756a4dd'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b110896d3d30a2e7cb647c1bc1ab888a6dee9711da09d09c09a2f166a1d3aaff06f3a3b2ae57da44a304f53c57af7bb7aae11cadac7fbbae94e3d2cdd52cd40a3'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a mock ERC-1271 contract at the holder is ignored; permit still uses the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  call: '0x00000000000000000000000000000000000000aa'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b110896d3d30a2e7cb647c1bc1ab888a6dee9711da09d09c09a2f166a1d3aaff06f3a3b2ae57da44a304f53c57af7bb7aae11cadac7fbbae94e3d2cdd52cd40a3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x36600060003760006000366000600073d56c14aae5d5434076829172a0e22c5c0756a4dd5af15063dd62ed3e60e01b6000526020600460043760206024602437602060006044600073d56c14aae5d5434076829172a0e22c5c0756a4dd5afa1560685760206000f35b60006000fd'
  says: after permit, the holder's allowance to the spender equals the signed amount
  for:
  - action
  - what
- id: approve-allowance
  call: '0x00000000000000000000000000000000000000bb'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x36600060003760006000366000600073d56c14aae5d5434076829172a0e22c5c0756a4dd5af15063dd62ed3e60e01b6000523060045260206004602437602060006044600073d56c14aae5d5434076829172a0e22c5c0756a4dd5afa1560655760206000f35b60006000fd'
  says: a contract that calls approve holds the allowance itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  ref: https://github.com/yieldnest/yieldnest-vault/blob/680d74bc22bec02b8dd653307339bd067b42e1ae/README.md
  says: YieldNest's own Max Vault repository names the team and the vault
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-d56c14aa, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This address is the YieldNest proxy named ynETH MAX Withdrawer, paused at the block with zero
    share supply and zero total assets, running the implementation 0x9633ff38878a2dfe853cfc6067dd1a241015ee84 (that
    implementation address was removed as not affected on its own). The implementation''s code has permit, which
    accepts a valid ECDSA signature for the holder and has no ERC-1271 selector, beside approve, which sets the
    caller''s own allowance by a direct call; a permit call succeeds while paused. A holder whose account takes
    real code loses permit; an EIP-7702 delegation still works. Migration notice, PQ-19, INFORMATIONAL (the study''s
    LOW is replaced); the card is a candidate because the implementation is unverified, so it rests on bytecode
    and calls. The fix is a notice: use approve directly once the account takes real code. The refuter agreed without
    objection.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: the proxy is paused with zero supply and assets, permit accepts a valid ECDSA signature for the holder and reverts otherwise, approve acts directly; no ERC-1271 selector."
  claims: "50efb9aba35ccc7e28d8e00d6e9efafdf364d4ca265b110d50db5f6266ad7dc1"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-accepts/wrong-holder/no-1271 calls show ECDSA-only permit live while paused; approve-allowance shows direct approve; project rests on admin-slot, admin-owner and team-timelock ref"
  claims: "6ffe691b44ab06b2f0dc519a5e4fe3906071b80dc7ab6844971394aafb4066aa"
related: []
---

## What happens

This paused, upgradeable YieldNest token named ynETH MAX Withdrawer has zero share supply and zero total assets. Its permit accepts a valid ECDSA signature; approve sets the same allowance by a direct call. An account that takes real code loses permit; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0x9633ff38878a2dfe853cfc6067dd1a241015ee84#code) recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x9633ff38878a2dfe853cfc6067dd1a241015ee84#code) sets the caller's own allowance with no signature.
- The [vault](https://etherscan.io/address/0xd56c14aae5d5434076829172a0e22c5c0756a4dd#readContract) is paused, with zero share supply and zero total assets.

## Reviewer notes

### Mechanism

Proxy 0xd56c14aa delegates to implementation 0x9633ff38 (unverified runtime code). Selector 0xd505accf enters permit: it checks the deadline, increments the holder's nonce, builds the EIP-712 digest with permit typehash 0x6e71edae, and recovers the signer through OpenZeppelin-style ECDSA.tryRecover, which STATICCALLs precompile 0x01 with GAS (no fixed gas amount). It reverts ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the holder, then writes the allowance (the permit harness reads it back). approve (0x095ea7b3) writes msg.sender's allowance directly. Neither ERC-1271 selector is present, and a mock ERC-1271 contract at the holder is ignored. The proxy reports name ynETH MAX Withdrawer, symbol ynETHxWithdrawer, paused true, totalSupply 0, totalAssets 0 and getAssets empty; permit is not pause-gated (a valid permit succeeds while paused). The proxy is upgradeable: its EIP-1967 admin slot holds ProxyAdmin 0x1aa590d2, owned by TimelockController 0xb5b52c63 with a one-day minimum delay. Under EIP-8151 ecrecover returns nothing for an owner with real code, so ECDSA.recover reverts ECDSAInvalidSignature; an EIP-7702 delegation still recovers. approve is unaffected and nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed-gas recovery: the ECDSA STATICCALL forwards GAS, not a fixed amount (ecrecover check), so this is not a fixed-gas issue.
- Ruled out: a signature another party re-checks later: permit is verified and used in the same call, so it is not a re-checked-signature issue.
- Ruled out: an ERC-1271 path for an owner with real code: both selectors are absent and a mock ERC-1271 contract at the holder is ignored (checks no-1271, no-1271-legacy, no-1271-call).
- Ruled out: a locked path: approve sets the caller's own allowance directly (approve-allowance), so nothing is locked; a permit allowance can be replaced by approve.
- Ruled out: a closed path: permit accepts a valid signature while paused (permit-accepts), and the proxy is upgradeable by its ProxyAdmin (impl-slot, admin-slot, admin-owner, timelock-delay), so it is not closed for good.
- Ruled out: another address: this card is the proxy 0xd56c14aa, which holds the name, pause and supply state and delegates to 0x9633ff38 (name, symbol, impl-slot).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-17: #3323: project kept from the chain and the team's record together: this proxy's admin slot holds 0x1aa590d2 (admin-slot), whose owner is 0xb5b52c63 (admin-owner), and YieldNest's own deployment file names 0xb5b52c63 as its ynETHx timelock (team-timelock); the README ref alone named no address.
- 2026-12-17: #3323: the 2026-12-10 set-aside does not apply: a reader added this row as the account in use for 0x9633ff38, which the fourth recipe never sets aside, and no 90-day call count is on record.
