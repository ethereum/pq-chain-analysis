---
id: zoraproxy-c22b30e4-signed-shortcut-lost
format: 2
title: RAC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  name: ZoraProxy
  code: verified
  code_url: https://etherscan.io/address/0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f#code
  proxy_of: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  copies: 2
  family: 4e2ecfa7b5d5ecff890b2adca0a49d28
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell RAC holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: implementation()(address)
  is: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  says: the proxy's implementation slot holds the shared token code
  for:
  - evidence-3
  - proxy_of
  - what
- id: delegate
  source: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  file: ZoraProxy.sol
  lines:
  - 53
  - 57
  has: let target := sload(0)
  says: the fallback delegatecalls the implementation it reads from slot 0, so the token's state lives in this proxy
  for:
  - evidence-3
  - what
- id: admin-slot
  storage: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  slot: '1'
  is: 0
  says: 'the proxy''s admin slot is zero: nobody can call setAdmin or setImplementation'
  for:
  - admin
  - upgradeable
- id: only-admin
  source: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  file: ZoraProxy.sol
  lines:
  - 10
  - 15
  has: admin == msg.sender
  says: the proxy's setters run only for the admin that slot 1 holds
  for:
  - admin
  - upgradeable
- id: set-impl
  source: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  file: ZoraProxy.sol
  lines:
  - 42
  - 49
  has: implementation = _implementation;
  says: setImplementation would replace the code behind the proxy; it is admin-only
  for:
  - notes
- id: eth-rac
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  is: '0'
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: eth-toy
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x58f923593182060f34a66b1dbb9ed4c5eac48a5a'
  is: '0'
  says: the copy holds no ETH at the block
  for:
  - notes
- id: name
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: name()(string)
  is: RAC
  says: the token's name is RAC
  for:
  - what
- id: symbol
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: symbol()(string)
  is: RAC
  says: the token's symbol is RAC
  for:
  - what
- id: decimals
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: decimals()(uint8)
  is: 18
  says: the token's decimals are 18
  for:
  - what
