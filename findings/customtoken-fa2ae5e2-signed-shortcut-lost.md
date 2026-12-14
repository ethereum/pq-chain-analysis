---
id: customtoken-fa2ae5e2-signed-shortcut-lost
format: 2
title: NUVA F3AX permit and signed transfers fail once an account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed paths fail only for a holder that moves its own account to real code; approve and transfer
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  name: CustomToken
  project: nuva-labs
  code: verified
  code_url: https://etherscan.io/address/0xec9b29f63ca4061f483d4aa0e88415f28860343a#code
  proxy_of: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd9eb55aa9d7df03dfa022f71dad7bada1185a368'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve or transfer directly once your account has real code; keep permit and EIP-3009 flows on an account
  without code.
evidence_level: onchain
checks:
- id: slot
  storage: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  says: the proxy's implementation slot names the CustomToken implementation at the block
  for:
  - evidence-1
- id: proxycode
  code: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  is: contract
  bytes: 93
  says: the address users call is the 93-byte ERC1967Proxy
  for:
  - notes
- id: implslot
  storage: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the implementation holds no implementation slot of its own
  for:
  - notes
- id: name
  call: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  fn: name()(string)
  is: NUVA F3AX
  says: the token's name, read through the proxy
  for:
  - notes
- id: supply
  call: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  fn: totalSupply()(uint256)
  is: 0
  says: the token had no supply at the block
  for:
  - evidence-3
  - what
- id: permit
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it equals the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the permit recovery is a call to the ecrecover precompile
  for:
  - justification
  - what
- id: eip3009
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/modules/eip-3009/EIP3009.sol
  lines:
  - 177
  - 185
  has: EIP712.recover(_domainSeparator(), v, r, s, data) == from
  says: a signed EIP-3009 transfer recovers the sender and moves the tokens in the same call
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover3009
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/modules/eip-3009/ECRecover.sol
  line: 59
  has: address signer = ecrecover(digest, v, r, s);
  says: the EIP-3009 recovery is also the ecrecover precompile
  for:
  - justification
  - what
- id: eip3009read
  call: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  fn: authorizationState(address,bytes32)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: false
  says: the EIP-3009 module answers through the proxy and the cancel nonce is unused
  for:
  - what
- id: no-1271
  bytecode: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: livepermit
  call: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7f97e1d078d1fef0db4a52e3cbc8c0307d11f6cd037d42bbb39199232a6d037d02f7c873e1f9c8bc774bc891e0f0f92569f8ce50f440743fa8ad3101c9dc8ecb'
  is: 0x
  says: a valid permit signature, signed by the well-known development key for its own address at nonce 0, is accepted
    at the block
  for:
  - action
  - evidence-3
  - what
- id: livecancel
  call: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  data: '0x5a049a7000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c486902cfff7f3cdc2489da8179c3bad184639224df30d32f23548f1bf7f2f78b79c144bda20e9b73471e84c7fd052c3dd9c9a96fb25bc99a1cb497c3a3e4556e'
  is: 0x
  says: a signed EIP-3009 cancelAuthorization from the same key is accepted at the block
  for:
  - action
  - evidence-2
  - what
