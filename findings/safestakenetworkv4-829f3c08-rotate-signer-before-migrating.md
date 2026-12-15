---
id: safestakenetworkv4-829f3c08-rotate-signer-before-migrating
format: 2
title: SafeStake fee claims stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer account moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  name: SafeStakeNetworkV4
  project: safestake
  code: verified
  code_url: https://etherscan.io/address/0x786520eb30684ea554b148cd3a62ece6db90c8ed#code
  proxy_of: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2d0f89acf5405352254610eab06c860ae534cddc'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: contract-name
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeNetworkV4.sol
  line: 11
  has: contract SafeStakeNetworkV4 is ISafeStakeNetworkV4, SafeStakeAccessControl {
  says: the verified code is SafeStake's network contract
  for:
  - project
- id: claim-fn
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeNetworkV4.sol
  lines:
  - 239
  - 261
  has: function accountClaimFee(
  says: accountClaimFee checks a signature over the caller's claim before paying
  for:
  - evidence-1
  - what
- id: check-role
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeNetworkV4.sol
  lines:
  - 235
  - 236
  has: require(hasRole(SIGNER_ROLE, signer) && signer != address(0), "G1");
  says: the recovered address must hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeNetworkV4.sol
  line: 608
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: claim-transfer
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeNetworkV4.sol
  line: 272
  has: require(_token.transfer(msg.sender, claimed), "G3");
  says: a valid claim transfers the claimed tokens to the caller
  for:
  - evidence-1
  - what
  - whose
- id: grant
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeAccessControl.sol
  lines:
  - 53
  - 56
  has: require(hasRole(ADMIN_ROLE, _msgSender()),"X1");
  says: an admin-role holder can grant any role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeAccessControl.sol
  lines:
  - 58
  - 61
  has: _roles[role].members[account] = false;
  says: an admin-role holder can revoke any role
  for:
  - action
  - evidence-2
- id: withdraw-network
  source: '0x786520eb30684ea554b148cd3a62ece6db90c8ed'
  file: contracts/SafeStakeNetworkV4.sol
  lines:
  - 217
  - 229
  has: function withdrawNetworkEarnings(
  says: the admin withdraws the network's earnings and penalties
  for:
  - whose
- id: admin-role
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x03783fac2efed8fbc9ad443e592ee30e61d65f471140c10ca155e937b435b760'
  - '0xa2ec2673238f9dfe82752c2ba54f2dc2861dd13b'
  is: true
  says: 0xa2ec... holds the admin role
  for:
  - action
  - evidence-2
  - justification
- id: signer-role
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x017e667f4b8c174291d1543c466717566e206df1bfd6f30271055ddafdb18f72'
  - '0xa2ec2673238f9dfe82752c2ba54f2dc2861dd13b'
  is: true
  says: 0xa2ec... holds the signer role
  for:
  - what
- id: admin-eoa
  code: '0xa2ec2673238f9dfe82752c2ba54f2dc2861dd13b'
  is: empty
  says: the admin and signer account has no code
  for:
  - action
  - justification
  - what
- id: admin-live
  nonce: '0xa2ec2673238f9dfe82752c2ba54f2dc2861dd13b'
  is: 52
  says: the admin and signer account has sent 52 transactions
  for:
  - notes
- id: rotate-grant
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  data: '0x2f2ff15d017e667f4b8c174291d1543c466717566e206df1bfd6f30271055ddafdb18f72000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa2ec2673238f9dfe82752c2ba54f2dc2861dd13b'
  is: 0x
  says: grantRole(SIGNER_ROLE, 0x…dead) from the admin succeeds
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  data: '0x2f2ff15d017e667f4b8c174291d1543c466717566e206df1bfd6f30271055ddafdb18f72000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000025831000000000000000000000000000000000000000000000000000000000000'
  says: grantRole from another address reverts with X1
  for:
  - notes
- id: token
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: _token()(address)
  is: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  says: claims are paid in this token
  for:
  - what
- id: token-name
  call: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  fn: name()(string)
  is: SafeStake Network Token
  says: the token is the SafeStake Network Token
  for:
  - project
- id: token-symbol
  call: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  fn: symbol()(string)
  is: DVT
  says: its symbol is DVT
  for:
  - what
- id: dvt-held
  call: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  fn: balanceOf(address)(uint256)
  args:
  - '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  is: '13144751232657902982132'
  says: the contract holds about 13,144.75 DVT
  for:
  - what
  - whose
- id: dvt-held-24m
  call: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  fn: balanceOf(address)(uint256)
  args:
  - '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  at: 24000000
  is: '13144751232657902982132'
  says: the DVT balance was the same at block 24,000,000
  for:
  - notes
- id: network-earnings
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: self()(uint256,uint256,uint256,uint256)
  is:
  - '14000000000000'
  - '2374807624000000000000'
  - '0'
  - '46170613116000000000'
  says: about 2,374.81 DVT of earnings and 46.17 DVT of penalties belong to the network; the rest backs validators
    and operators
  for:
  - whose
- id: signer-role-live
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x017e667f4b8c174291d1543c466717566e206df1bfd6f30271055ddafdb18f72'
  - '0x698155857227c9d5d69651f7a2631ad4c0d1f506'
  is: true
  says: the key that signed the last claim holds the signer role
  for:
  - what
- id: signer-code
  code: '0x698155857227c9d5d69651f7a2631ad4c0d1f506'
  is: empty
  says: the signing key's account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x698155857227c9d5d69651f7a2631ad4c0d1f506'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - what
- id: last-claim-tx
  tx: '0xdaee908746f03cae62ec359ea37adb0ace3c926e8b5ae40f676a3121197f4c67'
  to: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  ok: true
  says: the last accountClaimFee that moved DVT, at block 23,900,213
  for:
  - what
- id: last-claim-log
  logs: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  topic: '0x429f505986e034ed03c8f7d87b19ef7cf4cb5243f8aaf1256f468c1dca38da45'
  from: 23900213
  to: 23900213
  count: 1
  says: an AccountClaim at block 23,900,213
  for:
  - what
- id: dvt-at-last
  call: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  fn: balanceOf(address)(uint256)
  args:
  - '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  at: 23900213
  is: '13144751232657902982132'
  says: the balance after the last claim, the same as at the pinned block
  for:
  - what
- id: dvt-mid
  call: '0x29fa1fee0f4f0ab0e36ef7ab8d7a35439ec6be75'
  fn: balanceOf(address)(uint256)
  args:
  - '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  at: 25200000
  is: '13144751232657902982132'
  says: unchanged in between
  for:
  - what
- id: nonce12
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: _claimNonce(uint256)(bool)
  args:
  - '12'
  is: true
  says: claim nonce 12 (the last claim) is used
  for:
  - what
- id: nonce13
  call: '0x829f3c089fe315fcb2bc9506b237bb56b7c3335b'
  fn: _claimNonce(uint256)(bool)
  args:
  - '13'
  is: false
  says: claim nonce 13 has not been used
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-829f3c08, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: activity/what-1: the card presents claims as ongoing and leaves activity empty, but no DVT has
    moved since the last claim at block 23,900,213 (2025-11-28; nonce 13 unused). It should say the contract is
    dormant and that a live signer and admin could restart it; key: the checks back the signer with the admin 0xa2ec…,
    but the last claim was signed by 0x6981…f506 (SIGNER_ROLE, no code, never sent a tx). The notes should name
    that key as the one to rotate (the card was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running 0x786520eb). PQ-17 INFORMATIONAL: SafeStakeNetworkV4 fee claims need a voucher
    that ECDSA recovers to a SIGNER_ROLE holder; the admin 0xa2ec (keyless, 52 txs, holds admin and signer roles,
    owns the ProxyAdmin) can grant the role to a new key. whose mixed (network earnings and penalties beside operator
    and validator funds). Corrections from the refuter: the last claim (block 23,900,213) was signed by a second
    role holder 0x6981...f506 (keyless, nonce 0), now named in the notes as the key to rotate; and the card now
    states claims are idle since that block (nonce 13 unused, DVT unchanged) though not closed. Nine of the refuter''s
    checks added.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "572204d93a7c066cdbe3b66307a4de930302a150172ee561477c4ce3ad3514f7"
related: []
---

## What happens

SafeStake operators claim DVT fees with a voucher that ECDSA must recover to a signer-role key. If that key's account takes real code, claims stop until the role moves; an EIP-7702 delegation still works. Claims are idle since block 23,900,213, but can restart.

## Evidence

- [accountClaimFee](https://etherscan.io/address/0x786520eb30684ea554b148cd3a62ece6db90c8ed#code) pays a claim only when the recovered signer holds the signer role.
- [grantRole and revokeRole](https://etherscan.io/address/0x786520eb30684ea554b148cd3a62ece6db90c8ed#code) let an admin-role holder move the signer role to a new key.

## Reviewer notes

### Mechanism

The proxy runs SafeStakeNetworkV4. accountClaimFee (lines 239-274) hashes the caller, operator ids, amounts, penalties, claim block and nonce, adds the eth_sign prefix and calls _checkSignerRole (lines 231-237), which recovers the signer with the raw ecrecover precompile (recoverSigner, lines 602-609, all gas forwarded) and requires hasRole(SIGNER_ROLE, signer) and a non-zero signer. It then debits each operator's balance and transfers the claimed DVT to the caller (line 272). Under EIP-8151 a signer with real code recovers nothing and the check fails. Roles live in SafeStakeAccessControl: grantRole and revokeRole (lines 53-61) need ADMIN_ROLE. At the block 0xa2ec2673238f9dfe82752c2ba54f2dc2861dd13b, an account with no code and nonce 52, holds ADMIN_ROLE and SIGNER_ROLE and owns the ProxyAdmin; a simulated grantRole(SIGNER_ROLE, new key) from it succeeds. The contract holds 13,144.75 DVT; 2,374.81 DVT are network earnings and penalties the admin withdraws; the rest backs deposits and operator balances. The DVT balance and the network ledger are the same at block 24,000,000 as at the block, so the claim path is idle since the last claim (block 23,900,213, nonce 12; nonce 13 unused); it is not closed. That claim's signature recovers to 0x698155857227c9d5d69651f7a2631ad4c0d1f506, which holds SIGNER_ROLE, has no code and has never sent a transaction: the key to rotate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _checkSignerRole has none (lines 231-237).
- Ruled out: a fixed gas amount: the plain ecrecover builtin forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a rated signature-rechecked issue: the voucher is signed for the claimer and checked in the same call that pays; a rotated signer can sign a new voucher.
- Ruled out: a closed path: the admin and signer key is an account with no code at the block, and no pause exists in the code.
- Ruled out: validator owners' exits: removeValidator (lines 153-162) refunds by direct call without a signature, so they do not rely on the signer.
- Ruled out: other signer-role holders: roles emit no events; besides the admin 0xa2ec..., the key that signed the last claim (0x6981...f506) holds the role, read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
