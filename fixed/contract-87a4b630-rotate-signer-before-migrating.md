---
id: contract-87a4b630-rotate-signer-before-migrating
format: 2
title: Admin-signed orders stop counting if an admin account takes real code
status: candidate
severity: INFORMATIONAL
justification: Signed orders fail if the signing admin moves to real code; an admin can add a key directly, and
  the orders are dormant.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  code: bytecode
  code_url: https://etherscan.io/address/0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4#code
  proxy_of: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
value:
  usd: 64
  basis: held
activity: {}
impact: liveness
action: Add another ECDSA admin with addWhitelistAdmin before moving an admin account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  says: the proxy runs the code at 0x7167adde
  for:
  - notes
- id: inited
  storage: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  slot: '0x0'
  is: 1
  says: the proxy is initialized and not initializing, so the initializer cannot run again
  for:
  - notes
- id: selissue
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 63aceb320d
  says: the code dispatches issueRebalancingSetFromERC20 (0xaceb320d)
  for:
  - what
- id: selredeem
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 63d287a1a7
  says: the code dispatches redeemRebalancingSetIntoERC20 (0xd287a1a7)
  for:
  - what
- id: issuerec
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 6114b88a898686612814565b9050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561152a576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161152190614309565b60405180910390fd5b61153381611af8565b611572
  says: the issue order recovers its signer, reverts on address(0), and requires the signer to hold the admin role
  for:
  - evidence-1
  - justification
  - what
- id: redeemrec
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 6000611cbc8a89878787612a3e565b9050600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415611d2e576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401611d2590614309565b60405180910390fd5b611d3781611af8565b611d76
  says: the redeem order recovers its signer, reverts on address(0), and requires the signer to hold the admin role
  for:
  - evidence-1
  - justification
  - what
- id: role66
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b6000611b0e82606661268190919063ffffffff1656
  says: the admin test reads the role mapping at slot 0x66
  for:
  - what
- id: stradmin
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 7369676e6572206973206e6f7420616e2061646d696e
  says: the code holds the revert text 'signer is not an admin'
  for:
  - evidence-1
  - what
- id: recovergas
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b6020604051602081039080840390855afa
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - notes
- id: no1271
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 1626ba7e
  absent: true
  says: the code never asks the final ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: nolegacy1271
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 20c13b0b
  absent: true
  says: the code never asks the legacy ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: env
  storage: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  slot: '0xce'
  is: 1
  says: the environment byte is 1, not 0
  for:
  - evidence-3
  - what
- id: getiss
  call: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  fn: getRebalancingSetIssuanceModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the issuance module getter returns the zero address
  for:
  - evidence-3
  - justification
  - what
- id: getex
  call: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  fn: getRebalancingSetExchangeIssuanceModule()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the exchange issuance module getter returns the zero address
  for:
  - evidence-3
  - justification
  - what
- id: getterbytes
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b600080600281111561139457fe5b60ce60009054906101000a900460ff1660028111156113af57fe5b14156113d15773da6786379ff88729264d31d472fa917f5e56144390506113d2565b5b90565b
  says: the issuance module getter returns its constant only when the environment byte at slot 0xce is 0
  for:
  - what
- id: issuecall
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 6119b2611386565b73ffffffffffffffffffffffffffffffffffffffff16631cc0bd618d8d60016040518463ffffffff1660e01b81526004016119ef939291906141b7565b600060405180830381600087803b158015611a0957600080fd5b505af1
  says: the issue order calls the issuance module's address behind an EXTCODESIZE check that reverts when it has
    no code
  for:
  - what
- id: issuecall2
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b611a2e610fdb565b73ffffffffffffffffffffffffffffffffffffffff1663
  says: the other branch of the issue order calls the exchange issuance module's address
  for:
  - what
- id: seladdadmin
  selector: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  fn: addWhitelistAdmin(address)
  says: the code has addWhitelistAdmin
  for:
  - action
- id: addadmingate
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b6111e86111e36125c5565b611af8565b611227
  says: addWhitelistAdmin requires the caller to hold the admin role, then adds the account
  for:
  - action
  - justification
- id: isadmin
  call: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x03ee73989d3815d23f717170194a0ba178de34dd'
  is: true
  says: 0x03ee holds the admin role at the block
  for:
  - action
  - evidence-2
- id: admincode
  code: '0x03ee73989d3815d23f717170194a0ba178de34dd'
  is: empty
  says: the admin account has no code at the block
  for:
  - evidence-2
- id: adminnonce
  nonce: '0x03ee73989d3815d23f717170194a0ba178de34dd'
  is: 3
  says: the admin account has sent three transactions
  for:
  - notes
- id: adminlog
  logs: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 10595603
  to: 10595603
  count: 1
  has: 03ee73989d3815d23f717170194a0ba178de34dd
  says: the setup transaction made 0x03ee a whitelist admin
  for:
  - evidence-2
- id: notwl
  call: '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  fn: isWhitelisted(address)(bool)
  args:
  - '0x03ee73989d3815d23f717170194a0ba178de34dd'
  is: false
  says: 0x03ee is not whitelisted
  for:
  - notes
- id: wlgate
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 610b2f610b2a6125c5565b610aea56
  says: withdrawERC20 requires a whitelisted caller
  for:
  - notes
- id: sweepgate
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 6108e36108de6125c5565b611af8565b61
  says: withdrawAllAdmin requires an admin caller
  for:
  - notes
- id: sweeptocaller
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 73117fc64fe66cc14ab01e3fd46eb24a80c1201cad63beabacc8868685818110610a0e57fe5b9050602002013573ffffffffffffffffffffffffffffffffffffffff163384
  says: withdrawAllAdmin transfers each token to the caller
  for:
  - notes
