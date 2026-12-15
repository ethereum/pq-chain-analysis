---
id: contract-51c2341b-signed-shortcut-lost
format: 2
title: LP holders of this pair whose accounts take real code lose permit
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
  address: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  code: bytecode
  code_url: https://etherscan.io/address/0x51c2341b06aabc03e447e72a5c2201ddc6c13600#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders who move their accounts to real code to approve spenders directly instead of signing permits.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: sel-approve
  selector: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: sel-mint
  selector: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  fn: mint(address)
  says: the code has the pair's mint function
  for:
  - notes
- id: recover
  bytecode: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  has: 60018286868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa158015
  says: permit calls the ecrecover precompile (address 1) with the digest, v, r and s, forwarding all remaining
    gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  bytecode: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  has: 600073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415801561276b57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127dd57
  says: permit continues only when the recovered address is non-zero and equal to the owner argument, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  has: 4368756262793a20494e56414c49445f5349474e4154555245
  says: 'the revert reason Chubby: INVALID_SIGNATURE is in the code'
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: approve-caller
  bytecode: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  has: 5b60006112d633848461317b56
  says: approve passes msg.sender as the owner to the internal approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token0
  call: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  fn: token0()(address)
  is: '0x910985Ffa7101Bf5801DD2e91555c465EFD9AAB3'
  says: 'the pair is initialized: token0 is set'
  for:
  - what
- id: supply
  call: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 LP units exist at the block
  for:
  - what
- id: zero-bal
  call: '0x51c2341b06aabc03e447e72a5c2201ddc6c13600'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: all 1,000 LP units sit at the zero address, the minimum the first mint locks
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-51c2341b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "c9866407accd4ab81742bb2b3f927ae4c3dad77570d34ddb6d2797ee2ee27efd"
related: []
---

## What happens

This pair's LP token lets a holder approve a spender directly or by an ECDSA-signed permit. Permit needs a signature that recovers to the holder, so a holder whose account takes real code loses it. Its only LP supply is the 1,000-unit minimum locked at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x51c2341b06aabc03e447e72a5c2201ddc6c13600#code) needs ecrecover to return the named owner, with no ERC-1271 path; approve needs no signature.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. A Uniswap V2-style pair (token0, token1, getReserves, mint, burn, swap, skim, sync) with Chubby revert strings; name() and symbol() are the constants Uniswap V2 and UNI-V2. permit (0xd505accf, entry 0x090e) checks the deadline (Chubby: EXPIRED), builds the EIP-712 digest from the stored domain separator (slot 3), the standard Permit typehash and the owner's nonce (slot 4 mapping), which it increments (0x252b-0x259f), prefixes 0x1901 and calls the ecrecover precompile (address 1) forwarding all remaining gas (GAS before STATICCALL at 0x26e5). It requires the result to be non-zero and equal to the owner argument (0x2704-0x276b), else reverts Chubby: INVALID_SIGNATURE, then calls the internal approve (0x317b) with that owner. approve (0x095ea7b3, entry 0x0356) calls the same internal approve with msg.sender and no signature (0x12c9). This is the only call to the precompile: the other 13 STATICCALLs go to token or factory contracts (balanceOf, feeTo). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner while approve and transfer from the account itself keep working. At the block totalSupply is 1,000, all at the zero address, so no LP holder exists; mint stays open, so anyone who adds liquidity again holds LP tokens with this permit. initialize (0x485cc955) reverts Chubby: FORBIDDEN unless the caller is the stored factory (slot 5): a factory-only path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: neither the final selector 1626ba7e nor the legacy 20c13b0b appears in the runtime code, and nothing branches on code size between the recovery and the comparison (0x26e5-0x276b).
- Ruled out: a break with nobody migrating: the recovery forwards all remaining gas (0x26e5), and the dossier lists no replays for this code.
- Ruled out: a locked balance: approve (0x12c9) and transfer need no signature, so a holder that moves to real code keeps control of its LP tokens.
- Ruled out: an unused implementation: the address is not behind a proxy and its token0 is set at the block, so its factory initialized it.
- Ruled out: setting the row aside unreviewed: the dossier records a token held and two signature recoveries by this address (blocks 12,649,373 to 12,649,540), so it shows use; those transactions are leads only and are not cited.
- Ruled out: other copies: the dossier lists none (the family has one address).
- Ruled out: calling it Uniswap's pair: name() is the constant Uniswap V2, but its creation code is not Uniswap V2's and no getPair read was made, so the card names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
