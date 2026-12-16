---
id: contract-10e2630d-signed-shortcut-lost
format: 2
title: ChubbySwap LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  code: bytecode
  code_url: https://etherscan.io/address/0x10e2630dc0bafc93f3194012406f1bd2f21d62d2#code
  copies: 2
  family: 7e2f8490e6e9d1dda98fdea15a3c355e
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders who move their accounts to real code to approve spenders directly instead of signing permits.
evidence_level: bytecode
checks:
- id: name
  call: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: name()(string)
  is: ChubbySwap LPs
  says: the LP token's name on chain is ChubbySwap LPs
  for:
  - what
- id: token0
  call: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: 'the pair is initialized: token0 is DAI'
  for:
  - what
- id: supply
  call: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 LP tokens exist at the block
  for:
  - what
- id: sel-permit
  selector: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: recover
  bytecode: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  has: 60018286868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa158015
  says: permit calls the ecrecover precompile (address 1) with the digest, v, r and s, forwarding all remaining
    gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561276b57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127dd57
  says: permit continues only when the recovered address is non-zero and equal to the owner argument, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-caller
  bytecode: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  has: 5b60006112d633848461317b56
  says: approve passes msg.sender as the owner to the internal approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-bal
  call: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 LP tokens sit at the zero address, where the first mint locks them
  for:
  - what
- id: sel-mint
  selector: '0x10e2630dc0bafc93f3194012406f1bd2f21d62d2'
  fn: mint(address)
  says: the code has the pair's mint function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10e2630d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open; nothing is locked and holders act by approve. Unverified pair code read from bytecode, so the card stays
    a candidate; the deployer-only paths in this code are in the reviewer notes, not on the card. The only LP supply
    is the 1,000-unit minimum at the zero address, stated with totalSupply and balanceOf(0x0) checks. Reader correction
    after the refuter agreed: ''all 1,000 LP tokens'' reworded to the 1,000-unit minimum, as another refuter showed;
    the card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the named owner (bytecode checks), approve needs no signature; LP supply is only the zero-address minimum"
  claims: "27374437eb52c094c64da9f2c9f9d32f13f59ab5c1361dfaa7d1dd8183992753"
related: []
---

## What happens

This ChubbySwap LP token lets a holder approve a spender directly or by an ECDSA-signed permit. Permit needs a signature that recovers to the holder, so a holder whose account takes real code loses it. Its only LP supply is the 1,000-unit minimum locked at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x10e2630dc0bafc93f3194012406f1bd2f21d62d2#code) needs ecrecover to return the named owner, with no ERC-1271 path; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit (selector 0xd505accf) checks the deadline against the block time, builds the EIP-712 digest from the stored domain separator (slot 3), the standard Permit typehash and the owner's nonce, which it increments, and calls the ecrecover precompile with all remaining gas (offset 0x26e5). It then requires the result to be non-zero and equal to the owner argument, else reverts with Chubby: INVALID_SIGNATURE (offsets 0x2704-0x27dc), and on success calls the internal approve with that owner (0x317b). approve (0x095ea7b3) calls the same internal approve with msg.sender and no signature (0x12c9). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner while approve from the account itself, and transfer, keep working. The code is a Uniswap V2-style pair (token0, token1, getReserves, mint, burn, swap, skim, sync); name() returns ChubbySwap LPs and symbol() CHINU LPs. At the block totalSupply is 1,000, all held by the zero address (the minimum liquidity locked by the first mint), so no LP holder exists today; reserves are 49,297 and 21 base units. The pair stays initialized and keeps its mint function, so anyone who adds liquidity again holds LP tokens with this permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the final ERC-1271 selector 1626ba7e and the legacy 20c13b0b appear nowhere in the runtime code, and permit has no code-size branch between the recovery and the comparison (0x26e5-0x276b).
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas (GAS before STATICCALL at 0x26e5), and the dossier lists no replays for this code.
- Ruled out: a locked balance: approve (0x12c9) and transfer need no signature, so a holder that moves to real code keeps full control of its LP tokens.
- Ruled out: an unused implementation: the pair is not behind a proxy, and token0 is DAI at the block, so it was initialized by its factory.
- Ruled out: the other address running this code (0xbe16e5dd41ba1c2f61da6fe22c2c35b4c3d12802, the family's richest) is its own row and not described here.
- Ruled out: setting the row aside unreviewed: the address holds tokens (two, by the dossier's read) and recovered a signature in a real transaction at block 12,649,990, so it shows use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
