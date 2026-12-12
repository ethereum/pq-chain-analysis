---
id: erc20custody-0bad40d9-tss-withdrawer-releases-pool
format: 2
title: Custody releases its token pool on one threshold signing key, unchecked
status: confirmed
severity: MEDIUM
justification: One secp256k1 key withdraws any whitelisted token; a 5-of-7 Safe can re-point it.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  name: "ERC20Custody"
  project: zetachain
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bad40d9e9c369f2223c835e108f43a45fd223b5#code
  proxy_of: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xaeb6ddb7708467814d557e340283248be8e43124"
value:
  usd: 101581
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the admin Safe grant the withdrawer role to a contract that verifies post-quantum signatures, then revoke the key's role.
evidence_level: onchain
checks:
- id: withdraw-role
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 131
  has: onlyRole(WITHDRAWER_ROLE)
  says: withdraw runs only for the withdrawer role
  for:
  - evidence-1
  - justification
  - what
- id: withdraw-transfer
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 136
  has: IERC20(token).safeTransfer(to, amount);
  says: the withdrawer moves any whitelisted token to any address
  for:
  - evidence-1
  - what
- id: withdraw-whitelist
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 134
  has: if (!whitelisted[token]) revert NotWhitelisted();
  says: withdrawals are limited to whitelisted tokens
  for:
  - what
- id: init-grant
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 63
  has: _grantRole(WITHDRAWER_ROLE, tssAddress_);
  says: initialization grants the withdrawer role to the TSS address
  for:
  - what
- id: role-tss
  call: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x10dac8c06a04bec0b551627dad28bc00d6516b0caacd1c7b345fcdb5211334e4", "0x70e967acfcc17c3941e87562161406d41676fd83"]
  is: true
  says: the TSS key holds the withdrawer role
  for:
  - evidence-1
  - what
- id: role-admin
  call: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xaeb6ddb7708467814d557e340283248be8e43124"]
  is: true
  says: 0xaeb6ddb7708467814d557e340283248be8e43124 holds the admin role
  for:
  - admin
- id: update-tss
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 84
  has: function updateTSSAddress(address newTSSAddress) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the admin can re-point the TSS
  for:
  - action
  - evidence-3
- id: authorize-upgrade
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 70
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }
  says: the admin can upgrade the implementation
  for:
  - action
- id: tss-nonce
  nonce: "0x70e967acfcc17c3941e87562161406d41676fd83"
  min: 1
  says: the TSS key has signed on chain
  for:
  - evidence-2
- id: tss-code
  code: "0x70e967acfcc17c3941e87562161406d41676fd83"
  is: empty
  says: the TSS is a plain key, so its authorisation is one secp256k1 signature as the caller, never checked by the contract
  for:
  - justification
  - what
- id: zeta-source
  source: "0x245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  file: contracts/evm/ERC20Custody.sol
  line: 19
  has: "/// @notice Holds the ERC20 tokens deposited on ZetaChain and includes functionality to call a contract."
  says: the verified source names ZetaChain as the chain this custody serves
  for:
  - project
- id: impl-slot
  storage: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000245a2e9a284f9c8c04ecdaf90908b54a05e34232"
  says: the EIP-1967 implementation slot names the address whose source the other checks read
  for:
  - proxy_of
  - upgradeable
  - notes
- id: not-paused
  call: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  fn: paused()(bool)
  is: false
  says: withdrawals are not paused at the block
  for:
  - notes
- id: role-whitelister
  call: "0x0bad40d9e9c369f2223c835e108f43a45fd223b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x8619cecd8b9e095ab43867f5b69d492180450fe862e6b50bfbfb24b75dd84c8a", "0x70e967acfcc17c3941e87562161406d41676fd83"]
  is: true
  says: the TSS key can also whitelist tokens for withdrawal
  for:
  - what
- id: admin-threshold
  call: "0xaeb6ddb7708467814d557e340283248be8e43124"
  fn: getThreshold()(uint256)
  is: 5
  says: the admin is a Safe needing 5 of its signers to act
  for:
  - admin
  - justification
  - action