- id: approve
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets an allowance by a direct call from the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 121
  has: function transfer(address to, uint256 value) public virtual returns (bool) {
  says: transfer moves tokens by a direct call from the holder, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa'
  fn: owner()(address)
  is: '0xd9eb55aa9d7df03dfa022f71dad7bada1185a368'
  says: the token's owner, which can add a minter and upgrade the token
  for:
  - notes
- id: ownercode
  code: '0xd9eb55aa9d7df03dfa022f71dad7bada1185a368'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: ownernonce
  nonce: '0xd9eb55aa9d7df03dfa022f71dad7bada1185a368'
  is: 273
  says: 'the owner has sent 273 transactions: a live key'
  for:
  - notes
- id: addminter
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/CustomToken.sol
  line: 78
  has: function addMinter(address _minter) external onlyOwner {
  says: the owner can grant the minter role
  for:
  - notes
- id: mint
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/CustomToken.sol
  line: 129
  has: function mint(address to, uint256 amount) external onlyRole(MINTER_ROLE) {
  says: a minter can mint, so the token can come back into use
  for:
  - notes
- id: init-disabled
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/CustomToken.sol
  line: 47
  has: _disableInitializers();
  says: the implementation cannot be initialized at its own address
  for:
  - notes
- id: authupgrade
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/CustomToken.sol
  lines:
  - 163
  - 165
  has: internal override onlyOwner {
  says: upgrades are authorized by the owner
  for:
  - notes
- id: team
  source: '0xec9b29f63ca4061f483d4aa0e88415f28860343a'
  file: contracts/modules/eip-3009/EIP3009.sol
  line: 6
  has: Copyright (c) 2026 Nuva Labs
  says: the token's own modules are copyrighted by Nuva Labs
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
- who: r-fa2ae5e2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CustomToken (NUVA F3AX, a genuine EIP-1967 proxy to 0xec9b29f6) has zero supply at the block but
    its owner is a live EOA (273 transactions), so the signed paths are open: permit and EIP-3009 cancel were both
    accepted live at the block through the proxy, and the 12,931-byte runtime holds no ERC-1271 selector, while
    transfer and approve are ungated direct calls; under EIP-8151 a holder whose account takes real code loses the
    signed shortcuts and keeps the direct ones, so the PQ-19 migration notice at INFORMATIONAL stands, nothing held
    (0 ETH, 0 supply). Fix: holders moving to real code approve and transfer directly. Project nuva-labs from the
    implementation''s copyright line. Refuter agreed (10 checks re-run, all 13 attempts made).'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: users call the 93-byte ERC1967Proxy whose slot names the verified CustomToken, which offers permit and the EIP-3009 transferWithAuthorization/receiveWithAuthorization/cancelAuthorization shortcuts, each recovering with ecrecover and comparing with the authorizer named in the call, no ERC-1271 branch anywhere, beside plain approve and transfer that need no signature. Both signed paths were accepted live at the block, and the token is initialized with zero supply and a live EOA owner (273 transactions) who can mint and upgrade. PQ-19 migration notice at INFORMATIONAL follows; nothing fails with nobody migrating."
  claims: "0e9fc52fae1a7855c5e0ad6740304fe8c96cb60b18c7d5a0dd70fcede9019307"
related: []
---

## What happens

A holder sets an allowance or moves tokens by signature: permit and EIP-3009 transfers, both ECDSA only. A holder whose account takes real code loses both and keeps approve and transfer; an EIP-7702 delegation still recovers. The token had no supply at the block; a valid signature still works.

## Evidence

- The [verified source](https://etherscan.io/address/0xec9b29f63ca4061f483d4aa0e88415f28860343a#code) recovers a permit with ECDSA and reverts unless the signer is the holder.
- The same [source](https://etherscan.io/address/0xec9b29f63ca4061f483d4aa0e88415f28860343a#code) takes EIP-3009 signed transfers; approve and transfer are plain calls the holder sends.
- The [token](https://etherscan.io/address/0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa) had no supply at the block, and a signed permit from a live key is still accepted.

## Reviewer notes

### Mechanism

Users call the 93-byte ERC1967Proxy at 0xfa2ae5e2b15cb6c4fe1ef645127ce6af774cb0aa; its implementation slot names CustomToken 0xec9b29f63ca4061f483d4aa0e88415f28860343a, which delegates every call. CustomToken is a UUPS-upgradeable ERC20 with two signed shortcuts beside its plain ERC-20 functions. permit hashes the typed data and recovers the signer with ECDSA.recover, which calls the ecrecover precompile; it reverts unless the recovered address equals the owner named in the call, then sets the allowance. The EIP-3009 module adds transferWithAuthorization, receiveWithAuthorization and cancelAuthorization: each recovers with EIP712.recover to ECRecover.recover, which calls ecrecover, and compares with the authorizer named in the call; a signed transfer then moves the tokens in the same call. No branch asks the signer account: neither isValidSignature selector is in the runtime code. approve and transfer do the same acts by a direct call from the holder. State at block 26,438,999: initialize has run (name NUVA F3AX, symbol nvF3AX, 12 decimals), totalSupply is 0, and the owner is an externally owned account with 273 transactions that can addMinter, mint through the minter role, and upgrade. The implementation at its own address disables its initializers and holds no implementation slot, so it runs only behind this proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the runtime code holds neither isValidSignature selector and the permit and EIP-3009 sources branch on nothing but the recovered address (no-1271, no-1271-legacy, permit, eip3009).
- Ruled out: a re-checked signature: permit and EIP-3009 check the signature in the same call that uses it.
- Ruled out: a fixed gas amount: the recoveries call ecrecover from Solidity, which forwards most remaining gas; nothing pins the precompile gas (ecdsa, ecrecover3009).
- Ruled out: the implementation alone: its constructor disables initializers and its own implementation slot is empty, so it runs only behind this proxy (init-disabled, implslot).
- Ruled out: a closed path: supply is zero, but the owner is a live externally owned account that can add a minter and mint (owner, ownercode, ownernonce, addminter, mint).
- Ruled out: an own-signature-only exit: nothing is held or released on a signature alone; the same acts stay open by approve or transfer (approve, transfer).
- Ruled out: another signed function left out: the only recoveries in the source are the permit one and the EIP-3009 module one (permit, ecdsa, eip3009, ecrecover3009).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
