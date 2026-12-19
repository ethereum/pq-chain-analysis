---
id: contract-3f98beb4-rotate-signer-before-migrating
format: 2
title: Withdrawal vault signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the live admin can grant the signer role
  to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  code: decompiled
  code_url: code/0x5969bccb465fe901c3bd9ba7646de3b5ccd0802dc93af79f0f6efefa58be9308.sol
  copies: 3
  family: 68d7cf2d57dcacf27a490e0d839179ea
  upgradeable: 'no'
value:
  usd: 1177923
  basis: held
activity:
  txs_90d: 12774
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before any signer's account moves to real code.
evidence_level: bytecode
checks:
- id: withdrawsel
  selector: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: withdraw((bytes,address,uint256,uint256,uint48))
  says: the code has the signed withdraw function
  for:
  - evidence-1
  - what
- id: callerhash
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: nonceUsed(address,uint256)(bool)
  args:
  - '0x6d9cb9d35a788c52bbd00c98ddf555ddb48e9df2'
  - '1180043268558442501'
  is: true
  says: the nonce of that withdrawal is marked used for the account it paid, the caller
  for:
  - what
- id: callerhash2
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: nonceUsed(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1180043268558442501'
  is: false
  says: 'nonces are kept per caller: the same nonce is unused for another account'
  for:
  - what
- id: prefix
  bytecode: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the withdrawal hash is signed as an eth_sign message
  for:
  - what
- id: rolemap
  bytecode: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  has: 7f059f08e7d7ba1c82eddc57afae67f80df851baf38a099607a779825038c3ce5b
  says: after recovery the code reads the recovered address in the SIGNER_ROLE member mapping (keccak of SIGNER_ROLE
    and slot 0)
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  has: 7f8baa579f
  says: withdraw reverts InvalidSignature when the recovered address does not hold the role
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-1
  - what
- id: signerrole
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE is keccak('SIGNER_ROLE')
  for:
  - notes
- id: signer1
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9f596b4125f2b40fb3c6de4b679e7de1c443d47d'
  is: true
  says: 0x9f59...d47d holds the signer role
  for:
  - notes
- id: signer2
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x68382d6819f7e3033b273694cd95d4be833edbee'
  is: true
  says: 0x6838...dbee holds the signer role
  for:
  - notes
- id: s1code
  code: '0x9f596b4125f2b40fb3c6de4b679e7de1c443d47d'
  is: empty
  says: signer 0x9f59...d47d has no code
  for:
  - notes
- id: s2code
  code: '0x68382d6819f7e3033b273694cd95d4be833edbee'
  is: empty
  says: signer 0x6838...dbee has no code
  for:
  - notes
- id: roleadmin
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - evidence-3
  - justification
- id: admin
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: true
  says: 0xa07a...70bb holds the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admincode
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  says: the admin has no code
  for:
  - evidence-3
- id: adminnonce
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 60
  says: 'the admin has nonce 60: a live key'
  for:
  - evidence-3
- id: grant-ok
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: grantRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x1111111111111111111111111111111111111111'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: ''
  says: the admin can grant the signer role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: revoke-ok
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: revokeRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x9f596b4125f2b40fb3c6de4b679e7de1c443d47d'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: ''
  says: the admin can revoke a signer at the block
  for:
  - action
- id: grant-dead
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: grantRole(bytes32,address)()
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f'
  says: an account without the admin role cannot grant it
  for:
  - evidence-3
- id: mw-dead
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: managerWithdraw(address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe2517d3f000000000000000000000000000000000000000000000000000000000000dead0b84ee281e5cf521a9ad54a86fafe78946b157177e231bd8ae785af4d3b3620f'
  says: managerWithdraw needs FUND_MANAGER_ROLE
  for:
  - notes
- id: fm
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0b84ee281e5cf521a9ad54a86fafe78946b157177e231bd8ae785af4d3b3620f'
  - '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: true
  says: the admin also holds FUND_MANAGER_ROLE
  for:
  - notes
- id: paused
  call: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - notes
- id: tx
  tx: '0x56dfff5ba429d252c1d48d61486b506d30b3f5f5c25229b15fb73183b6e95d67'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle sent to the ERC-4337 EntryPoint succeeded
  for:
  - evidence-2
- id: wlog
  logs: '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  topic: '0x8e7cffd3059dabab9850e8d5537f8a291f7c5ed69254d02609751c9afdaaeb1d'
  from: 26344652
  to: 26344652
  min: 1
  says: the vault emitted its withdrawal event in that block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  is: '125999999839921656114'
  says: the vault holds 126 ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  is: '601282584208'
  says: the vault holds 601,282.58 USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3f98beb42c618d31c4f60008de15401bdc84f83f'
  is: '349948409188'
  says: the vault holds 349,948.41 USDC
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f98beb4, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified signed-withdrawal vault (bytecode evidence, candidate; 126 ETH, 601,282.58 USDT, 349,948.41
    USDC; project and whose not established). withdraw pays the caller once ECDSA (precompile, all gas) recovers
    a SIGNER_ROLE member over a hash of the vault, caller, chain id, token, amount, nonce and deadline; no ERC-1271.
    Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: the signature gates the caller''s payout;
    signers 0x9f59...d47d and 0x6838...dbee have no code (nonce 0); the live admin 0xa07a...70bb (nonce 60) can
    grant and revoke SIGNER_ROLE and, as FUND_MANAGER_ROLE holder, move the money with managerWithdraw, so nothing
    locks. Refuter agreed with no objection (it disassembled the code itself).'
related: []
---

## What happens

This vault pays the caller ETH or tokens when a key with its signer role signs the withdrawal with ECDSA; it holds 126 ETH, 601,283 USDT and 349,948 USDC. If a signer's account takes real code, its withdrawals stop; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x3f98beb42c618d31c4f60008de15401bdc84f83f#code) recovers the signer with ECDSA and requires it to hold the signer role; the code has no ERC-1271 check.
- [A withdrawal](https://etherscan.io/tx/0x56dfff5ba429d252c1d48d61486b506d30b3f5f5c25229b15fb73183b6e95d67) paid out through the ERC-4337 EntryPoint at block 26,344,652.
- [0xa07a...70bb](https://etherscan.io/address/0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb), an account with nonce 60, holds the admin role over the signer role.

## Reviewer notes

### Mechanism

Unverified, 5,581 bytes, not a proxy: an OpenZeppelin AccessControl and Pausable vault with withdraw((bytes,address,uint256,uint256,uint48)) 0xd833caee and managerWithdraw 0xcdc09b4b. withdraw (non-reentrant, not when paused) checks the deadline, that the caller has not used the nonce and a non-zero amount, hashes this contract, the caller, the chain id, token, amount, nonce and deadline, applies the eth_sign prefix, recovers with OpenZeppelin ECDSA (precompile 1, all remaining gas) and reads the recovered address in the SIGNER_ROLE member mapping (slot 0x059f08e7...ce5b); if unset it reverts InvalidSignature (0x8baa579f). Then it marks the caller's nonce used, pays the caller (ETH for token zero, else a token transfer) and emits 0x8e7cffd3...eb1d. The signature gates the caller's payout, not an act the signer can do directly; the other exit, managerWithdraw, needs FUND_MANAGER_ROLE. The default admin role administers SIGNER_ROLE and is held by 0xa07ae4bd...70bb (no code, nonce 60), which also holds FUND_MANAGER_ROLE; it was granted these and PAUSER_ROLE at deployment (block 24,130,786), when 0x9f596b41...d47d got SIGNER_ROLE. Both recovered signers, 0x9f596b41...d47d and 0x68382d68...dbee, hold SIGNER_ROLE, have no code and nonce 0. Not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: erc1271: the runtime code has no ERC-1271 selector (0x1626ba7e) and no code-size branch before the role check; a signer with real code is not asked another way.
- Ruled out: direct-path / signed-shortcut-lost: a withdrawal pays the caller, not the signer, and the signer cannot pay a user without signing; managerWithdraw is the fund manager's own exit and needs FUND_MANAGER_ROLE (a call from 0x...dead reverts with that error).
- Ruled out: rechecked-later: the vault checks the signature only inside the caller's own withdraw transaction; nobody holds it as a voucher the signer could void, beyond an unsent withdrawal that the signer would simply sign again with a new key.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas, so EIP-8151's higher cost fixes no gas amount here; the family has no replays.
- Ruled out: impact: the fund manager's managerWithdraw still moves the money if signed withdrawals stop, so nothing is locked; liveness.
- Ruled out: whose money: the vault pays withdrawals to callers on the operator's signature; nothing read shows whether the balances are users' or the operator's, so whose is left empty.
- Ruled out: project: no verified source, chain name or explorer tag names the team; project left empty.
- Ruled out: copies: the family has 3 addresses and this one is the richest (about $1.18M of $1.18M); the dossier lists no other copy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
