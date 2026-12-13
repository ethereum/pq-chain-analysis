---
id: uniswapv2pair-5a53093a-signed-shortcut-lost
format: 2
title: ForbitSwap LP permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves to real code, and approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  name: UniswapV2Pair
  project: forbitswap
  code: verified
  code_url: https://etherscan.io/address/0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; their permit signatures stop counting.
evidence_level: bytecode
checks:
- id: name
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: name()(string)
  is: ForbitSwap LP Token
  says: the token names itself ForbitSwap LP Token on chain
  for:
  - project
  - what
- id: t0
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: t1
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: token1()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the pool's second token is USDT
  for:
  - what
- id: sel-permit
  selector: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - evidence-1
  - what
- id: sig-str
  bytecode: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  has: 466f72626974537761703a20494e56414c49445f5349474e4154555245
  says: 'the code holds the revert reason ForbitSwap: INVALID_SIGNATURE'
  for:
  - evidence-1
- id: typehash
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: permit uses the standard EIP-2612 Permit typehash
  for:
  - notes
- id: ecrec
  bytecode: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  has: 90855afa1580156116d4573d6000803e3d6000fd
  says: the recovery call forwards all remaining gas (GAS STATICCALL) and reverts if the call fails
  for:
  - notes
- id: permit-ok
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  data: '0xd505accf000000000000000000000000a5d0a6d6c36fe6ffed2184e52cfe7d93f99d6917000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c855b948529e5ee4d0e0ea791b29c576c57c98f20afd2a238d9332554cc1d9a6c2a2d03051380871b1c6fc98eb46389be5aa3e69090ae9a07ad552a48a6779b9b'
  is: 0x
  says: 'a permit signed with ECDSA by the owner it names (a fresh key, deadline 2100) succeeds: the signed path
    is open'
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  data: '0xd505accf000000000000000000000000a5d0a6d6c36fe6ffed2184e52cfe7d93f99d6917000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c855b948529e5ee4d0e0ea791b29c576c57c98f20afd2a238d9332554cc1d9a6c2a2d03051380871b1c6fc98eb46389be5aa3e69090ae9a07ad552a48a6779b9b'
  reverts_with: 'ForbitSwap: INVALID_SIGNATURE'
  says: the same signature over another value does not recover to the owner and is refused
  for:
  - action
  - evidence-1
  - what
- id: approve
  call: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0xa5d0a6d6c36fe6ffed2184e52cfe7d93f99d6917'
  is: true
  says: a holder sets the same allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: no-pause
  selector: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - notes
- id: no-upgrade
  selector: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-1271
  bytecode: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  is: '61927687087291'
  says: the pool holds about 0.0000619 WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  is: '154086'
  says: the pool holds about 0.154 USDT
  for:
  - notes
- id: name-src
  source: '0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b'
  file: UniswapV2Pair.sol
  line: 310
  has: contract UniswapV2Pair is IUniswapV2Pair, UniswapV2ERC20 {
  says: the verified source names the contract UniswapV2Pair
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a53093a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL candidate: ForbitSwap LP (UniswapV2Pair, verified on Blockscout) permit
    is ECDSA only, approve remains; name added with a source check at filing, no claim changed; refuter agreed'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ForbitSwap LP permit stops working for holders whose accounts take real code: all 17 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card c"
  claims: "e324c28bc54f7acdc8cff1c877a3b00eb2dc0162008db4346a21ac44b0baf9d3"
related: []
---

## What happens

ForbitSwap's WETH/USDT pool token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. Once a holder's account takes real code, its permit signatures stop counting; an EIP-7702 delegation and approve keep working.

## Evidence

- [permit](https://etherscan.io/address/0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b#code) accepts a signature that recovers to the owner named in the call and reverts with "ForbitSwap: INVALID_SIGNATURE" otherwise.
- [approve](https://etherscan.io/address/0x5a53093a30bfbdb2c7870e7a291c8f626c128e4b#code) sets the same allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

Uniswap V2-style pair, its source verified on Blockscout as UniswapV2Pair (name ForbitSwap LP Token, token0 WETH, token1 USDT, standard permit typehash). permit(owner, spender, value, deadline, v, r, s) requires deadline >= block.timestamp, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (GAS STATICCALL), requires the result to be non-zero and equal to owner, then sets the allowance and emits Approval. Guards on the signed path: the caller-chosen deadline and the owner's nonce; there is no pause, owner or upgrade function, so the path is live and nothing can close it. A simulated permit signed by a fresh key succeeds; the same signature with another value reverts with INVALID_SIGNATURE. approve(spender, value) sets the same allowance for msg.sender with no signature. Under EIP-8151 a holder whose account has real code can no longer permit; it keeps approve, and transfer/transferFrom are unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS STATICCALL followed by a revert on failure), and the dossier lists no replay of this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the bytecode.
- Ruled out: a pause or admin that could close or reopen the path: no owner(), pause() or upgradeTo(address) selector in the code; the address is not a proxy.
- Ruled out: whose money: the pool holds about 0.0000619 WETH and 0.154 USDT, so whose is left empty; the pair's reserves belong to its LP holders, who could not be listed without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
