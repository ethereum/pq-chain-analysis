---
id: dbridge-a7c14010-signer-quorum
format: 2
title: DBridge pays withdrawals on its relayers' ECDSA signatures
status: candidate
severity: MEDIUM
justification: "Forged relayer keys pay the pooled deposits; the admin can hand the role to a post-quantum contract that pays users out."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xa7c14010afa616fa23a2bb0a94d76dd57dde644d"
  name: "DBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa7c14010afa616fa23a2bb0a94d76dd57dde644d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the signer setting to a contract that checks post-quantum signatures and approves a one-time signer for each payout."
evidence_level: source
checks:
- id: vow-balance
  call: '0x1bbf25e71ec48b84d773809b4ba55b6f4be946fb'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  is: 567038455360681037752449153
  says: the bridge holds 567,038,455 VOW at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: vow-supply
  call: '0x1bbf25e71ec48b84d773809b4ba55b6f4be946fb'
  fn: totalSupply()(uint256)
  is: 1142857140146587694443542660
  says: the VOW supply is 1,142,857,140, so the bridge holds about half of it
  for:
  - what
  - evidence-3
- id: role-caller
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 299
  has: require(hasRole(RELAYER_ROLE, _msgSender()), "Not a relayer");
  says: only a relayer account can send a withdrawal request in
  for:
  - what
- id: sigcount
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 315
  has: withdrawData.signatures.length >= 3,
  says: the withdrawal request must carry at least three signatures
  for:
  - what
  - justification
- id: no-distinct
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  lines: [321, 326]
  has: 'hasRole(RELAYER_ROLE, signers[i]),'
  says: 'bridge checks only that each recovered signer holds the relayer role, not that the signers differ'
  for: [what, notes]
- id: rec
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 509
  has: signers[i] = ECDSA.recover(hash, _signature);
  says: _verifyWithdraw recovers each signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: role-sig
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 323
  has: hasRole(RELAYER_ROLE, signers[i]),
  says: every recovered signer must hold the relayer role
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 459
  has: IERC20(txn.tokenAddress).safeTransfer(txn.sender, txn.amount);
  says: withdraw transfers the amount to the depositor the verified request names
  for:
  - what
  - evidence-2
- id: mint
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 457
  has: IDToken(txn.tokenAddress).mint(txn.sender, txn.amount);
  says: for mintable tokens withdraw mints the amount instead
  for:
  - what
- id: dep
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 270
  has: IERC20(tokenAddress).safeTransferFrom(
  says: deposit pulls the depositor's own tokens into the bridge
  for:
  - whose
- id: unpaused
  call: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  fn: paused()(bool)
  is: false
  says: the bridge is live, not paused
  for:
  - notes
- id: admin-role
  source: '0xa7c14010afa616fa23a2bb0a94d76dd57dde644d'
  file: contracts/DBridge.sol
  line: 128
  has: '_grantRole(DEFAULT_ADMIN_ROLE, msg.sender);'
  says: 'the deployer holds the admin role, which grants the other roles, the relayer role included'
  for: [justification, notes]
- id: one-time-run
  ref: 'https://github.com/skylenet/pq-chain-analysis/blob/c9355e577f7ecbfea4c6557547050b7836046306/runs/5330-one-time-signer/output.txt'
  says: 'a fork run at the block: test_dbridge_a7c14010 passes; the post-quantum batch pays the pool out and the other signatures are refused'
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26350-4ead-768b-b064-36c83e0a898a, GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and node agree: three relayer-role ecrecover signatures verify a withdrawal naming any sender, withdraw pays the pool, the bridge is live and immutable, and the relayers can sign the VOW out."
  claims: "739064f3f220cc5018621844da7a5fc6527534611e89dea32228e42f7f67bd4d"
related: []
---

## What happens

The live bridge holds 567,038,455 VOW, about half the supply, from deposits. bridge, sent by a relayer, verifies a withdrawal on three relayer ECDSA signatures that need not differ; withdraw pays or mints to the named depositor. Forging one relayer key drains the held VOW.

## Evidence

- [_verifyWithdraw](https://etherscan.io/address/0xa7c14010afa616fa23a2bb0a94d76dd57dde644d#code) recovers each signature with ECDSA, and bridge requires every signer to hold the relayer role.
- [withdraw](https://etherscan.io/address/0xa7c14010afa616fa23a2bb0a94d76dd57dde644d#code) then transfers or mints the amount to the depositor the verified request names.
- The bridge holds 567,038,455 [VOW](https://etherscan.io/token/0x1bbf25e71ec48b84d773809b4ba55b6f4be946fb) at the block, about half the token's 1,142,857,140 supply.

## Reviewer notes

### Mechanism

deposit (DBridge.sol 236-294) takes the depositor's tokens in by transferFrom (270) or burns them (268). bridge (298-352) requires the caller to hold RELAYER_ROLE (299) and at least three signatures (315); _verifyWithdraw (478-512) recovers each with ECDSA.recover (509) and bridge requires every recovered signer to hold RELAYER_ROLE (322-325). It marks the transaction verified (342). withdraw (440-470) then pays txn.sender by transfer (459) or mint (457). At block 26,600,000 the bridge is live (paused false) and holds 567,038,455 VOW, about half the token's 1,142,857,140 supply, pulled in by deposits (the value tool prices no VOW, so value.usd stays 0). The code is immutable: no proxy, no upgrade selector, and it has no owner or admin getter. The held funds have a way out to a new deployment: three relayer signatures verify a withdrawal for any depositor address (331), and withdraw pays it by safeTransfer (459). Rated MEDIUM (exposure rubric, step 3; the one-time-signer route, the owner, 2026-12-26): the admin 0xfaf28f1b can hand its admin role, and with it the relayer role, to a new contract that checks a post-quantum signature and, inside one payout, installs an address recovered from a made-up signature, then removes it. A fork run at the block shows it: the three relayers are revoked and all 567,038,455 VOW paid out; bridge does not require distinct signers, so one made-up signature sent three times passes, while an ordinary ECDSA key's signature, a batch with the receiver changed and the made-up signature sent straight to the bridge are refused.

### Checks

- eth_getCode at block 26,600,000: 11,256 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xa7c14010afa616fa23a2bb0a94d76dd57dde644d: verified, name DBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- paused() false and value $0 (the tool prices no VOW) at block 26,600,000; the bridge holds 567,038,455 VOW.
- grantRole installs only ECDSA keys, but run from a contract with a post-quantum check it sets a one-time signer for each payout (the fork run).
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
- 2026-12-26: #5330: CRITICAL to MEDIUM at step 2 by the one-time-signer route (the owner, 2026-12-26): a fork run at the block shows the contract's own administration ending the forgery and paying the pool out.
