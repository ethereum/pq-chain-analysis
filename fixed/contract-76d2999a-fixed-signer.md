---
id: contract-76d2999a-fixed-signer
format: 2
title: ERC-1271 signatures stop for an owner of this contract that takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner moves to real code; both owners are fixed in code, only a new deployment replaces
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  label: 'deployed by 1inch: Deployer 5'
  code: bytecode
  code_url: https://etherscan.io/address/0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4#code
  copies: 2
  family: fcaa0faa3d1f2b99304b13d93d01cd4e
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Deploy a contract with new owners before either owner account moves to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sel
  selector: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  fn: isValidSignature(bytes32,bytes)
  says: the contract exposes ERC-1271 isValidSignature
  for:
  - what
- id: isv
  bytecode: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  has: 5b60006101ca6100f985858561094e565b6101f4577fffffffff00000000000000000000000000000000000000000000000000000000610216565b7f1626ba7e
  says: isValidSignature recovers the signer, runs the owner test on it, and returns the magic value only on a match
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  has: 848152600080526020600060808360015afa506000519150
  says: the hash and (v, r, s) go to the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  has: 5b60007f0000000000000000000000003e4798b0e268bb73c04e29afe0bc7fdcf37b67c173ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16148061067557507f0000000000000000000000005dd10b2c9333a8aadf3bc58a966ae4524dea011d
  says: the owner test compares an address with two constants written in the code; no storage read
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner1
  call: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  fn: owner1()(address)
  is: '0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  says: the first owner is 0x3e47…67c1
  for:
  - evidence-1
  - what
- id: owner2
  call: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  fn: owner2()(address)
  is: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  says: the second owner is 0x5dd1…011d
  for:
  - evidence-1
  - what
- id: emptyrefused
  call: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  data: '0x1626ba7eabababababababababababababababababababababababababababababababab00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature the precompile cannot recover (it returns nothing, as under EIP-8151 for a signer with real
    code) is refused
  for:
  - what
- id: rescue
  bytecode: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  has: 5b610862336105ce565b15610899576040517f5fc483c500000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b6040517f70a0823100000000000000000000000000000000000000000000000000000000815230600482015261094b90339073ff
  says: rescueFunds reverts OnlyOwner unless the caller passes the owner test, then sends the token balance to that
    caller
  for:
  - whose
- id: owner1code
  code: '0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  is: empty
  says: the first owner has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
- id: owner2code
  code: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  is: empty
  says: the second owner has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-2
- id: owner1nonce
  nonce: '0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1'
  min: 1
  says: 'the first owner has sent transactions: a live key'
  for:
  - evidence-2
- id: owner2nonce
  nonce: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  min: 1
  says: 'the second owner has sent transactions: a live key'
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-2
  - whose
- id: notproxy
  storage: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - justification
  - what
- id: noupgrade
  selector: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - justification
  - what
- id: noupgrade2
  selector: '0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-76d2999a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose ERC-1271 accepts only one of two owners fixed in the code; no proxy or
    upgrade. Moved from signer-upgrade-only to fixed-signer (PQ-17), INFORMATIONAL from MEDIUM: the owners'' direct
    calls (approve, sweep, rescueFunds) make no arbitrary call, and the only arbitrary call, resolveOrders, is restricted
    to the 1inch Fusion settlement, so no owner direct path does what a signature would (the lead''s ruling keeps
    PQ-17 here). Refuter agrees. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-1271 accepts only two constant owners; no proxy or upgrade; owners' direct calls make no arbitrary call"
  claims: "d9733dac33a50859cf2db19927eca86c673227ad2c8e55740afbccb844413c8c"
related: []
---

## What happens

The contract answers ERC-1271 requests by recovering an ECDSA signer and accepting it only if it is one of two owners fixed in its code. Once an owner's account takes real code, its signatures are refused, and no function replaces that owner.

## Evidence

- [Bytecode](https://etherscan.io/address/0x76d2999ab762d3d5f27f2f1edab2ce282d9927c4#code): isValidSignature compares the recovered address with constants 0x3e47…67c1 and 0x5dd1…011d.
- At the block both owners, [0x3e47…67c1](https://etherscan.io/address/0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1) and [0x5dd1…011d](https://etherscan.io/address/0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d), have no code; the contract holds no ETH.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) (selector 0x1626ba7e, unverified bytecode, offset 0x1ba) reads a 65-byte or 64-byte signature, rejects a high s, and calls the ecrecover precompile with all remaining gas (PUSH1 0x01, GAS, STATICCALL at offset 0xa0d). It passes the result to the owner test at offset 0x5ce, which compares it with the PUSH32 constants 0x3e4798b0e268bb73c04e29afe0bc7fdcf37b67c1 (owner1()) and 0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d (owner2()); a match returns 0x1626ba7e, otherwise 0xffffffff. The same test gates approve(address,address), rescueFunds(address) and the batch sweep (selector 0xd824d791), which send tokens to the calling owner, and resolveOrders(address,bytes,bytes), which only a fixed settlement contract 0xac32…5fdb may call and only for an owner. Both owners sit in the runtime code; the address is not a proxy, has no DELEGATECALL and no upgrade selector. Under EIP-8151 the precompile returns nothing for an owner with real code, so that owner's signatures are refused, as an eth_call with an unrecoverable signature shows today; the other owner keeps signing.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old root issue (a key only an upgrade replaces): the owners are constants in code that is not a proxy and has no upgradeTo or upgradeToAndCall selector, so only a new deployment replaces them.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the only STATICCALL on the isValidSignature path is the one to the precompile (offset 0xa0d).
- Ruled out: a fixed gas amount on the recovery: the precompile call forwards GAS (bytes 60015afa), so nothing fails with nobody migrating.
- Ruled out: a direct path: an owner's own calls to approve, rescueFunds and the sweep keep working after it moves, but they do not stand in for this contract's signature when another protocol asks it through ERC-1271.
- Ruled out: a replay or transaction showing use: the dossier lists none for this address, so no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
