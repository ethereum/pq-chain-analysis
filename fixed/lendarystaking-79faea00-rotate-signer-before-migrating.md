---
id: lendarystaking-79faea00-rotate-signer-before-migrating
format: 2
title: Staking's KYC-gated stakes stop if its KYC signer takes code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the KYC signer's account takes real code, and the owner re-keys the signer without a migration.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x79faea00d68104799254e1de19bdb3e660086275"
  name: "LendaryStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x79faea00d68104799254e1de19bdb3e660086275#code
  proxy_of: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x220c18452516a423f15da9c41a66429b4cbb366c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new kycSigner with setKycSigner before the signer's account moves to code.
evidence_level: source
checks:
- id: name
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: Staking.sol
  line: 37
  has: contract LendaryStaking is
  says: the implementation's verified source names the contract LendaryStaking
  for: [name]
- id: recover
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: KycSignatureGate.sol
  lines: [108, 109]
  has: if (recovered != signer) revert InvalidSignature();
  says: the KYC signature must recover with ECDSA to the stored kycSigner
  for: [what, evidence-1]
- id: stake
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: Staking.sol
  lines: [459, 471]
  has: _verifyAndConsumeKycSignature(_msgSender(), userId, kycDeadline, kycSig);
  says: every stake verifies and consumes a KYC signature for the caller before anything else
  for: [what, notes]
- id: rekey
  source: "0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a"
  file: Staking.sol
  line: 336
  has: function setKycSigner(address newSigner) external onlyOwner
  says: only the owner replaces the KYC signer
  for: [action, justification, evidence-1]
- id: signer
  call: "0x79faea00d68104799254e1de19bdb3e660086275"
  fn: kycSigner()(address)
  is: "0x0797d0f3b910dad7e8e05d6f026f667c97a823c1"
  says: the proxy's stored KYC signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x0797d0f3b910dad7e8e05d6f026f667c97a823c1"
  is: empty
  says: the KYC signer is a plain key today, so it still signs
  for: [what, evidence-2, justification]
- id: owner-code
  code: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  is: empty
  says: the owner is a plain key that calls setKycSigner directly
  for: [justification, notes]
- id: live
  call: "0x79faea00d68104799254e1de19bdb3e660086275"
  fn: paused()(bool)
  is: false
  says: staking is not paused at the block
  for: [what, notes]
- id: owner
  call: "0x79faea00d68104799254e1de19bdb3e660086275"
  fn: owner()(address)
  is: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  says: the proxy's owner, who alone can call setKycSigner, is 0x01b5b6a0
  for: [action, justification, notes]
- id: pending-owner
  call: "0x79faea00d68104799254e1de19bdb3e660086275"
  fn: pendingOwner()(address)
  is: "0xbf2b621ed54507eb0e9d22308473acd677c8aba8"
  says: a two-step ownership transfer to 0xbf2b621e is pending at the block
  for: [notes]
- id: pending-owner-code
  code: "0xbf2b621ed54507eb0e9d22308473acd677c8aba8"
  is: empty
  says: the pending owner is a plain key
  for: [notes]
- id: admin-owner
  call: "0x220c18452516a423f15da9c41a66429b4cbb366c"
  fn: owner()(address)
  is: "0x01b5b6a0f02aabf2d5343037f036b13c4986b9f8"
  says: the proxy admin contract is owned by the same key as the proxy
  for: [admin, notes]
- id: no-stakes
  call: "0xf3af094de50f1b94e3dca5ec0b91a1420c36fb2a"
  fn: totalSupply()(uint256)
  is: "0"
  says: the stLRY receipt token the proxy mints for stakes has no supply, so no stake is open at the block
  for: [notes]
- id: token-supply
  call: "0xf9aae77cbb0249b2bf67fac9fa43c07cef9aa332"
  fn: totalSupply()(uint256)
  is: "1000000000000000000000000000"
  says: the staked token has 1e9 tokens (18 decimals), so the 2% position cap and 0.5% velocity cap leave room above the 1-token minimum stake
  for: [what, notes]
- id: receipt-link
  call: "0xf3af094de50f1b94e3dca5ec0b91a1420c36fb2a"
  fn: stakingContract()(address)
  is: "0x79faea00d68104799254e1de19bdb3e660086275"
  says: the stLRY receipt token names this proxy as its staking contract, so a stake can mint
  for: [what, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L431
  says: the post-snapshot bytecode sweep flagged this code comparing an ecrecover result with a stored address
  for: [notes]
sources:
- who: "casparschwa"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a26427-9dcb-7012-ac79-fb92bda75eff, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stake (Staking.sol:471) needs ECDSA.recover==kycSigner (KycSignatureGate.sol:108-109); setKycSigner owner-only (336); signer and owner plain keys; path live (unpaused, caps open)"
  claims: "ed04abf1d1ec1aed431543ff0d5f854f03e52021dc3fc8217315a593134ca81e"
related: []
---

## What happens

This tiered staking proxy accepts a stake only with a backend KYC signature that must recover to the stored kycSigner, a plain key; staking is open at the block. If that key's account takes real code, new stakes stop until the owner sets another signer. Existing stakes are untouched.

## Evidence

- The [verified implementation](https://etherscan.io/address/0x1a0721c6c24dee390b2bf76d2529cdc079fd9e7a#code) reverts InvalidSignature unless `ECDSA.recover` equals the stored signer; only the owner's setKycSigner re-keys it.
- `kycSigner()` reads 0x0797d0f3…23c1, a plain key, at block 26,590,000 ([the proxy](https://etherscan.io/address/0x79faea00d68104799254e1de19bdb3e660086275)).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of LendaryStaking 0x1a0721c6, whose own entry was moved here: the implementation itself is uninitialized with its initializers disabled. stake (Staking.sol lines 459-471) needs not paused, then _verifyAndConsumeKycSignature (KycSignatureGate.sol, recover at lines 108-109): deadline, a set signer, a digest over user id, wallet, nonce and deadline, OZ ECDSA recover against `kycSigner`, single-use signature and nonce. setKycSigner (line 336) is owner-only, and ownership cannot be renounced. No owner function stakes for a user, so there is no direct twin. Unstake, withdraw and claim paths check no KYC signature.

### Checks

- Header facts at block 26,590,000 (proxy of 0x1a0721c6, admin 0x220c1845, a contract).
- kycSigner and the owner 0x01b5b6a0 have no code; paused() is false; minStake() is 1e18.
- value at block 26,590,000: $0. The staked token (slot 0, symbol MAG, 18 decimals) reads balanceOf 0 for the proxy, _totalObligated (slot 17) is 0, and the stLRY receipt token (slot 1) has total supply 0: no stake is open.
- The stake path is live: not paused, a signer set, the staked token's supply of 1e9 tokens leaves the 2% position and 0.5% 30-day velocity caps far above minStake, and stLRY's stakingContract() is this proxy.
- The admin 0x220c1845 is an OpenZeppelin 5 ProxyAdmin (UPGRADE_INTERFACE_VERSION 5.0.0) owned by the same key 0x01b5b6a0, so one key both upgrades and re-keys.
- Ownership is two-step: pendingOwner() is 0xbf2b621e, a plain key, which would take over setKycSigner once it accepts.
- Ruled out for this card: the meta-transaction path (executeMetaTransaction) recovers the user's own signature; a direct call does the same act, so that is another issue, not this one.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000, moved from the implementation entry lendarystaking-1a0721c6 (#1554, #1635; the address in use found by the #1565 search).
- 2026-12-11: confirmed by a second reader; added the owner, pending owner, proxy admin owner and open-stake checks.