- id: admin-owners
  call: "0xaeb6ddb7708467814d557e340283248be8e43124"
  fn: getOwners()(address[])
  is: ["0xB51445C70195E539B2638aEd6B13F9073A907635", "0xBBc0A50298B297E21cdDc48202E6F015695E3620", "0x33E7772439d22B18Ccd9794c3BA9c006Ff81e3e4", "0xaD20DDEA192ad375b1E429a06523eef226E1dd65", "0xC1163f1b3751c65F08791476AaE902A428722597", "0x4Eeaf4067aC6478Feb602682837BED0c171F1372", "0x9D715C6786F0f1d1e66C05C318B068e4123bd9c6"]
  says: the admin Safe has 7 owners
  for:
  - admin
  - justification
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw (ERC20Custody.sol:131-136) is onlyRole(WITHDRAWER_ROLE), whenNotPaused; hasRole(TSS EOA, nonce 79221) true, paused() false; no signature check or other exit."
  claims: "563c5574035a3d4c307ca05a6fd07092d7208043167d32167ffa13716e730fa3"
related:
- zetaconnectoreth-000007cf-tss-unlock-pool
---

## What happens

The custody lets one account, the TSS key, withdraw any whitelisted token to any address and whitelist new tokens; the contract checks no signature. A quantum computer that recovers that key from its public transactions drains the pool.

## Evidence

- [withdraw sends a whitelisted token to any address, for the withdrawer role only](https://etherscan.io/address/0x245a2e9a284f9c8c04ecdaf90908b54a05e34232#code), lines 124-136.
- [The TSS key holds the withdrawer role](https://etherscan.io/address/0x0bad40d9e9c369f2223c835e108f43a45fd223b5#readProxyContract) and has sent 79,221 transactions, so its public key is on chain.
- [updateTSSAddress, admin only](https://etherscan.io/address/0x245a2e9a284f9c8c04ecdaf90908b54a05e34232#code), line 84, lets the admin Safe change the key.

## Reviewer notes

### Mechanism

withdraw (lines 124-139) needs WITHDRAWER_ROLE (131), not paused (132) and a whitelisted token (134), then safeTransfer to any address (136): no signature is verified, the TSS key acts as msg.sender. The TSS is a plain EOA (tss-code, empty code) with nonce 79,221 (tss-nonce), so its public key is exposed. Initialization also grants it PAUSER and WHITELISTER (role-whitelister); updateTSSAddress (84-96) moves WITHDRAWER and WHITELISTER to a new address, admin only. The admin role is held by a Safe needing 5 of 7 signers (role-admin, admin-threshold). The contract is a UUPS proxy behind 0x245a2e9a…4232 (impl-slot); _authorizeUpgrade (70) is admin-only too.

### Checks

- Live: not-paused is false at the block; the TSS also holds PAUSER (role-whitelister covers WHITELISTER; PAUSER was read by the scaffold as true), so pausing gives no protection a key holder cannot lift itself.
- Rating, quantum-exposure rubric: (1) impact — forging the key drains every whitelisted token; (2) who can fix — the 5-of-7 admin Safe can re-point WITHDRAWER_ROLE or upgrade the implementation; (3) the fix needs a post-quantum verifier contract and a Safe vote, not one operator's setting: MEDIUM.
- Holdings ($101,581) are the scaffold's balance read, not restated by a check here.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
- 2026-12-12: #2063: re-read at the block; fixed a malformed DEFAULT_ADMIN_ROLE hash in role-admin's args, added impl-slot, not-paused, role-whitelister and admin-threshold checks, replaced the external zeta-addresses ref with a source check (verified source names ZetaChain), confirmed the admin is a 5-of-7 Safe (kept MEDIUM), fixed Evidence links.
- 2026-12-12: #2063: second reader confirmed after an independent reviewer pass.
- 2026-12-12: #2063: reviewer rejected unproven; dropped the unbacked "no PQ verifier exists yet" clause from justification, added admin-owners (getOwners, 7 addresses) backing "5-of-7", named evidence-3 in update-tss's `for` (build.py flagged it unsupported).
