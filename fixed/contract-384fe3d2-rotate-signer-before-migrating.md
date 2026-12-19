---
id: contract-384fe3d2-rotate-signer-before-migrating
format: 2
title: Bridge release key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Releases stop if the signing key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  code: bytecode
  code_url: https://etherscan.io/address/0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the bridge authority with the owner-only setter before its account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  has: 6001868285856040515f81526020016040526040516113559493929190612797565b6020604051602081039080840390855afa1580
  says: each signature is recovered with the ECDSA precompile, all gas forwarded
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  has: 5b905060025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610fbf576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610fb690612595565b60405180910390fd5b600160035f8881526020019081526020015f205f6101000a81548160ff02191690831515021790555060015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663a9059cbb33896040518363ffffffff1660e01b81526004016110449291906125b3565b
  says: the recovered address must equal storage slot 2, then the nonce is marked and the token is sent to the caller
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  has: 5b61062c61111c565b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff160361069a576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161069190611a76565b60405180910390fd5b8060025f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff16021790555050565b
  says: the setter rejects the zero address and writes storage slot 2 after an owner check
  for:
  - action
  - evidence-3
  - justification
- id: ownerchk
  bytecode: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  has: 5b61112461138a565b73ffffffffffffffffffffffffffffffffffffffff166111426106f0565b73ffffffffffffffffffffffffffffffffffffffff16146111a15761116561138a565b
  says: the owner check compares the caller with the owner in storage slot 0
  for:
  - action
  - evidence-3
  - justification
- id: owner
  storage: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  slot: 0
  is: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  says: the owner is 0xe71e46a8...
  for:
  - action
  - evidence-3
  - justification
- id: ownerlive
  nonce: '0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166'
  is: 4933
  says: the owner account has sent 4,933 transactions
  for:
  - action
- id: auth
  storage: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  slot: 2
  is: '0xbde88f2b3a224b242704bd166804e0e12c75e830'
  says: the bridge authority is 0xbde88f2b...
  for:
  - evidence-2
- id: authcode
  code: '0xbde88f2b3a224b242704bd166804e0e12c75e830'
  is: delegation
  target: '0xd7d20e03c9793bd1b63291eea0021c8cc096a915'
  says: the authority account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so a signer with real code is not asked
  for:
  - what
- id: token
  storage: '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  slot: 1
  is: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  says: the token paid out is the contract in storage slot 1
  for:
  - what
- id: pool0
  call: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  fn: balanceOf(address)(uint256)
  args:
  - '0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107'
  is: 0
  says: the contract holds none of the token
  for:
  - what
- id: supply0
  call: '0x25e434d38f4dec7af2f6f6488bae34fbc5781d47'
  fn: totalSupply()(uint256)
  is: 0
  says: the token supply is zero
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-384fe3d2, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge release key must be replaced before its account takes real code. This bridge pays wBTCPC from
    its pool to a caller when the bridge authority''s ECDSA signature approves the release. If the authority''s
    account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. At the block the
    pool and the token supply are zero. Replace the bridge authority with the owner-only setter before its account
    moves to real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This bridge pays wBTCPC from its pool to a caller when the bridge authority's ECDSA signature approves the release. If the authority's account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. At the block the pool and the token supply are zero.

## Evidence

- [Code page](https://etherscan.io/address/0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107#code): the code is unverified; its release function recovers the signature and compares it with the stored authority.
- The authority [0xbde88f…](https://etherscan.io/address/0xbde88f2b3a224b242704bd166804e0e12c75e830) holds an EIP-7702 delegation, not real code, at the block.
- The [owner](https://etherscan.io/address/0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166) is the only caller of the setter that replaces the authority.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (heimdall decompile and disassembly). Selector 0xf91bd348 (0x28c) is the release function: it needs a positive amount, an unused nonce, enough pool balance and a caller bound to a username, then hashes chain id, caller and its arguments with the personal-sign prefix, recovers the signer from the bytes argument with the ecrecover precompile (gas forwarded) and requires it to equal storage slot 2, the bridge authority. It then marks the nonce used and transfers the token in slot 1 to the caller. Slot 2 is replaced by selector 0x6545a530 (0x624), which first runs the OpenZeppelin Ownable check against slot 0 and rejects the zero address. No ERC-1271 selector and no other recovery in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: no 0x1626ba7e or 0x20c13b0b in the code; the authority is a plain recovered address, but it holds an EIP-7702 delegation, which still recovers.
- Ruled out: key-state: slot 2 is set (0xBDe8...) and its account has a delegation, not real code; slot 0 owner 0xe71e... also has a delegation and has sent 4,933 transactions.
- Ruled out: setter: 0x6545a530 stores slot 2 behind the owner check; the owner is live, so the setter can be called.
- Ruled out: direct-path: the only token transfer to a caller is in the signed release; the owner functions are transferOwnership, renounceOwnership and the setter.
- Ruled out: breaks-by-itself: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount; no replay run.
- Ruled out: In the last 90 days two transactions called it: the owner's transferOwnership calls batched through Multicall3 (blocks 25,946,341 and 26,222,017), not a release.
- Ruled out: Owner and authority are different addresses; who holds the authority key is not shown.

### Questions

- Who holds the bridge authority key 0xBDe88F2B...? Nothing in the code or at the block shows it.
- The source is unverified: the function names are unread; a verified source would confirm the release path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
