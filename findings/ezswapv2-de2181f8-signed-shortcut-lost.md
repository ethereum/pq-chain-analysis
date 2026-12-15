---
id: ezswapv2-de2181f8-signed-shortcut-lost
format: 2
title: EZSwap V2 pair permit fails for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'The signed path dies for such holders, but approve stays and nothing is locked: a migration notice.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  name: EZSwapV2
  project: ezswap
  code: bytecode
  code_url: https://etherscan.io/address/0xde2181f8d766d5b50775827c446f27fd5a92c0ae#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve instead of a permit once your account holds real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  is: contract
  bytes: 8905
  says: The address holds runtime code, 8,905 bytes, read at the block.
  for:
  - evidence-3
- id: permit-sel
  selector: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: The permit selector is present in the runtime code.
  for:
  - evidence-3
- id: approve-sel
  selector: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: approve(address,uint256)
  says: The approve selector is present in the runtime code.
  for:
  - evidence-3
- id: permit-str
  bytecode: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  has: 5065726d69742861646472657373206f776e65722c61646472657373207370656e6465722c75696e743235362076616c75652c75696e74323536206e6f6e63652c75696e7432353620646561646c696e6529
  says: The permit typehash string sits in the runtime code.
  for:
  - notes
- id: no-1271
  bytecode: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  has: 1626ba7e
  absent: true
  says: The ERC-1271 magic appears nowhere in the runtime code.
  for:
  - notes
- id: name
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: name()(string)
  is: EZSwap V2
  says: The pair's name is EZSwap V2.
  for:
  - name
  - project
- id: factory
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: factory()(address)
  is: '0xba0e197b8ee1bff6c0b1c208365328bbfc16dc51'
  says: The pair's factory() is 0xba0e197b8ee1bff6c0b1c208365328bbfc16dc51.
  for:
  - notes
- id: token0
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: token0()(address)
  is: '0x9e8bfe46f9af27c5ea5c9c72b86d71bb86953a0c'
  says: token0 is the EZX token contract.
  for:
  - notes
- id: token1
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: token1 is USDT.
  for:
  - notes
- id: reserves
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 74197959646096501225
  - 406222
  - 1792436003
  says: The pair holds pooled EZX and USDT reserves at the block.
  for:
  - what
  - whose
- id: supply
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: totalSupply()(uint256)
  is: 5477225575051
  says: LP tokens are outstanding, so holders exist.
  for:
  - whose
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  is: 406222
  says: The pair's USDT balance equals its USDT reserve.
  for:
  - whose
- id: ezx-balance
  call: '0x9e8bfe46f9af27c5ea5c9c72b86d71bb86953a0c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  is: 74197959646096501225
  says: The pair's EZX balance equals its EZX reserve.
  for:
  - whose
- id: ds
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x1e34fd97ea0d37b0e4f631639ebf3c2c97c3885edf53721593cfb84f0bbf975e'
  says: The permit's domain separator, read at the block.
  for:
  - notes
- id: slot3
  storage: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  slot: '0x3'
  is: '0x1e34fd97ea0d37b0e4f631639ebf3c2c97c3885edf53721593cfb84f0bbf975e'
  says: The domain separator is stored at slot 3.
  for:
  - notes
- id: nonce-map
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  fn: nonces(address)(uint256)
  args:
  - '0x4179fe0038520c4ccbdd9f849aef40a06fd46c43'
  is: 0
  says: The test signer's permit nonce at the block, used by the executed calls.
  for:
  - notes
- id: permit-ok
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  data: '0xd505accf0000000000000000000000004179fe0038520c4ccbdd9f849aef40a06fd46c43000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c80c2483b1d28df831089e22a0bc5bca813bd674b41b08dd4d8b13c5af820607e428732728cbfef1a89e0f76c20f422ae043ff712668ffecde2ccf54dabf04685'
  says: A permit with a valid signature over the standard struct succeeds at the block.
  is: 0x
  for:
  - evidence-1
  - what
- id: permit-wrong
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c80c2483b1d28df831089e22a0bc5bca813bd674b41b08dd4d8b13c5af820607e428732728cbfef1a89e0f76c20f422ae043ff712668ffecde2ccf54dabf04685'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: 'A permit naming a different owner reverts: the signature must recover the named owner.'
  for:
  - evidence-1
  - what
- id: permit-code
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  data: '0xd505accf0000000000000000000000004179fe0038520c4ccbdd9f849aef40a06fd46c43000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c80c2483b1d28df831089e22a0bc5bca813bd674b41b08dd4d8b13c5af820607e428732728cbfef1a89e0f76c20f422ae043ff712668ffecde2ccf54dabf04685'
  override:
    '0x4179fe0038520c4ccbdd9f849aef40a06fd46c43':
      code: '0x600160015500'
  says: With real code placed at the owner's account, the permit still passes at the block.
  is: 0x
  for:
  - notes
