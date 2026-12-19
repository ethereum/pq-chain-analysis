---
id: boldtoken-bbf715f0-signed-shortcut-lost
format: 2
title: 'Unconfigured ebUSD copy: holders whose accounts take real code would lose permit'
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only permit, and only by moving its account to real code; approve still works. No
  ebUSD exists here yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  name: BoldToken
  code: verified
  code_url: https://etherscan.io/address/0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the owner ever sets a collateral registry here, tell holders that permit stops once their account takes
  real code; approve keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 65
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call before the allowance is set
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve-src
  source: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - justification
  - what
  - whose
- id: zero-src
  source: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, and a zero result is an invalid signature
  for:
  - what
- id: throw-src
  source: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts with this text
  for:
  - notes
- id: permit-open
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: permit is reachable at the block and a zero recovery reverts
  for:
  - evidence-1
- id: approve-call
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a direct approve succeeds at the block
  for:
  - what
- id: no-1271
  selector: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 path
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 path
  for:
  - evidence-1
  - what
- id: supply
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: totalSupply()(uint256)
  is: '0'
  says: no ebUSD exists at this address
  for:
  - justification
  - what
- id: registry
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: collateralRegistryAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no collateral registry is set
  for:
  - what
- id: mint-reverts
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: mint(address,uint256)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: mint reverts while no registry is set
  for:
  - what
- id: setter-src
  source: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  file: src/BoldToken.sol
  lines:
  - 38
  - 48
  has: onlyOwner
  says: setCollateralRegistry is owner-only, sets the registry and then renounces ownership
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  fn: owner()(address)
  is: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  says: the owner is still set
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  is: 142
  says: the owner has sent 142 transactions
  for:
  - evidence-2
- id: owner-can-set
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  data: '0x34fd38f90000000000000000000000003333333333333333333333333333333333333333'
  from: '0xeba5864d192954d02fb0da889bd1bd60493d83f6'
  is: 0x
  says: setCollateralRegistry from the owner succeeds at the block
  for:
  - action
  - evidence-2
- id: not-owner-cannot
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  data: '0x34fd38f90000000000000000000000003333333333333333333333333333333333333333'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot set the registry
  for:
  - evidence-2
  - what
- id: mint-once-set
  call: '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00'
  data: '0x40c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000a': '0x0000000000000000000000003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x600160005260206000f3'
  is: 0x
  says: with the registry slot (10) set to a registry that approves the caller, mint succeeds
  for:
  - action
  - evidence-2
- id: live-name
  call: '0x09fd37d9aa613789c517e76df1c53aece2b60df4'
  fn: name()(string)
  is: ebUSD Stablecoin
  says: the ebUSD in use carries the same name
  for:
  - notes
- id: live-supply
  call: '0x09fd37d9aa613789c517e76df1c53aece2b60df4'
  fn: totalSupply()(uint256)
  is: '11288753466834580860438'
  says: the ebUSD in use has a supply of 11,288.75 tokens
  for:
  - notes
- id: live-impl
  storage: '0x09fd37d9aa613789c517e76df1c53aece2b60df4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a5ae6f430e89b2c571ebf091a20a3d74a28cb726'
  says: the ebUSD in use is a proxy running implementation 0xa5ae6f430e89b2c571ebf091a20a3d74a28cb726, not this
    address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-bbf715f0-c, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ebUSD BoldToken, never configured: permit recovers only the holder''s ECDSA signature (OpenZeppelin
    v4; a zero recovery reverts with the text ''ECDSA: invalid signature''), and approve stays open. Dormant: supply
    0 and no collateral registry. Only the live owner 0xeba5 (nonce 142) can start it, with setCollateralRegistry;
    its call succeeds at the block, and mint then works. The ebUSD people hold is proxy 0x09fd37d9, which has its
    own card. LOW -> INFORMATIONAL PQ-19, liveness. History: card 1 was refused by its refuter as a test copy; the
    redo as a removal was refused by its refuter (a live owner can start it). Rewritten a second time as a dormant
    card under the lane''s ruling on standalone tokens anyone or the owner can start (0x74f6bbb5); its refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm reachable ECDSA-only permit, surviving approve, zero supply and owner-enabled configuration; PQ-19 fits and no duplicate exists."
  claims: "64752cdca0e69dcdf37d756414530dcb97224e60f22821b23d060c9a07b5b1e5"
related: []
---

## What happens

This ebUSD token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder moving its account to real code loses permit but keeps approve; an EIP-7702 delegation keeps permit. It was never configured: no supply and no collateral registry, which only its owner can set.

## Evidence

- [permit](https://etherscan.io/address/0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00#code) recovers the signer with ECDSA and requires it to be the holder; the code has no ERC-1271 check.
- [setCollateralRegistry](https://etherscan.io/address/0xbbf715f0c7ef4a7f27a926f49b2f2c6b51c6ad00#code) is open only to the owner, an account without code; a call from it succeeds, and mint can then create holders.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 49-68) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64) and requires it to equal the holder named in the call (line 65) before setting the allowance. ECDSA.tryRecover calls ecrecover with all remaining gas (ECDSA line 139); a zero result reverts with "ECDSA: invalid signature" (line 27). Under EIP-8151 a holder whose account has real code recovers to nothing, so its permit reverts; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is in the code. approve (ERC20, lines 136-140) sets the caller's own allowance with no signature. State at the block: totalSupply() is 0 and collateralRegistryAddress() is zero, so mint, which asks the registry whether the caller is a borrower-operations or active-pool contract, reverts. owner() is 0xeba5864d192954d02fb0da889bd1bd60493d83f6, an account without code with nonce 142. setCollateralRegistry (BoldToken, lines 38-48) is onlyOwner: an eth_call from the owner succeeds, a stranger's reverts with "Ownable: caller is not the owner". It sets the registry and then renounces ownership (line 47), so it runs once. With storage slot 10 pointing at a registry that approves the caller, mint succeeds, so holders can exist once the owner configures the token; permit is reachable today and reverts only on a bad signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: the live owner can still call setCollateralRegistry (an eth_call from it succeeds), so the card states the dormancy instead of removing the row.
- Ruled out: unused implementation: the tool found no proxy slot set and no DELEGATECALL; this is a standalone token with its own state, set up by its own owner.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a break without migrating: ECDSA.tryRecover uses the plain ecrecover builtin, which forwards all gas (ECDSA line 139); no fixed gas amount.
- Ruled out: the ebUSD in use: the upgradeable proxy 0x09fd37d9aa613789c517e76df1c53aece2b60df4 (name "ebUSD Stablecoin", supply 11,288.75 ebUSD) runs implementation 0xa5ae6f430e89b2c571ebf091a20a3d74a28cb726, not this code, and has its own card, boldtoken-09fd37d9-signed-shortcut-lost.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
