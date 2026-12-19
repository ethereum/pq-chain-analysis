---
id: tranche-4111c7f6-signed-shortcut-lost
format: 2
title: Strata Junior USDe holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4111c7f6bf113bae127c16c05a72566fe57366d0'
  name: Tranche
  code: verified
  code_url: https://etherscan.io/address/0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c#code
  proxy_of: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  copies: 6
  family: 8738b10fef9d795fc69070e6314dbaca
  upgradeable: 'yes'
  admin: '0x6f2685a60f835b7165218c61cba7320e77877668'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops working once their accounts take real code, and that a direct approve call
  still works.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x4111c7f6bf113bae127c16c05a72566fe57366d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  says: the proxy runs Tranche at 0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c
  for:
  - evidence-3
- id: symbol
  call: '0x4111c7f6bf113bae127c16c05a72566fe57366d0'
  fn: symbol()(string)
  is: Strata Junior USDe
  says: the token's symbol at the block is Strata Junior USDe
  for:
  - what
- id: supply
  call: '0x4111c7f6bf113bae127c16c05a72566fe57366d0'
  fn: totalSupply()(uint256)
  is: '20000000000000000000'
  says: the share token has a supply at this address, so it is in use here
  for:
  - evidence-3
- id: inherit
  source: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  file: contracts/tranches/Tranche.sol
  line: 16
  has: contract Tranche is CDOComponent, ERC4626Upgradeable, ERC20PermitUpgradeable {
  says: Tranche takes permit from OpenZeppelin's ERC20PermitUpgradeable
  for:
  - notes
- id: permit-recover
  source: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 68
  has: revert ERC2612InvalidSigner(signer, owner);
  says: a recovered signer other than the owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call, with no gas amount fixed
  for:
  - evidence-1
- id: permit-live
  call: '0x4111c7f6bf113bae127c16c05a72566fe57366d0'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit with a future deadline reaches the signer comparison at the block
  for:
  - evidence-2
  - what
- id: approve
  source: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  fn: approve(address,uint256)
  says: the implementation's code carries approve
  for:
  - action
- id: no-1271
  selector: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature function
  for:
  - justification
  - what
- id: owner-exit
  source: '0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c'
  file: contracts/tranches/Tranche.sol
  lines:
  - 211
  - 212
  has: _spendAllowance(owner, caller, shares);
  says: the allowance is spent only when someone other than the owner withdraws
  for:
  - notes
- id: cdo
  call: '0x4111c7f6bf113bae127c16c05a72566fe57366d0'
  fn: cdo()(address)
  is: '0x1F5A750Ecf519Dd2Fa1a67C32BcAA144DDc4Cdc4'
  says: the tranche's CDO is 0x1f5a750ecf519dd2fa1a67c32bcaa144ddc4cdc4
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4111c7f61, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Strata Junior USDe tranche proxy (20 shares): permit checks ECDSA only, approve stays open; a test
    permit reaches the signer comparison: PQ-19 INFORMATIONAL notice. Refuter agreed. No correction by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:66-68), approve is direct; permit-live reaches ERC2612InvalidSigner at the block, so the path is open"
  claims: "0bfb5fe21877a0da1951d8fd4bbb6b065a65534e5e379f65116291376d9da40e"
related: []
---

## What happens

The Strata Junior USDe tranche token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly; permit is open at the block. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.
- A test permit sent to the [token](https://etherscan.io/address/0x4111c7f6bf113bae127c16c05a72566fe57366d0#code) reaches the signer comparison at the block: no pause or switch closes permit.
- The [proxy](https://etherscan.io/address/0x4111c7f6bf113bae127c16c05a72566fe57366d0#code) runs the Tranche implementation and has shares outstanding, so the token is in use here.

## Reviewer notes

### Mechanism

The address is a transparent proxy (EIP-1967) to Tranche 0xb0a808df4328bf17f5e1b2c63c426f0a5a89f62c. Tranche inherits ERC20PermitUpgradeable (Tranche.sol line 16) and overrides neither permit, approve nor _approve. permit (ERC20PermitUpgradeable.sol lines 49-72) checks the signed deadline, hashes the struct with the owner's nonce, recovers with ECDSA.recover (a plain ecrecover, ECDSA.sol line 148) and requires signer == owner, then sets the allowance. A permit with a future deadline sent through the proxy reverts as ERC2612InvalidSigner, so permit is reachable at the block. approve (ERC20Upgradeable.sol lines 149-153) sets the caller's own allowance with no signature. Assets are accounted in the CDO 0x1f5a750ecf519dd2fa1a67c32bcaa144ddc4cdc4. On chain name() returns jrUSDe and symbol() returns Strata Junior USDe.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation's code, and permit has no such branch (lines 49-72).
- Ruled out: another signed function: Tranche.sol and its own contracts call no signature recovery; deposit, mint, withdraw and redeem take none.
- Ruled out: a closed permit: a permit with a future deadline reaches the signer comparison at the block; its guards are the signed deadline and the owner's nonce.
- Ruled out: an unused address: the proxy points at the implementation and has 20 shares outstanding at the block.
- Ruled out: a locked holding: the holder's own withdraw and redeem spend no allowance (Tranche.sol lines 211-212), so nothing is locked.
- Ruled out: a fixed gas amount: ECDSA.recover makes a plain ecrecover call, so this is not a gas finding.
- Ruled out: whose money: the proxy holds $0 at the block, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