- id: approve-call
  call: '0xde2181f8d766d5b50775827c446f27fd5a92c0ae'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x4179fe0038520c4ccbdd9f849aef40a06fd46c43'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: A direct approve from the test signer succeeds at the block.
  for:
  - action
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151: the recovery returns nothing when the recovered account holds real code; a 7702 delegation still
    recovers.'
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-de2181f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — EZSwap V2 pair (unverified bytecode): permit requires the signature
    to recover the owner named in the call, so under EIP-8151 a holder whose account takes real code loses the signed
    permit path (an EIP-7702 delegation still recovers) while a direct approve still grants the allowance; the one
    recovery call sweeps all remaining gas and rejects a zero recovery before comparing, so nothing fails on activation
    day; candidate INFORMATIONAL PQ-19 migration notice with one open question (which 90-day transaction called
    the pair and did it use the permit path). No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the pair holds runtime code (8,905 bytes, unverified) with the permit (0xd505accf) and approve (0x095ea7b3) selectors present and the Permit typehash string in the code; an executed permit with a valid signature over the standard struct succeeds, naming another owner reverts UniswapV2: INVALID_SIGNATURE, and a permit with real code placed at the owner's account still passes today (the post-fork refusal comes from the precompile, per the pinned EIP-8151 ref); a direct approve succeeds; the ERC-1271 magic 0x1626ba7e is absent; the domain separator read agrees with storage slot 3; the pair is a live EZX/USDS pair (factory, token0, token1, reserves matching both balances, LP supply outstanding). PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. Unverified code kept at candidate with its one open question (which 90-day transaction called the pair, and did it use the permit path); no other card is filed for this contract."
  claims: "2cb401022553bffdc70cc03aaab77ca3e66994e609a61d6ac239b5961f27515a"
related: []
---

## What happens

LP holders can grant an allowance by signed permit; it must recover the permit's named owner. EIP-8151's precompile returns nothing for an account with real code, so that holder's permit fails; an EIP-7702 delegation still recovers. A direct approve call still grants it; nothing is locked.

## Evidence

- The permit must recover the owner the permit names; naming another owner reverts ([the pair's code page](https://etherscan.io/address/0xde2181f8d766d5b50775827c446f27fd5a92c0ae#code)).
- EIP-8151: recovery returns nothing for an account with real code; a 7702 delegation still recovers ([EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md)).
- The pair has no verified source; its runtime code holds both the permit and the approve ([the pair's code page](https://etherscan.io/address/0xde2181f8d766d5b50775827c446f27fd5a92c0ae#code)).

## Reviewer notes

### Mechanism

Callers reach the permit body through the dispatcher's 0xd505accf route. It reverts 'UniswapV2: EXPIRED' when the deadline has passed, reads the nonce from the mapping at base slot 4 (keccak(owner, 4)) and increments it, hashes the 82-byte string 'Permit(address owner,address spender,uint256 value,uint256 nonce,uint256 deadline)' copied from the code's auxdata region (offset 0x2243) as the typehash, and reads the domain separator from storage slot 3 (the executed DOMAIN_SEPARATOR call and the slot read agree). The digest is keccak(0x1901, DS, keccak(typehash, owner, spender, value, nonce, deadline)). The code STATICCALLs the precompile at 0x01 with all remaining gas and reverts 'UniswapV2: INVALID_SIGNATURE' when the recovered address is zero or differs from the owner named in the calldata; on a match it writes value into allowance[owner][spender] (nested mapping, base slot 2) and emits the standard Approval event. approve (0x095ea7b3) writes the same mapping from msg.sender with no signature. The pair has no pause, owner or admin function, and its dispatcher holds one recovery site in my reading. Its PERMIT_TYPEHASH() getter returns the EIP712Domain typehash, a quirk of this fork; the executed permit used the hashed string.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: the magic 0x1626ba7e appears nowhere in the 8,905 bytes of runtime code (no-1271).
- Ruled out: A stored signer, allowlist or admin gate beside the recovered-equals-owner comparison: the executed permit with a fresh, never-funded signer succeeds, so no storage value gates the path (permit-ok).
- Ruled out: PQ-20: the pair is LP token logic, not an account; the executed permit names an owner other than the pair and succeeds (permit-ok).
- Ruled out: PQ-18: no replay of a failing transaction exists for this pair (the dossier lists none); the recovery call forwards all remaining gas, not a fixed constant, so no gas-constant effect applies in my reading.
- Ruled out: A closed or paused path: the pair has no pause, owner or admin function, and both executed paths succeed at the block (permit-ok, approve-call).
- Ruled out: The contract itself refusing signers with code: the executed permit with real code placed at the owner's account passes at the block, so the refusal under EIP-8151 would come from the precompile, not from this contract (permit-code).

### Questions

- Which transaction called the pair in the 90 days before the block, and did it use the permit path? The dossier lists one call to the pair and no traced recovery; the explorers I checked show no transaction calling the pair directly, so it may have been an internal call through a router.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
