---
id: dbridge-a7c14010-signer-quorum
format: 2
title: DBridge pays withdrawals on three relayers' ECDSA signatures
status: candidate
severity: CRITICAL
justification: "Forged relayer keys pay the pooled deposits; admins can grant only ECDSA relayer roles, and nothing else pays out."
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
action: Move users to a new bridge that checks post-quantum relayer signatures.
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

The live bridge holds 567,038,455 VOW, about half its 1,142,857,140 supply, deposits it pulled in. bridge, sent by a relayer account, verifies a withdrawal on three ECDSA signatures of relayer accounts; withdraw pays or mints to the named depositor. Forging three relayer keys drains the held VOW.

## Evidence

- [_verifyWithdraw](https://etherscan.io/address/0xa7c14010afa616fa23a2bb0a94d76dd57dde644d#code) recovers each signature with ECDSA, and bridge requires every signer to hold the relayer role.
- [withdraw](https://etherscan.io/address/0xa7c14010afa616fa23a2bb0a94d76dd57dde644d#code) then transfers or mints the amount to the depositor the verified request names.
- The bridge holds 567,038,455 [VOW](https://etherscan.io/token/0x1bbf25e71ec48b84d773809b4ba55b6f4be946fb) at the block, about half the token's 1,142,857,140 supply.

## Reviewer notes

### Mechanism

deposit (DBridge.sol 236-294) takes the depositor's tokens in by transferFrom (270) or burns them (268). bridge (298-352) requires the caller to hold RELAYER_ROLE (299) and at least three signatures (315); _verifyWithdraw (478-512) recovers each with ECDSA.recover (509) and bridge requires every recovered signer to hold RELAYER_ROLE (322-325). It marks the transaction verified (342). withdraw (440-470) then pays txn.sender by transfer (459) or mint (457). At block 26,600,000 the bridge is live (paused false) and holds 567,038,455 VOW, about half the token's 1,142,857,140 supply, pulled in by deposits (the value tool prices no VOW, so value.usd stays 0). The code is immutable: no proxy, no upgrade selector, and it has no owner or admin getter. The held funds have a way out to a new deployment: three relayer signatures verify a withdrawal for any depositor address (331), and withdraw pays it by safeTransfer (459). Rated CRITICAL (exposure rubric, step 3, under R1, the owner, 2026-12-25): the admin and governor change roles and token settings, not the pool; three relayers signing the held funds out is an ordinary payout, not a fix.

### Checks

- eth_getCode at block 26,600,000: 11,256 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xa7c14010afa616fa23a2bb0a94d76dd57dde644d: verified, name DBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- paused() false and value $0 (the tool prices no VOW) at block 26,600,000; the bridge holds 567,038,455 VOW.
- grantRole installs other ECDSA keys; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: #5330: MEDIUM to CRITICAL at step 3 under R1 (the owner, 2026-12-25): the forgeable signers paying the pool out to a new bridge no longer counts as the fix, and nothing else changes the check or moves the pool.
