---
id: contract-d9c45f32-signed-shortcut-lost
format: 2
title: Pool token holders lose their permit when their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses the signed path by moving its account to real code; a direct approve from the account
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  code: bytecode
  code_url: https://etherscan.io/address/0xd9c45f3224549ed7d22338d75688e32f0399d246#code
  copies: 2
  family: 5c9acb26b27d2411c3f9caa1f848a3e4
  upgradeable: 'no'
  admin: '0xa14dcc773c94021d5a0006bef8862afc84b9b647'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders whose accounts take real code to call approve directly before moving, since their permit signatures
  stop working.
evidence_level: bytecode
checks:
- id: code
  code: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  is: contract
  bytes: 18605
  says: the address runs 18,605 bytes of its own code at the block
  for:
  - evidence-1
  - what
- id: permit-selector
  selector: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - action
  - evidence-1
  - what
- id: approve-selector
  selector: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-3
  - what
- id: no-1271-final
  selector: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code either
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ec-call
  bytecode: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  has: 60809060015afa
  says: 'the code holds the ecrecover call sequence: 0x80 bytes of input to address 1 with all gas'
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xec3ECd27807ea0B64333290EFcefb352408D83ee'
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  - '2000000000'
  - '28'
  - '0x8298aa26f1f86d9ed58b0920c82bfbc1c83c87592ac78da6e522734607bae479'
  - '0x5c8f767cff1eff8f064fc5eb08b6763a62ae853d0c9bf815b2d19b288460f3cf'
  is: 0x
  says: a permit signed by the holder is accepted at the block
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  - '2000000000'
  - '28'
  - '0x8298aa26f1f86d9ed58b0920c82bfbc1c83c87592ac78da6e522734607bae479'
  - '0x5c8f767cff1eff8f064fc5eb08b6763a62ae853d0c9bf815b2d19b288460f3cf'
  reverts_with: BAL#504
  says: the same signature with another address named as the holder reverts
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '12345'
  from: '0xec3ECd27807ea0B64333290EFcefb352408D83ee'
  is: true
  says: the holder sets the same allowance by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: totalSupply()(uint256)
  is: '1000000'
  says: 1,000,000 wei of the token exist, which is 0.000000000001 at 18 decimals
  for:
  - what
- id: nonce
  call: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: nonces(address)(uint256)
  args:
  - '0xec3ECd27807ea0B64333290EFcefb352408D83ee'
  is: '0'
  says: the holder's permit nonce is 0, the nonce the accepted permit used
  for:
  - what
- id: vault
  call: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: getVault()(address)
  is: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  says: the pool answers with the Balancer Vault address
  for:
  - what
- id: registered
  call: '0xba12222222228d8ba445958a75a0704d566bf2c8'
  fn: getPool(bytes32)(address,uint8)
  args:
  - '0xd9c45f3224549ed7d22338d75688e32f0399d2460002000000000000000007cf'
  is:
  - '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  - '2'
  says: the Balancer Vault returns this address as the pool for its pool id
  for:
  - what
- id: impl-slot
  storage: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: beacon-slot
  storage: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xd9c45f3224549ed7d22338d75688e32f0399d246'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The address is an unverified Balancer pool token (name ''Own Factory ECLP USDC/USDT'', so the header
    says unnamed) whose permit recovers the signer with ecrecover and accepts it only when it equals the holder
    named in the call, reverting otherwise, with neither ERC-1271 selector in the code, while approve writes the
    same allowance for the caller. A holder whose account takes real code loses the signed approval and an EIP-7702
    delegation keeps it: a migration notice, INFORMATIONAL under PQ-19. The pool is effectively empty (1e-12 BPT
    supply, 1 wei of each underlying in the Balancer Vault) and carries an owner-only ownerTransferFrom on top of
    the usual settings. The card is bytecode evidence and stays a candidate; the refuter agreed and the filing check
    accepted it.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers the signer and requires it to equal the owner (another owner reverts BAL#504), no ERC-1271 selector is present, approve sets the same allowance, and permit reverts when address 1 returns nothing."
  claims: "488eda30219d4dcf1ca26473a404691a4f1a9f2780acab360f96b3535b46c0ac"
related: []
---

## What happens

This pool token is nearly empty: 0.000000000001 tokens exist. A permit lets a holder approve a spender when the signer it recovers is the holder named in the call. A holder whose account takes real code loses that permit; a direct approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xd9c45f3224549ed7d22338d75688e32f0399d246#code) is unverified: permit uses ecrecover and accepts it only when it is signed by the holder named in the call.
- [The code](https://etherscan.io/address/0xd9c45f3224549ed7d22338d75688e32f0399d246#code) has neither ERC-1271 selector, so an account with real code is never asked another way.
- [The code](https://etherscan.io/address/0xd9c45f3224549ed7d22338d75688e32f0399d246#code) lets the holder set the same allowance by a direct approve, which returns true at the block.

## Reviewer notes

### Mechanism

The code is unverified: 18,605 bytes, 60 selectors, one ecrecover site. Selector 0xd505accf enters permit at 0x02c6, which jumps to 0x1e75; the dispatcher holds a single jump to that target. The body reads owner (0x04), spender (0x24), value (0x44), deadline (0x64), v (0x84), r (0xa4) and s (0xc4), requires deadline >= block.timestamp, loads nonces[owner] from mapping slot 7, hashes PERMIT_TYPEHASH 0x6e71edae... (the EIP-2612 Permit typehash) over (owner, spender, value, nonce, deadline), adds the EIP-712 domain separator, stores hash, v, r, s at 0x00-0x7f and staticcalls address 1 with all gas and 0x80 bytes of input (0x1f81-0x1f87). The returned word is masked to an address and required non-zero and equal to the owner argument (0x1fd8); otherwise the call reverts with 'BAL#504'. It then writes nonces[owner] = nonce + 1 and calls _approve at 0x303d, which writes the allowance (slot 2) and logs Approval. approve(address,uint256) (0x03ca -> 0x0542) calls the same _approve with CALLER as the owner. Neither isValidSignature selector is among the dispatcher's PUSH4 values, so a signer with real code is never asked another way. The contract is a pool the Balancer Vault returns for its pool id, and it has no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is among the dispatcher's PUSH4 values, so an account with real code is never asked another way.
- Ruled out: A fixed gas amount: the permit body gives the precompile all gas (GAS STATICCALL at 0x1f87), so no call fails on activation day; the dossier's replay record holds no run of this address's transactions.
- Ruled out: A signature another party already holds and acts on: the permit is checked in the same call that writes the allowance, so it is not a voucher or a channel state.
- Ruled out: A closed or dormant path: a permit signed by the holder is accepted at block 26,438,999 and the body reads no pause flag.
- Ruled out: A missing direct path: approve from the holder's own account returns true at the block and ends in the same _approve the permit uses.
- Ruled out: An implementation used only through proxies: the address runs its own 18,605 bytes, and the Balancer Vault returns it as the pool for its pool id.
- Ruled out: A holder that already has real code: the pool's owner account carries an EIP-7702 delegation, which EIP-8151 still recovers, so the notice is for accounts that take real code.
- Ruled out: The study counts one more address with this same code; this card is this address's own and its state reads are this address's own.

### Questions

- Who runs this pool? No verified source or on-chain call names a team, so the action is addressed to whoever maintains it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
