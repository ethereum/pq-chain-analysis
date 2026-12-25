---
id: contract-384fe3d2-signer-key
format: 2
title: "wBTCPC bridge releases tokens on one authority's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the pool; the owner can switch the key but not the scheme."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move to a bridge that checks a post-quantum signature."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  has: "6001868285856040515f81526020016040526040516113559493929190612797565b6020604051602081039080840390855afa1580"
  says: "each signature is recovered with the ECDSA precompile, all gas forwarded"
  for:
  - evidence-1
  - what
- id: "compare"
  bytecode: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  has: "5b905060025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610fbf576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610fb690612595565b60405180910390fd5b600160035f8881526020019081526020015f205f6101000a81548160ff02191690831515021790555060015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663a9059cbb33896040518363ffffffff1660e01b81526004016110449291906125b3565b"
  says: "the recovered address must equal storage slot 2, then the nonce is marked and the token is sent to the caller"
  for:
  - evidence-1
  - what
- id: "setter"
  bytecode: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  has: "5b61062c61111c565b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff160361069a576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161069190611a76565b60405180910390fd5b8060025f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff16021790555050565b"
  says: "the setter rejects the zero address and writes storage slot 2 after an owner check"
  for:
  - evidence-2
- id: "ownerchk"
  bytecode: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  has: "5b61112461138a565b73ffffffffffffffffffffffffffffffffffffffff166111426106f0565b73ffffffffffffffffffffffffffffffffffffffff16146111a15761116561138a565b"
  says: "the owner check compares the caller with the owner in storage slot 0"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  storage: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  slot: 0
  is: "0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166"
  says: "the owner is 0xe71e46a8..."
  for:
  - evidence-2
  - justification
  - action
- id: "auth"
  storage: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  slot: 2
  is: "0xbde88f2b3a224b242704bd166804e0e12c75e830"
  says: "the bridge authority is 0xbde88f2b..."
  for:
  - what
- id: "pool0"
  call: "0x25e434d38f4dec7af2f6f6488bae34fbc5781d47"
  fn: "balanceOf(address)(uint256)"
  args: ["0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"]
  is: 0
  says: "it holds 0 - at the block"
  for:
  - what
- id: "owner-now"
  call: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  fn: "owner()(address)"
  is: "0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "pool-first"
  call: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  data: "0xf91bd3480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Insufficient bridge pool"
  says: "with the pool empty, a release reverts at the pool check before its signature is judged"
  for:
  - what
  - notes
- id: "sig-string"
  bytecode: "0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107"
  has: "496e76616c696420627269646765207369676e6174757265"
  says: "the code reverts 'Invalid bridge signature' when the recovered signer is not the authority"
  for:
  - evidence-1
  - notes
- id: "owner-live"
  nonce: "0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166"
  min: 5953
  says: "the owner key has sent 5,953 transactions"
  for:
  - justification
  - notes
- id: "authority-live"
  nonce: "0xbde88f2b3a224b242704bd166804e0e12c75e830"
  min: 23
  says: "the authority key has sent 23 transactions"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode's release recovers an eth_sign signature against the authority in slot 2; the pool is empty so releases revert until tokens are locked; the code is fixed and the owner only switches the key: MEDIUM fits."
  claims: "1476f5d462c375e5bec40d4472834ea8e9139b3f8f66b6a789c98e24a935fa75"
related:
- contract-384fe3d2-rotate-signer-before-migrating
---

## What happens

This bridge pays wBTCPC from its pool to a caller whose release one authority key has signed with ECDSA. A quantum attacker who derives that key can release whatever is in the pool. The pool is empty at the block.

## Evidence

- [Code page](https://etherscan.io/address/0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107#code): the code is unverified; its release function recovers the signature and compares it with the stored authority.
- The [owner](https://etherscan.io/address/0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166) is the only caller of the setter that replaces the authority.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode and a heimdall decompile. The release function (selector 0xf91bd348: amount, nonce, signature) refuses a used nonce and an amount above the pool ("Insufficient bridge pool", which a call with a junk signature hits first at the block), and a caller not bound to a username; it then recovers an eth_sign signature with the ecrecover precompile, reverts "Invalid bridge signature" unless the signer is the bridge authority in slot 2, marks the nonce used and transfers the token in slot 1 to the caller. Selector 0x6545a530 replaces slot 2 after the Ownable check against slot 0. Users fill the pool by locking tokens (0xe1bcbb10); it is empty, so a release reverts until someone locks tokens. The owner and the authority are keys that delegate to code under EIP-7702, with 5,953 and 23 transactions. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is only a new deployment that users move to.

### Checks

- eth_getCode at block 26,700,000: 10,256 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe71e46a8dd85bb3818fbbdaf8179da50a12d7166
- Sourcify and Etherscan for 0x384fe3d260acaf82d3e7fe1a66eba6bfc1537107: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; rewrote the mechanism from the bytecode and added the pool-guard, owner and authority checks.
