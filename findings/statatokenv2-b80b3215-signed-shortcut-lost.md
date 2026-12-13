---
id: statatokenv2-b80b3215-signed-shortcut-lost
format: 2
title: waEthUSDS permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder with real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb80b3215ea8183a064073f9892eb64236160a4df'
  name: StataTokenV2
  project: aave
  label: 'Aave: waEthUSDS Token'
  code: verified
  code_url: https://etherscan.io/address/0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1#code
  proxy_of: '0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1'
  copies: 19
  family: 6ecec4a01e072d37997c2d798ff11836
  upgradeable: 'yes'
  admin: '0xd3cf979e676265e4f6379749dece4708b9a22476'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; their permit signatures stop counting.
evidence_level: source
checks:
- id: permit
  source: '0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1'
  file: lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 68
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1'
  file: lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and has no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: approve
  source: '0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1'
  file: lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xb80b3215ea8183a064073f9892eb64236160a4df'
  fn: name()(string)
  is: Wrapped Aave Ethereum USDS
  says: the token names itself as Aave's wrapped USDS
  for:
  - project
  - what
- id: supply
  call: '0xb80b3215ea8183a064073f9892eb64236160a4df'
  fn: totalSupply()(uint256)
  is: 0
  says: nobody holds the token at the block
  for:
  - what
- id: notpaused
  call: '0xb80b3215ea8183a064073f9892eb64236160a4df'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: maxdeposit
  call: '0xb80b3215ea8183a064073f9892eb64236160a4df'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: 4986183866452395872921505
  says: deposits are open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b80b3215, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: waEthUSDS (Wrapped Aave Ethereum USDS, StataTokenV2 proxy to 0x487c2c53): permit recovers with ecrecover
    only and never asks ERC-1271; approve still works. Kept as an INFORMATIONAL PQ-19 migration notice; the card
    states the token is in use but empty at the block (supply 0, not paused, deposits open). Project aave rests
    on the on-chain name() call. The refuter agreed; no correction.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers with ECDSA and reverts unless signer==owner (ERC20PermitUpgradeable.sol:66-68), no ERC-1271 branch; approve sets caller's allowance with no signature (ERC20Upgradeable.sol:155)"
  claims: "2860d760a2f85da8682c6decb06cd22690dc04137c426a65208d72ced1dcfce0"
related: []
---

## What happens

This Aave wrapper of USDS lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps it working. Deposits are open, and nobody holds the token.

## Evidence

- [permit](https://etherscan.io/address/0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x487c2c53c0866f0a73ae317bd1a28f63adcd9ad1#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of StataTokenV2. permit (ERC20PermitUpgradeable.sol, lines 49-72) hashes the EIP-712 permit, calls ECDSA.recover (ECDSA.sol line 142, the ecrecover precompile with all gas) and reverts with ERC2612InvalidSigner unless the result equals owner; it then calls _approve. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol, lines 155-159) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At the block: totalSupply 0, totalAssets 0, paused() false, maxDeposit about 4.99e24.

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path: neither the permit nor ECDSA.recover asks the owner's code.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity ecrecover, which forwards all gas, and the family's replay passes under EIP-8151 alone.
- Ruled out: depositWithPermit (ERC4626StataTokenUpgradeable.sol, lines 91-120) calls permit on USDS or the aToken inside try/catch and falls back to an existing allowance; that recovery happens in those tokens, not here.
- Ruled out: the family's replay 0xedbd23a6… is not cited: its top-level call goes to 0xa5d87aab3b1818ba74875db0e69ae91588de004f, and nothing read shows it reaches this address.
- Ruled out: an unused implementation: this address is an initialized proxy (name, symbol and aToken set) with deposits open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
