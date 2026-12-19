---
id: contract-4cbb5f56-fixed-signer
format: 2
title: Resolver contract's signatures stop counting if an owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Only the two owner keys fixed in the code can sign for it; it breaks only if an owner moves to real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884#code
  copies: 2
  family: e31ea63bcb61f8a453384a5de2d3c550
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Deploy a new contract with new owner keys before moving either owner's account to real code; this code cannot
  change its owners.
evidence_level: bytecode
checks:
- id: sig-path
  bytecode: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  has: 5b60006101ca6100f98585856109a2565b6101f4577fffffffff
  says: isValidSignature recovers the signer (routine 0x9a2), passes it to isOwner (0x622) and returns 0xffffffff
    on no match
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  has: 848152600080526020600060808360015afa506000519150
  says: the recovery routine calls precompile 0x01 with all remaining gas and reads the recovered address
  for:
  - evidence-1
  - what
- id: owners-fixed
  bytecode: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  has: 5b60007f00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce9073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806106c957507f000000000000000000000000315b47a8c3780434b153667588db4ca628526e20
  says: isOwner compares an address with two owner addresses that are constants in the code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: owner1
  call: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  fn: owner1()(address)
  is: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  says: the first owner key
  for:
  - what
- id: owner2
  call: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  fn: owner2()(address)
  is: '0x315b47a8c3780434b153667588db4ca628526e20'
  says: the second owner key
  for:
  - what
- id: junk-sig
  call: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: a signature that does not recover to an owner is refused
  for:
  - what
- id: direct-gate
  bytecode: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  has: 5b6106d833610622565b1561070f57
  says: approve checks the caller with isOwner, with no signature
  for:
  - what
- id: rescue-gate
  bytecode: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  has: 5b6108b633610622565b1561
  says: rescueFunds checks the caller with isOwner, with no signature
  for:
  - what
  - whose
- id: rescue-to-caller
  bytecode: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  has: 30600482015261099f903390
  says: rescueFunds sends the contract's token balance to the calling owner
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: no-proxy
  storage: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: owner1-eoa
  code: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: empty
  says: the first owner key's account has no code at the block
  for:
  - action
- id: owner2-eoa
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: the second owner key's account has no code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-4cbb5f56, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only
    when ecrecover (all gas, no ERC-1271 fallback) returns two owner keys fixed in code (0x55dc...ce90, 0x315b...6e20),
    both without code; the refuter confirmed the recovery is reached (the free memory pointer is set to 0x80 first)
    with a state-override call. No proxy, no upgrade, no storage write, so moved from signer-upgrade-only to fixed-signer,
    PQ-17, re-rated MEDIUM to INFORMATIONAL (a migration notice); the key holders keep their direct owner-only calls.
    Refuter agreed; no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified ERC-1271 contract (explorer label: 1inch): isValidSignature accepts a signature only when ecrecover (all gas, no ERC-1271 fallback) returns two owner keys fixed in code (0x55dc...ce90, 0..."
  claims: "2bfaa20f896a10fcf551b2bff7827c3266efe771386257a924b16406970bd7e9"
related: []
---

## What happens

This contract accepts a signature made in its name only if it recovers to one of two owner keys fixed in its code. An owner whose account takes real code can no longer sign for it; an EIP-7702 delegation keeps working. Its owner functions are direct calls and still work. It holds no ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884#code) (unverified) recovers the signer with ecrecover and compares it with two owner addresses held as constants.
- The code has no proxy slot and no upgrade function, so the owner keys cannot be replaced ([code](https://etherscan.io/address/0x4cbb5f562e3dc7c35b54fc2c2719b489b84dc884#code)).

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (entry at 0x1ba) calls a recovery routine at 0x9a2 that accepts 65- or 64-byte (EIP-2098) signatures, rejects high s, and STATICCALLs precompile 0x01 with all remaining gas (0xa50-0xa61). The result goes to isOwner (0x622), which compares it with two PUSH32 constants, owner1 0x55dc...ce90 and owner2 0x315b...6e20. A match returns 0x1626ba7e, else 0xffffffff. There is no SSTORE, DELEGATECALL or SELFDESTRUCT in the code, so the owners cannot change. approve (0x6cf), the multi-token rescue d824d791 (0x754) and rescueFunds (0x8ad) check CALLER with isOwner and send balances to the caller. resolveOrders (0x21e) is callable only by 0xa888...7647 and requires its first argument to be an owner. None of these direct paths recovers a signature, so an owner whose account takes real code still runs them; only signatures made in this contract's name by that owner stop validating. The other owner's signatures keep validating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL at 0xa60).
- Ruled out: an ERC-1271 or code-size branch for owners with code: isOwner only compares addresses.
- Ruled out: an upgrade or setter: no proxy slot, no upgradeTo, no SSTORE in the runtime code, so the root issue is a key fixed in code, not one an upgrade replaces.
- Ruled out: owners already with code: both owner addresses have no code and have sent transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
