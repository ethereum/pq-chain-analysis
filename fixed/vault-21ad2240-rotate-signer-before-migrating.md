---
id: vault-21ad2240-rotate-signer-before-migrating
format: 2
title: Onrail vault priority signer's approvals fail if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the priority signer moves to real code; the manager or admin can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  name: Vault
  project: onrail
  code: verified
  code_url: https://etherscan.io/address/0xc4a386a0fc1910d60a5283001b6c94efc20e229c#code
  proxy_of: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the priority signer with the SET_PRIORITY_SIGNER command before moving its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/PoolUserOps.sol
  lines:
  - 165
  - 168
  has: _checkPrioritySignerAddress(signer);
  says: priority redemption recovers the approval's signer and checks it against the priority signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/utils/Signature.sol
  line: 63
  has: signer = ecrecover(msgHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/Management.sol
  line: 71
  has: require(addr == managementState().prioritySigner || _isManagerOrAdmin(addr));
  says: the recovered address must be the stored priority signer, the manager or the admin
  for:
  - evidence-1
  - justification
  - what
- id: mgr-or-admin
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/common/StandardRoles.sol
  line: 80
  has: return _isManager(addr) || addr == _admin();
  says: the manager or the admin also counts
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/Management.sol
  lines:
  - 83
  - 86
  has: _checkAtLeastManager();
  says: _setPrioritySigner replaces the priority signer and needs the manager or the admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-cmd
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/Dispatcher.sol
  lines:
  - 244
  - 245
  has: _setPrioritySigner(addr);
  says: the SET_PRIORITY_SIGNER command calls the setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  slot: '0x65'
  is: '0x0000000000000000000000001d37e8e66d5baebdd022f54774dce6d6987a3e39'
  says: the stored priority signer is 0x1d37e8e66d5baebdd022f54774dce6d6987a3e39
  for:
  - action
  - what
- id: signer-code
  code: '0x1d37e8e66d5baebdd022f54774dce6d6987a3e39'
  is: empty
  says: the priority signer has no code
  for:
  - notes
- id: manager
  storage: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  slot: '0xfa'
  is: '0x00000000000000000000000026f9d43abccd0da7b57ce231d7c29f4586019c8c'
  says: the manager is set, so a live role can replace the signer
  for:
  - justification
  - what
- id: admin
  storage: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000002318607c05c87ad7aa14dca14a819af7de88c911'
  says: the admin is set in the EIP-1967 admin slot
  for:
  - justification
  - what
- id: admin-code
  code: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
  is: contract
  says: the admin is a contract that can call the setter
  for:
  - notes
- id: plain
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/Vault.sol
  lines:
  - 225
  - 228
  has: _requestRedemption(shares, msg.sender);
  says: a holder can request a redemption without any approval
  for:
  - evidence-2
- id: plain-body
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/PoolUserOps.sol
  line: 139
  has: _processRequestRedemption(shares, 0, owner, poolState().redemptions.slowBucket());
  says: the plain request goes to the slow bucket
  for:
  - evidence-2
- id: name
  call: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  fn: name()(string)
  is: TEST LP
  says: the vault's share token is named TEST LP
  for:
  - what
- id: supply
  call: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  is: 0
  says: the vault holds no USDC
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  is: 0
  says: the vault holds no ETH
  for:
  - what
- id: deposit
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/PoolUserOps.sol
  line: 74
  has: _acquireUsdc(owner, assets);
  says: deposits take USDC from the depositing users
  for:
  - whose
- id: team
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/Management.sol
  line: 17
  has: 'Licensor:       Onrail Inc.'
  says: the verified source names Onrail Inc. as its licensor
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-21ad2240-r, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: priority redemptions do not stop when the priority signer migrates, since the manager''s
    codeless key can still sign approvals; the title should say the priority signer''s approvals fail, e.g. ''Onrail
    vault priority signer''s approvals fail if it moves to real code'' (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The Onrail Vault proxy (''TEST LP'', no shares,
    no funds) accepts a priority redemption only with an ECDSA approval from the stored priority signer 0x1d37...3e39,
    the manager or the admin, and the manager or admin can replace the signer; a plain redemption needs no approval.
    Correction by the reader, on the refuter''s objection: the title said priority redemptions stop, but the manager
    (no code) can still approve them, so it now says only the priority signer''s approvals fail. Project onrail
    rests on ''Licensor: Onrail Inc.''.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: priority redemption requires ecrecover signer to be priority signer, manager or admin (Management.sol:71); manager-gated SET_PRIORITY_SIGNER replaces it (lines 83-86)"
  claims: "656ebc4ad5edc977ab0c41c796a3b68b05090aaa22ad945b0a9f7c1b5d0e662f"
related: []
---

## What happens

Priority redemptions here need an ECDSA approval from the priority signer, the manager or the admin. If the priority signer's account takes real code, its approvals fail until the manager or admin sets a new one. At the block the vault, named TEST LP, has no shares and holds no USDC or ETH.

## Evidence

- [Priority redemption](https://etherscan.io/address/0xc4a386a0fc1910d60a5283001b6c94efc20e229c#code) recovers the approval with ecrecover and accepts only the stored priority signer, the manager or the admin.
- The [manager or admin](https://etherscan.io/address/0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd#code) can set a new priority signer; a plain redemption request needs no approval.

## Reviewer notes

### Mechanism

requestRedemption with a fee, bucket and signature (Vault.sol 231-249, or command REQUEST_REDEMPTION_BUCKET in Dispatcher.sol) reaches PoolUserOps._requestRedemption (lines 142-172): it hashes the order, recovers the signer with ecrecover (Signature.sol line 63, a plain Solidity call that forwards all gas) and requires it to be the stored priority signer (slot 101) or the manager (slot 250) or the admin (EIP-1967 admin slot) (Management.sol line 71, StandardRoles.sol line 80). Command SET_PRIORITY_SIGNER (Dispatcher.sol line 245) calls _setPrioritySigner (Management.sol 83-86), gated by _checkAtLeastManager: the manager or the admin. At the block the priority signer 0x1d37...3e39 and the manager 0x26f9...9c8c are accounts without code; the admin 0x2318...c911 is a contract. The pool is not paused (get1959 IS_PAUSED returns false). The plain requestRedemption(uint256) (Vault.sol 225-228) puts shares in the slow bucket without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _checkPrioritySignerAddress compares the recovered address only (Management.sol line 71).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas (Signature.sol line 63).
- Ruled out: the implementation 0xc4a386a0 itself: removed earlier as never initialized; this proxy holds its own admin, manager and priority signer in storage.
- Ruled out: other signed paths on this code are separate issues, not folded here: LP permit and gasless commands signed by users (a signed shortcut with a direct call beside it), and RTL purchase approvals through onERC721Received that must recover the manager or the admin (PoolMgmtOps.sol line 353-355); the manager can be replaced by the manager or the admin (StandardRoles.sol 113-116).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
