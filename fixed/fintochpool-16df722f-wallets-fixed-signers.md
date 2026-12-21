---
id: fintochpool-16df722f-wallets-fixed-signers
format: 2
title: Fintoch pool wallet locks if two of its three fixed owners take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; the owner list cannot be changed, so they
  must not.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  name: FintochPool
  code: verified
  code_url: https://etherscan.io/address/0x16df722fa66d84b646d7481737127ef5cad3fa3c#code
  copies: 4
  family: 9c300adf58f32aa5526b47c5e2d978ba
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep at least two of the three owner accounts free of real code, or move out what the wallet holds before
  they migrate.
evidence_level: source
checks:
- id: ecdsa
  source: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  file: protocol/pool/FintochPool.sol
  line: 217
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  file: protocol/pool/FintochPool.sol
  line: 229
  has: if (!isOwner[addrs[i]]) {
  says: every recovered address must be an owner
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  file: protocol/pool/FintochPool.sol
  line: 212
  has: require(vs.length >= required);
  says: at least `required` signatures are needed
  for:
  - what
- id: spenderc20
  source: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 199
  - 202
  has: IERC20(erc20contract).transfer(destination, value);
  says: spendERC20 transfers tokens after the signatures pass
  for:
  - what
- id: ctor
  source: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  file: protocol/pool/FintochPool.sol
  lines:
  - 128
  - 138
  has: owners = _owners;
  says: the owner list and threshold are written in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owners
  call: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  fn: getOwners()(address[])
  is:
  - '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  - '0xbb6c8993d98ce2c3ba19d1bb9f7e05e84dba4717'
  - '0x0f1f06c7f5ba93908b16cee76eccae3b71941570'
  says: three owners at the block
  for:
  - action
  - what
- id: threshold
  call: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  fn: getRequired()(uint256)
  is: 2
  says: two signatures are required
  for:
  - action
  - what
- id: provider
  call: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  fn: ADDRESSES_PROVIDER()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the addresses provider is unset, so admin functions cannot find an ACL manager
  for:
  - what
- id: rescue
  call: '0x16df722fa66d84b646d7481737127ef5cad3fa3c'
  fn: rescueTokens(address,address,uint256)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  - '1'
  from: '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  reverts: true
  says: the admin rescue path reverts at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16df722f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FintochPool (verified): its wallet pays out only when 2 of 3 owners sign with ECDSA, and the owners
    are written only in the constructor with no function to replace them, so the issue is wallets-fixed-signers,
    not rotate-signer: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW; impact funds-locked,
    since rescueTokens reverts (no addresses provider set). All three owners have no code; it holds 0.5 USDT. The
    refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spend/spendERC20 need 2 of 3 ecrecover'd owners; isOwner/owners/required are written only in the constructor (FintochPool.sol:128-138); rescueTokens reverts with ADDRESSES_PROVIDER zero"
  claims: "00d2484b290756081d8e1f99c8950cc820b9a4f262db0fce18a972d4203bd5bc"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose what the wallet holds and send the transaction themselves: spend and spendERC20 (protocol/pool/FintochPool.sol:178-204) are open to any caller and check only that the recovered addresses are distinct owners (lines 208-240), so each migrated owner's wallet vouches for its signature in the transaction an owner sends. Nothing else locks: spend's 2,300-gas transfer (line 184) goes to a destination the owners choose and sign, and rescueTokens is the pool admin's path (lines 885-891)."
related: []
---

## What happens

This contract releases its ETH and tokens only when two of its three owners sign with ECDSA. The owners are set at deployment and no function replaces them. If two owners move their accounts to real code, nothing can move the funds; an EIP-7702 delegation keeps working.

## Evidence

- [_validSignature](https://etherscan.io/address/0x16df722fa66d84b646d7481737127ef5cad3fa3c#code) recovers each signature with ecrecover and accepts only addresses in the owner list set by the constructor.

## Reviewer notes

### Mechanism

spend (lines 178-188) and spendERC20 (lines 194-204) call _validSignature (lines 208-221): it requires at least `required` signatures, recovers each with ecrecover over a prefixed hash of this address, the token, the destination, the value and spendNonce, and _distinctOwners (lines 224-240) requires every recovered address to be a distinct entry of isOwner. isOwner, owners and required are written only in the constructor (lines 128-138); no other function writes them. At the block the owners are three (getOwners) and required is 2. The other way out of the contract, rescueTokens, is onlyPoolAdmin and asks ADDRESSES_PROVIDER for the ACL manager; ADDRESSES_PROVIDER is the zero address (immutable), so the call reverts. getReservesList is empty, so the pool functions hold nothing here.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: _validSignature and _distinctOwners have none (lines 208-240).
- Ruled out: a setter for the owners or the threshold (the row's old root issue, a key that can be rotated): none; isOwner, owners and required are written only in the constructor.
- Ruled out: rescueTokens as a second exit: it reverts at the block because ADDRESSES_PROVIDER is the zero address.
- Ruled out: a proxy in front of it: the tool reads no proxy and the owners live in this address's own storage.
- Ruled out: spendNonce is 0: no spend has ever succeeded here; the spendERC20 call of tx 0x4a709ddc1e36c8f26a527e72bc1b53adcc0be0b923f1f5f6d284893811d45b66 (block 15,766,339) failed; its cause was not established without a trace.
- Ruled out: the three owner accounts have no code and nonces 2, 0 and 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
