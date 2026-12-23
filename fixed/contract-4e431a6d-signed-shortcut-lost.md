---
id: contract-4e431a6d-signed-shortcut-lost
format: 2
title: ETH95LP holders whose accounts take real code lose permit to the router
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7#code
  copies: 2
  family: eeae2b7dba488c4c7d96c9c734d48569
  upgradeable: 'no'
value:
  usd: 24
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to approve the router with a direct approve call; permit stops
  for them.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: symbol()(string)
  is: ETH95LP
  says: the token's symbol is ETH95LP
  for:
  - what
- id: permit-fn
  selector: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: factory
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: factory()(address)
  is: '0x038740db77986dF5CC8B9ca03005D4F51D176165'
  says: the pair's factory
  for:
  - what
- id: router
  call: '0x038740db77986df5cc8b9ca03005d4f51d176165'
  fn: router()(address)
  is: '0xdC1d947f5c63758A548E4CeFb6C53551913Ec642'
  says: the factory names the router that permit and approve accept as spender
  for:
  - what
- id: permit-ok
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  data: '0xd505accf000000000000000000000000ae72a48c1a36bd18af168541c53037965d26e4a8000000000000000000000000dc1d947f5c63758a548e4cefb6c53551913ec6420000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b9b6b8f7aca2c8ab5aef88666e3264cfde12256cac4dca8909770a15550e02cb407795dd51f870dfc66b53ffd8b4315b2e40a63d9b41aec2005310fe3ca8e4250'
  is: 0x
  says: a permit to the router signed with ECDSA by the owner's own key (a fresh test key) succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-wrong-owner
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000dc1d947f5c63758a548e4cefb6c53551913ec6420000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b9b6b8f7aca2c8ab5aef88666e3264cfde12256cac4dca8909770a15550e02cb407795dd51f870dfc66b53ffd8b4315b2e40a63d9b41aec2005310fe3ca8e4250'
  reverts_with: 'ETH95: INVALID_SIGNATURE'
  says: 'the same signature for another owner is refused: the recovered address must be the owner'
  for:
  - evidence-1
  - justification
  - what
- id: permit-nonrouter
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ETH95Pair: FORBIDDEN'
  says: permit refuses any spender other than the router
  for:
  - what
- id: invalid-sig
  bytecode: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  has: 45544839353a20494e56414c49445f5349474e4154555245
  says: the code holds the invalid-signature revert of permit
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-router
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: approve(address,uint256)(bool)
  args:
  - '0xdC1d947f5c63758A548E4CeFb6C53551913Ec642'
  - 5
  from: '0x2222222222222222222222222222222222222222'
  is: true
  says: any holder can approve the router by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-other
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: 'ETH95Pair: FORBIDDEN'
  says: approve, like permit, accepts only the router as spender
  for:
  - evidence-2
  - what
- id: supply
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: totalSupply()(uint256)
  is: 1000
  says: the token's supply is 1,000 base units
  for:
  - what
- id: zero-balance
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the zero address holds the whole supply
  for:
  - what
- id: mint-anyone
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'ETH95Pair: FORBIDDEN'
  says: only the router can mint
  for:
  - notes
- id: mint-router
  call: '0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0xdC1d947f5c63758A548E4CeFb6C53551913Ec642'
  reverts_with: INSUFFICIENT_LIQUIDITY_MINTED
  says: the router passes the mint gate and fails only for lack of deposited liquidity
  for:
  - notes
- id: router-no-permit
  bytecode: '0xdc1d947f5c63758a548e4cefb6c53551913ec642'
  has: d505accf
  absent: true
  says: the router's code never calls permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e431a6d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETH95LP pool token, unverified: permit recovers with ecrecover, no ERC-1271; approve to the router
    stays direct. LOW to INFORMATIONAL signed-shortcut notice (PQ-19), candidate (bytecode); dormant, all supply
    at the zero address. Refuter agrees; verify_card accepted. Refuter noted the old row''s one transaction on 2026-09-04
    against the card''s activity; not resolved. Copy 0x799a06fb is its own row.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires the holder, no ERC-1271 (permit-ok, permit-wrong-owner, no-1271); direct approve to the router works (approve-router); supply all at zero address"
  claims: "6be30c80ac9553a5f1b70069859dd25a598d296d60903ab0888d4939b8b28253"
related: []
---

## What happens

The ETH95LP pool token lets a holder approve its router by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Today no account holds any: all 1,000 tokens sit at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7#code) recovers the signer with ECDSA and requires the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x4e431a6d96b7c3e251f1cd2944867f86721b8bc7#code) sets the router's allowance by a direct call, without a signature.

## Reviewer notes

### Mechanism

The code is unverified; this is read from the bytecode and from calls at the block. permit (selector 0xd505accf) checks the deadline, then asks the factory in slot 1 (0x038740db…) for router() and reverts 'ETH95Pair: FORBIDDEN' unless the spender is that router (0xdc1d947f…). It builds the EIP-712 digest with the standard permit typehash, recovers the signer through the precompile with all remaining gas, and reverts 'ETH95: INVALID_SIGNATURE' unless the recovered address is non-zero and equals the owner argument. A signature made with a fresh key for its own address passes at the block; the same signature with another owner reverts. approve likewise accepts only the router as spender, from any caller. Transfers, mint and burn revert FORBIDDEN for other callers; the router passes the mint gate. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits revert; a delegated account still recovers. The path is dormant: totalSupply is 1,000 and the zero address holds all of it, so no holder can sign today; the router can still mint new tokens to holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the bytecode.
- Ruled out: A fixed gas amount to the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: A signature another party holds and acts on later: permit is checked and used in the same call, so this is not a rechecked signature.
- Ruled out: The router as a caller of permit: the router's code holds no permit selector, so permit is reached only by a holder or a relayer calling the pair.
- Ruled out: A path closed for good: the router passes the mint gate (it reverts on the missing liquidity, not FORBIDDEN), so new holders can appear.
- Ruled out: The other address with this code (the factory's second pair, 0x799a06fb127dcd9464639c3efa7f3000f0eb8b86) is its own row; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