- id: signedwl
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b6123bf81611af8565b6123fe576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016123f590614269565b60405180910390fd5b612407836107ed56
  says: addSignedWhitelisted checks the signer's admin role, then runs addWhitelisted, which checks the caller's
  for:
  - notes
- id: signedadm
  bytecode: '0x7167adde9b09fe79dc332dfa643da9db3dd89b26'
  has: 5b6124e181611af8565b612520576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161251790614269565b60405180910390fd5b612529836111d856
  says: addSignedWhitelistAdmin checks the signer's admin role, then runs addWhitelistAdmin, which checks the caller's
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4'
  is: 64188154
  says: the proxy holds 64,188,154 base units of USDC
  for:
  - notes
- id: padminowner
  call: '0xf7f787e72167f6b69a95e5d9627b788166fcae26'
  fn: owner()(address)
  is: '0x259F872A24BCC095BA1D9798b9C2C52423cA9BCf'
  says: the ProxyAdmin is owned by 0x259f
  for:
  - notes
- id: padminownercode
  code: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: empty
  says: the ProxyAdmin's owner is an account without code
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
- who: r-87a4b630, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-42, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-1967 proxy, initialized, running unverified code 0x7167adde (a rebalancing-set issuer): issue
    and redeem orders run only when a whitelist admin signs them with ECDSA, no ERC-1271 path. One admin read at
    the block, 0x03ee7398, a plain account; it adds another key directly with addWhitelistAdmin. Both orders revert
    at the block (module getters unset; only the initializer writes that byte, so only a ProxyAdmin upgrade reopens
    them): dormant. 64.19 USDC held; an admin withdraws it directly. Re-rated LOW to INFORMATIONAL PQ-17, candidate
    on bytecode evidence, with two open questions (whose USDC; other admins). Reader''s correction after the refuter
    agreed: dropped one Reviewer notes line; no claim changed.'
- who: "reader-42"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA admin-role gate with no ERC-1271; module getters return zero (env byte 1) so both orders revert, dormant as stated; addWhitelistAdmin rotates"
  claims: "d29ee64c1d3ef65fb37c13e04c31c8c1ba0ed8befb4bf884f07cf1efb7d216f5"
related: []
---

## What happens

This contract runs issue and redeem orders that a whitelist admin signs with ECDSA. At this block both revert: its configured environment leaves the modules they call unset. An admin whose account takes real code would no longer count; an EIP-7702 delegation still does.

## Evidence

- [The code](https://etherscan.io/address/0x7167adde9b09fe79dc332dfa643da9db3dd89b26#code) reverts "signer is not an admin" unless an order's ECDSA signer has the admin role; it asks no ERC-1271.
- [The proxy](https://etherscan.io/address/0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4#readProxyContract) names 0x03ee73989d3815d23f717170194a0ba178de34dd a whitelist admin; that account has no code.
- [Its module getters](https://etherscan.io/address/0x87a4b6307f985e13f89a25265e0ba5ef22cc68a4#readProxyContract) return the zero address at this block.

## Reviewer notes

### Mechanism

Proxy at EIP-1967 slot to unverified code 0x7167adde. issueRebalancingSetFromERC20 (0xaceb320d) and redeemRebalancingSetIntoERC20 (0xd287a1a7) take no caller check: each marks the order hash used ("Replay attack detected."), hashes the arguments with address(this), applies the eth_sign prefix, recovers with ecrecover forwarding all gas, reverts "Invalid signature" on address(0) and "signer is not an admin" unless the signer has the WhitelistAdmin role (role mapping at slot 0x66). Each ends with a CALL to the issuance module (getRebalancingSetIssuanceModule) or the exchange issuance module (getRebalancingSetExchangeIssuanceModule), behind an EXTCODESIZE check. Those getters return a constant only when the environment byte (slot 0xce) is 0; it is 1 here, so both return address(0) and both orders revert. Slot 0xce is written only in the initializer, and slot 0 shows the proxy initialized; an upgrade by the ProxyAdmin, whose owner is an account without code, could change that. Admins are stored: addWhitelistAdmin (caller must be an admin) adds one, renounceWhitelistAdmin drops the caller. addSignedWhitelisted and addSignedWhitelistAdmin recover an admin's signature and then run addWhitelisted or addWhitelistAdmin, which also require the caller to be an admin, so the same act stays open by a direct call. withdrawAllAdmin lets an admin send every listed token's balance to itself with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL), so no constant is below the new price.
- Ruled out: an ERC-1271 path for an admin with code: neither 0x1626ba7e nor 0x20c13b0b is anywhere in the code.
- Ruled out: addSignedWhitelisted and addSignedWhitelistAdmin: the caller must already be an admin and can call addWhitelisted or addWhitelistAdmin directly, so a migrated signer loses nothing there.
- Ruled out: locked funds: withdrawAllAdmin sends the balance to the calling admin by a direct call with no signature; withdrawERC20 and withdrawETH need a whitelisted caller, and 0x03ee is not whitelisted at the block.
- Ruled out: the other proxy of this code, 0x9cd3869b919826060be30bc8500b07a5c07e5e7e, is its own address and was not read for this card.

### Questions

- Whose are the 64,188,154 base units of USDC this address holds: the admin's own, or deposited by others?
- Are there whitelist admins other than 0x03ee73989d3815d23f717170194a0ba178de34dd? Only the WhitelistAdminAdded log of block 10,595,603 was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass probed `admin()`, a view that reads the card's own `admin:` field, not a setter; the actual replacing call, addWhitelistAdmin, requires the caller to already hold the admin role (check addadmingate). Holds.
