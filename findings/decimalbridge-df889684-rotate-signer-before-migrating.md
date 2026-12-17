---
id: decimalbridge-df889684-rotate-signer-before-migrating
format: 2
title: DecimalBridge stops redeeming if its validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code, and an admin can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  name: DecimalBridge
  code: verified
  code_url: https://etherscan.io/address/0xdf889684a4775c765c80ae40b426578d9d6ca037#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the validator role to a new key, and revoke the old one, before moving a validator's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  file: contracts/DecimalBridge.sol
  line: 294
  has: address signer = Misc.recover(hashedMsg, _v, _r, _s);
  says: redeem recovers the signer of the eth_sign hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  file: contracts/lib/Misc.sol
  lines:
  - 18
  - 19
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts
  for:
  - what
- id: rolecheck
  source: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  file: contracts/DecimalBridge.sol
  lines:
  - 295
  - 298
  has: hasRole(VALIDATOR_ROLE, signer)
  says: the recovered signer must hold the validator role
  for:
  - evidence-1
  - what
- id: mint
  source: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  file: contracts/DecimalBridge.sol
  line: 302
  has: DERC20(tokenAddress).mint(recipient, amount);
  says: a valid redeem mints the bridged token to the recipient
  for:
  - what
- id: grant
  source: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 163
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a holder of a role's admin role can grant that role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: roleadmin
  call: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: ADMIN_ROLE administers VALIDATOR_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-role
  call: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x44bce2a788d3f5b3c25b551219a6cb56e6948c63'
  is: true
  says: 0x44bc…8c63 holds ADMIN_ROLE
  for:
  - action
  - evidence-3
  - justification
  - what
- id: default-admin
  call: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x44bce2a788d3f5b3c25b551219a6cb56e6948c63'
  is: true
  says: 0x44bc…8c63 holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-eoa
  code: '0x44bce2a788d3f5b3c25b551219a6cb56e6948c63'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
  - justification
- id: admin-nonce
  nonce: '0x44bce2a788d3f5b3c25b551219a6cb56e6948c63'
  is: 33
  says: the admin has sent 33 transactions
  for:
  - evidence-3
- id: v-role
  call: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xd6ed66f787a15b9ed18d2cdbba56d149349b9bb8'
  is: true
  says: 0xd6ed…9bb8 holds VALIDATOR_ROLE
  for:
  - evidence-2
- id: v-code
  code: '0xd6ed66f787a15b9ed18d2cdbba56d149349b9bb8'
  is: empty
  says: the validator is an account without code
  for:
  - evidence-2
- id: redeem-tx
  tx: '0xc9a0d2ef3cf860672d8e04ec970bff18f72da9e2ca1d70f0ea0c77012042824c'
  to: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  ok: true
  says: a redeem call to the bridge succeeded
  for:
  - evidence-2
- id: redeem-rec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x48219c1929f9e3134be6d5854892fa4124134f327c4ed522dac983c9232fd395000000000000000000000000000000000000000000000000000000000000001c3db570db7d42da8005d6cab384d2be822fa26be6fc150b077dae16b83daf1eb16a6e6fc21ee3ca93fbb4282cdcbd94354678b5def2434cf9d62bde8038264fae'
  is: '0x000000000000000000000000d6ed66f787a15b9ed18d2cdbba56d149349b9bb8'
  says: the signature in that redeem, over its eth_sign message hash, recovers 0xd6ed…9bb8
  for:
  - evidence-2
- id: swap-state
  call: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: getSwapState(bytes32)(uint8)
  args:
  - '0x6332b879a4e987095a27232130431dec6f08b41bca469dc295046481c5701cc9'
  is: 2
  says: the swap message of that redeem is marked redeemed
  for:
  - evidence-2
- id: no1271
  selector: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the bridge has no ERC-1271 call
  for:
  - notes
- id: chain1
  call: '0xdf889684a4775c765c80ae40b426578d9d6ca037'
  fn: chainList(uint256)(bool)
  args:
  - 1
  is: true
  says: redeems from the Decimal chain are enabled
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
- who: r-df889684, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Decimal bridge redeem mints on a VALIDATOR_ROLE signature; the live admin can grant
    the role to a new key. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "c7e4e61efff8abd0a1c56b2e20943ff5956505ba09d97d81042d4b131c06e321"
related: []
---

## What happens

This bridge mints bridged tokens on redeem only when an address holding its validator role signs the transfer with ECDSA. If a validator's account takes real code, its signatures stop counting until an admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [redeem](https://etherscan.io/address/0xdf889684a4775c765c80ae40b426578d9d6ca037#code) recovers the signature with ecrecover and requires the signer to hold the validator role.
- A [real redeem](https://etherscan.io/tx/0xc9a0d2ef3cf860672d8e04ec970bff18f72da9e2ca1d70f0ea0c77012042824c) was signed by 0xd6ed…9bb8, an account without code that still holds the validator role.
- The [admin](https://etherscan.io/address/0x44bce2a788d3f5b3c25b551219a6cb56e6948c63), an account without code that has sent transactions, holds the role that grants and revokes validators.

## Reviewer notes

### Mechanism

redeem (DecimalBridge.sol 250-305) checks that chainFrom differs from this chain's id (2) and is enabled, deploys the token on first use, builds the message from nonce, amount, symbol, recipient, chainFrom and chainId, requires the swap to be unused, then recovers the eth_sign hash with Misc.recover (Misc.sol 6-21: low-s, v 27/28, ecrecover, non-zero signer) and requires hasRole(VALIDATOR_ROLE, signer) before marking the swap redeemed and minting the bridged token to the recipient (DERC20.mint needs MINTER_ROLE, which the bridge holds on DEL). Under EIP-8151 a validator with real code recovers as zero and Misc.recover reverts. VALIDATOR_ROLE's admin role is ADMIN_ROLE (constructor line 93; getRoleAdmin at the block); OpenZeppelin grantRole/revokeRole (AccessControl.sol 163, 176) let an ADMIN_ROLE holder replace validators. At the block 0x44bc…8c63 (EOA, nonce 33, the deployer) holds both DEFAULT_ADMIN_ROLE and ADMIN_ROLE. Validators cannot be enumerated without the role logs: the first validator granted after deployment (0xd2d9…a9ba) no longer holds the role; 0xd6ed…9bb8, which signed the redeem at block 19,786,406, does. chainList[1] (Decimal) is enabled and the DEL token is not paused, so the path is open at the block, though nothing called the bridge in the 90 days before it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: redeem has none (lines 286-298) and isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all remaining gas (Misc.sol line 18).
- Ruled out: a signature rechecked after others relied on it: the validator signs a mint for a burn already made on the other chain, and after a rotation the new validator key can sign the same message again, as the swap is only marked when redeemed; filed as a notice, like the Celer bridge's signer set.
- Ruled out: a direct path for users: none; ADMIN_ROLE can grant MINTER_ROLE and mint through mintToken without a signature, which is the operator's path, not the user's.
- Ruled out: the path closed at the block: chainList(1) is true, DEL is not paused and its supply is 417,424 tokens; the lowercase 'del' token is paused with zero supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