- id: supply
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: 'the token has a 1e25 base-unit supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - evidence-2
- id: permit-body
  source: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  file: BondingToken.sol
  lines:
  - 664
  - 685
  has: function permit(
  says: permit is the token's signed approval, taking the holder's v, r, s
  for:
  - notes
- id: recover
  source: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  file: BondingToken.sol
  lines:
  - 136
  - 141
  has: owner == recoveredAddress
  says: permit recovers the signer with ECDSA and requires it to equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  file: BondingToken.sol
  lines:
  - 675
  - 685
  has: _approve(owner, spender, value);
  says: after the signature check, permit sets the holder's allowance
  for:
  - notes
- id: approve-store
  source: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  file: BondingToken.sol
  lines:
  - 523
  - 540
  has: _allowances[owner][spender] = value;
  says: that allowance write is the token's ordinary approval record
  for:
  - notes
- id: approve-body
  source: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  file: BondingToken.sol
  lines:
  - 512
  - 521
  has: return _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  has: 20c13b0b
  absent: true
  says: the deployed code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: no-1271-third
  bytecode: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  has: 0b135d3f
  absent: true
  says: the deployed code holds no third known isValidSignature selector
  for:
  - notes
- id: permit-works
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xAAFf7D213AADB83297f6daB63620a0d1fD963681'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '0'
  - 28
  - '0x49a19e1eb20906e63a96fbfd25908a0bf57795c50718dbd9592063107e82c96e'
  - '0x3d04717caba840a69b78b09f6345a6af03942a5a59e949f8172b91fd67e40850'
  is: null
  says: 'a valid permit signature for a holder at the block does not revert: the signed path is live'
  for:
  - what
- id: permit-compares
  call: '0xc22b30e4cce6b78aaaadae91e44e73593929a3e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xAAFf7D213AADB83297f6daB63620a0d1fD963681'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '0'
  - 27
  - '0xf873c03351b544bee2827a3b18cf70d88ae73534e1a472a10a198ceb58d50fae'
  - '0x269508119551d229f08de71fd6369283117fd7a7a375087ac9b17c15bf5e2b9e'
  reverts_with: 'Permittable: Signature invalid'
  says: 'a signature by another key reverts: the recovered address must equal the holder named in the call'
  for:
  - what
- id: toy-impl
  call: '0x58f923593182060f34a66b1dbb9ed4c5eac48a5a'
  fn: implementation()(address)
  is: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  says: the copy resolves to the same token code
  for:
  - notes
- id: toy-symbol
  call: '0x58f923593182060f34a66b1dbb9ed4c5eac48a5a'
  fn: symbol()(string)
  is: TOY
  says: the copy is its own token, symbol TOY
  for:
  - notes
- id: toy-supply
  call: '0x58f923593182060f34a66b1dbb9ed4c5eac48a5a'
  fn: totalSupply()(uint256)
  is: '100'
  says: the copy's own supply is 100 base units
  for:
  - notes
- id: impl-own-state
  storage: '0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f'
  slot: '2'
  is: 0
  says: the implementation holds no token state of its own (its name storage is empty)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c22b30e4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RAC: ZoraProxy whose slot 0 holds the verified ZoraToken (BondingToken) code 0x1a1afc1c (removed
    earlier as an unused implementation) and whose fallback delegatecalls it, so the token state (name RAC, 1e25
    base units at 18 decimals, no ETH) lives here. permit (BondingToken.sol 664-685, _permit 92-142) recovers the
    holder with plain ecrecover and requires it to equal the owner named in the call, with no ERC-1271 selector
    in the 6,169-byte code; approve (512-521) is the direct ungated path. A live permit succeeds at the block and
    a wrong-key one reverts: a holder whose account takes real code loses only permit. The proxy''s admin slot is
    0 and its setters are admin-only, so the code cannot change: the notice has no on-chain fix. A migration notice:
    PQ-19, INFORMATIONAL (the study''s LOW re-rated), liveness. Fix: tell RAC holders that permit stops once their
    account takes real code and a direct approve call keeps working. Copy TOY 0x58f923593182060f34a66b1dbb9ed4c5eac48a5a
    runs the same implementation with its own state (symbol TOY, supply 100 base units, no ETH): it is this card''s
    copy, no row of its own. Refuter agreed on every part; no corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the proxy's slot 0 holds the ZoraToken code and its fallback delegatecalls it, permit recovers with ecrecover and requires the holder, no ERC-1271 selector exists, a live permit succeeds and a wrong-key one reverts at the block, and approve is the ungated direct path."
  claims: "6e8972c8a8adfab5d2c96070bd139b45551156a7d73edb9fe0e6cb56357ee365"
related: []
---

## What happens

The RAC token (10,000,000 supply) runs behind this proxy, which holds its state and delegates calls to a shared implementation. A holder approves a spender with an ECDSA-signed permit or a direct approve; an account that takes real code loses permit, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1a1afc1c1010af336d3b884cbf63fa2b23a02b4f#code) sets the caller's own allowance without a signature.
- [ZoraProxy](https://etherscan.io/address/0xc22b30e4cce6b78aaaadae91e44e73593929a3e9#code) holds the token's state and delegates token calls to the shared implementation.

## Reviewer notes

### Mechanism

permit (BondingToken.sol, lines 664-685) takes the holder's v, r, s with the owner named in the call and verifies them in _permit (lines 92-142): the EIP-712 digest over the deployment-time DOMAIN_SEPARATOR is recovered with ecrecover (line 136) and the recovered address must equal that owner (lines 138-141); nothing calls the owner's account. permit then writes the allowance with _approve(owner, spender, value) (line 684), the same record approve writes (line 531). approve (lines 512-521) sets the caller's own allowance without a signature. The deployed code holds no isValidSignature selector, so holders with code have no ERC-1271 path. Under EIP-8151 the recovery returns nothing for an account with real code (an EIP-7702 delegation still recovers), so permit reverts 'Permittable: Signature invalid' for such a holder while approve keeps working. This address is a ZoraProxy (ZoraProxy.sol): its fallback reads the implementation from slot 0 and delegatecalls it (lines 53-57), so the token's state (name RAC, 1e25 base units, 18 decimals) lives here. The proxy's admin slot is 0 and setAdmin is itself admin-only, so the implementation cannot be changed. The other proxy on this code, TOY 0x58f923593182060f34a66b1dbb9ed4c5eac48a5a, resolves to the same implementation with its own state.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: none of the three known isValidSignature selectors is in the deployed code, and the permit source has no branch that asks the holder's account.
- Ruled out: another signed function: the source recovers a signature only inside permit's digest check; approve, transfer and transferFrom take no signature.
- Ruled out: a closed or broken signed path: a permit call with a fresh valid signature does not revert at the block, and the same call signed by another key reverts 'Permittable: Signature invalid'.
- Ruled out: an unused copy or a dead code address: the token has a 1e25 base-unit supply here (10,000,000 RAC at 18 decimals); the implementation itself holds no token state (its name storage is 0), so only the proxies hold state.
- Ruled out: the copy: TOY 0x58f923593182060f34a66b1dbb9ed4c5eac48a5a resolves to the same implementation with its own token (symbol TOY, 100 base units of supply).
- Ruled out: a fix by replacing the code: the proxy's admin slot is 0 and setAdmin is itself admin-only, so nobody can call setImplementation.
- Ruled out: a fixed gas amount for the recovery: the compiler's ecrecover call forwards all remaining gas; nothing here is re-checked later and nothing fails until a holder's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
