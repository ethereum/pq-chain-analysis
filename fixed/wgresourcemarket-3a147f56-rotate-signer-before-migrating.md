---
id: wgresourcemarket-3a147f56-rotate-signer-before-migrating
format: 2
title: Withdrawal requests stop if the market's admin key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the admin moves its account to real code, and it can add a new admin key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  name: WGResourceMarket
  code: verified
  code_url: https://etherscan.io/address/0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addAdmin before moving the admin account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  file: WGResourceMarket.sol
  line: 2311
  has: return ecrecover(_message, v, r, s);
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  file: WGResourceMarket.sol
  line: 2278
  has: hasRole(ADMIN_ROLE, actualSigner),
  says: requestWithdrawal requires the recovered signer to hold the admin role
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  file: WGResourceMarket.sol
  lines:
  - 2202
  - 2203
  has: grantRole(ADMIN_ROLE, _newAdmin);
  says: an admin can grant the admin role to a new key with addAdmin
  for:
  - action
  - evidence-2
  - justification
- id: count
  call: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: 1
  says: one account holds the admin role
  for:
  - evidence-2
  - what
- id: member0
  call: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - 0
  is: '0x884011338D46E5216f30Ef88ADbd41c511E46F14'
  says: the admin that signs withdrawal requests
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x884011338d46e5216f30ef88adbd41c511e46f14'
  is: empty
  says: the admin is an account with no code, so its signatures still count
  for:
  - action
- id: wool
  call: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  fn: token()(address)
  is: '0x8355DBE8B0e275ABAd27eB843F3eaF3FC855e525'
  says: the market's token is WOOL
  for:
  - what
- id: woolbal
  call: '0x8355dbe8b0e275abad27eb843f3eaf3fc855e525'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  is: 0
  says: the market holds no WOOL
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  is: 0
  says: the market holds no ETH
  for:
  - what
- id: complete
  call: '0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979'
  data: '0xe03ff7cb'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Only admins can call this function.
  says: completeWithdrawal reverts for a caller without the admin role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3a147f56, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WGResourceMarket: a WOOL withdrawal request opens only when it is signed with ECDSA by an ADMIN_ROLE
    holder, with no ERC-1271 path. The one admin, a live account without code that also holds DEFAULT_ADMIN_ROLE,
    can add another with addAdmin. A migration notice: LOW re-rated INFORMATIONAL, impact liveness. It holds 0 WOOL
    and 0 ETH. The refuter agreed, with no objections (a wording note: addAdmin needs DEFAULT_ADMIN_ROLE, which
    the admin holds).'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Source lines 2278 and 2311 confirm the ecrecover plus hasRole(ADMIN_ROLE) gate. The sole admin also holds DEFAULT_ADMIN_ROLE (node read), so addAdmin can rotate. No other function records a request, no duplicate card."
  claims: "e33f78da765e88a5909d9b15758f425824d24eeeafb5df2b268c90b426930551"
related: []
---

## What happens

This market opens a WOOL withdrawal request only with a message signed by a key holding its admin role. If that admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. One admin holds the role, and the market holds no WOOL or ETH.

## Evidence

- [requestWithdrawal](https://etherscan.io/address/0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979#code) recovers the signer with ecrecover and requires it to hold the admin role.
- [addAdmin](https://etherscan.io/address/0x3a147f5667db4dba82bcea11a8a8c5c0fc4c4979#code) lets an admin grant the role to a new key; one account holds it.

## Reviewer notes

### Mechanism

requestWithdrawal (lines 2257-2289) hashes (msg.sender, amount, nonce) with the eth_sign prefix, recovers the signer with ecrecover (recoverSigner, line 2311) and requires hasRole(ADMIN_ROLE, signer) (line 2278); it then records a withdrawal request. ADMIN_ROLE has one member at the block, 0x884011338d46e5216f30ef88adbd41c511e46f14, an account with no code; it also holds DEFAULT_ADMIN_ROLE, which administers ADMIN_ROLE. addAdmin (lines 2202-2203) grants ADMIN_ROLE to a new key and is gated on the caller's role, not a signature, so the admin can call it from an account with code too. completeWithdrawal calls canWithdraw, which is onlyAdmin, so a non-admin caller reverts; an admin pays a request with adminApproveWithdrawal, which needs a recorded request, and adminWithdraw sends the market's WOOL to the calling admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an admin with code: requestWithdrawal has only ecrecover (line 2311) and hasRole on the recovered address (line 2278).
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and no upgrade selector, so only addAdmin and removeAdmin change who signs.
- Ruled out: funds at stake today: the market holds 0 WOOL and 0 ETH at the block; other tokens were not listed (no log reads), so the card does not say it holds nothing.
- Ruled out: completeWithdrawal by a depositor: it reverts for a non-admin caller because canWithdraw is onlyAdmin; this is a defect of the code today, unrelated to the change, and not a fault through which funds can be taken.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
