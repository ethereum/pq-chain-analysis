---
id: buddyrewardvault-e64db64f-rotate-signer-before-migrating
format: 2
title: Reward vault's voucher signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the voucher signer moves to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64db64f251ed6d9c035fa9cad910247c4762c6b'
  name: BuddyRewardVault
  code: verified
  code_url: https://etherscan.io/address/0xdbb9711eef41f47d247b273d18961eaa8cd7919d#code
  proxy_of: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b34f71df57b4603ec7b659da8484744977a7913'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Add a new voucher signer with addAdmin and remove the old one before the signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  line: 202
  has: require(admins[keccak256(encodedData).toEthSignedMessageHash().recover(sig)], 'E1');
  says: the voucher signer is recovered with ECDSA and must be in the admin list
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-sig
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  line: 259
  has: _requireValidSignature(abi.encode(p), sig);
  says: withdraw checks the voucher signature
  for:
  - what
- id: deposit-sig
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  line: 229
  has: _requireValidSignature(abi.encode(p), sig);
  says: deposit checks the voucher signature
  for:
  - what
- id: deposit-from
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  line: 241
  has: IUnstandardizedERC20(asset).transferFrom(p.destination, address(this), amount);
  says: a deposit pulls tokens from the depositing user, who must be the caller
  for:
  - what
  - whose
- id: withdraw-to
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  line: 278
  has: IUnstandardizedERC20(asset).transfer(p.destination, amount);
  says: a withdrawal pays the voucher's destination, the caller
  for:
  - what
  - whose
- id: add
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  lines:
  - 134
  - 138
  has: function addAdmin(address a) public onlyOwner {
  says: the owner can add a voucher signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xdbb9711eef41f47d247b273d18961eaa8cd7919d'
  file: contracts/BuddyRewardVault.sol
  lines:
  - 140
  - 143
  has: function removeAdmin(address a) public onlyOwner {
  says: the owner can remove a voucher signer
  for:
  - action
  - evidence-2
- id: owner
  call: '0xe64db64f251ed6d9c035fa9cad910247c4762c6b'
  fn: owner()(address)
  is: '0x6426d044d50b124af4957dacf07bd48bfa986c26'
  says: the vault's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x6426d044d50b124af4957dacf07bd48bfa986c26'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner is a Safe that one of its owners can act for
  for:
  - evidence-2
- id: signer
  call: '0xe64db64f251ed6d9c035fa9cad910247c4762c6b'
  fn: isAdmin(address)(bool)
  args:
  - '0x2cfcca5e23da1a15774270c8296331e18c86b230'
  is: true
  says: the key the deployment's initialize call named is a voucher signer at the block
  for:
  - what
- id: signer-code
  code: '0x2cfcca5e23da1a15774270c8296331e18c86b230'
  is: empty
  says: the voucher signer's account has no code at the block
  for:
  - notes
- id: not-paused
  call: '0xe64db64f251ed6d9c035fa9cad910247c4762c6b'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe64db64f251ed6d9c035fa9cad910247c4762c6b'
  is: 0
  says: the vault holds no USDT at the block
  for:
  - notes
- id: withdraw-tx
  tx: '0x2852ecda60f03281a6d35a71ad41125c81915408a639df9c7d23107463f31d51'
  to: '0xe64db64f251ed6d9c035fa9cad910247c4762c6b'
  ok: true
  says: a withdrawal on a signed voucher succeeded at this vault
  for:
  - evidence-3
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e64db64f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BuddyRewardVault proxy: deposit and withdrawal vouchers checked only by ECDSA against the admin
    list, no ERC-1271 path; the owner Safe can replace the signer with addAdmin/removeAdmin, and vouchers expire
    within minutes. A key-rotation notice: INFORMATIONAL (PQ-17). Refuter agreed, whose backed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a4fb40ecef92e5e378df60104dfd57da358ef4234bf8fe0728192e4e493d7bf6"
related: []
---

## What happens

This vault takes users' deposits and pays out rewards against vouchers that a key in its admin list signs with ECDSA. If that key's account moves to real code, its vouchers stop counting; an EIP-7702 delegation keeps working. The owner can add another signer.

## Evidence

- [_requireValidSignature](https://etherscan.io/address/0xdbb9711eef41f47d247b273d18961eaa8cd7919d#code) recovers the voucher signer with ECDSA and requires it to be in the admin list.
- [addAdmin and removeAdmin](https://etherscan.io/address/0xdbb9711eef41f47d247b273d18961eaa8cd7919d#code) let the owner, a Safe multisig, replace the signer.
- [A withdrawal](https://etherscan.io/tx/0x2852ecda60f03281a6d35a71ad41125c81915408a639df9c7d23107463f31d51) paid a user out on a signed voucher.

## Reviewer notes

### Mechanism

deposit (lines 226-252) and withdraw (lines 256-284) both call _requireValidSignature (line 202), which hashes abi.encode(payload) as an EIP-191 message, recovers the signer with OpenZeppelin ECDSA.recover and requires admins[signer]. There is no ERC-1271 path. The first admin, set by initialize in the deployment, is 0x2cfcca5e23da1a15774270c8296331e18c86b230, an account with no code that is still an admin at the block. Under EIP-8151 a recovery for that key returns nothing once its account holds real code, so recover reverts and every deposit and withdrawal voucher it signs fails. The owner, the Safe 0x6426d044d50b124af4957dacf07bd48bfa986c26 (version 1.5.0, threshold 1 of 2 owners), can add a signer with addAdmin (lines 134-138) and remove one with removeAdmin (lines 140-143). The same Safe owns the proxy admin 0x5b34f71df57b4603ec7b659da8484744977a7913. The vault is not paused at the block and its USDT balance is zero; withdrawals spend a per-asset limit (USDT capacity 5,000 USDT, 4,996 available).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _requireValidSignature (line 202) uses ECDSA.recover only, and the OpenZeppelin ECDSA library in the source has no isValidSignature call.
- Ruled out: a rated reading (signature rechecked later): an earner holds an unspent withdrawal voucher, but the operator can already void every outstanding voucher without migrating by removeAdmin (lines 140-143), and vouchers expire (line 214), so migrating adds nothing the operator cannot already do.
- Ruled out: unused implementation: this address is the proxy in use (initialized, owner set, four deposit and withdrawal ledger entries); the implementation 0xdbb9711eef41f47d247b273d18961eaa8cd7919d disables its initializers and is not used alone.
- Ruled out: a gas fault: the recovery is Solidity's ecrecover through OpenZeppelin, which forwards all remaining gas; the separate sender-gas-limits row for this address is not folded in here.
- Ruled out: a claim that the vault holds nothing: only USDT and ETH balances were read (both zero); other tokens were not listed, so the card does not say it holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
