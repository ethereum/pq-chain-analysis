---
id: fintochpool-5ca281f8-fixed-signer
format: 2
title: Fintoch pool tokens lock if two of its three fixed owner keys take real code
status: confirmed
severity: INFORMATIONAL
justification: The owner keys cannot be replaced; when two stop verifying, the two-of-three quorum can never be
  met again.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  name: FintochPool
  project: fintoch
  code: verified
  code_url: https://etherscan.io/address/0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe#code
  copies: 2
  family: bcf1df9a2e850ed53487e4d326fc22be
value:
  usd: 91
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the LINK and USDT out with spendERC20 while the owner keys still sign; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: ecrecover
  source: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  file: protocol/pool/FintochPool.sol
  line: 223
  has: addrs[i] = ecrecover(message, vs[i]+27, rs[i], ss[i]);
  says: each signature is recovered with ECDSA and the recovered addresses are checked against the owner list
  for:
  - evidence-1
  - justification
  - what
- id: distinct
  source: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  file: protocol/pool/FintochPool.sol
  lines:
  - 234
  - 237
  has: if (!isOwner[addrs[i]])
  says: every recovered address must be one of the stored owners, with no repeats
  for:
  - evidence-1
  - what
- id: required-guard
  source: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  file: protocol/pool/FintochPool.sol
  line: 218
  has: require(vs.length >= required);
  says: a spend needs at least the stored required count of signatures
  for:
  - evidence-1
- id: ctor
  source: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  file: protocol/pool/FintochPool.sol
  lines:
  - 134
  - 144
  has: owners = _owners;
  says: the constructor sets the owner list and the required count, the only write to them in the file
  for:
  - evidence-1
  - justification
  - what
- id: spendout
  source: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  file: protocol/pool/FintochPool.sol
  lines:
  - 200
  - 208
  has: Erc20(erc20contract).transfer(destination, value);
  says: spendERC20 moves a token out to a destination the signatures authorize
  for:
  - action
  - whose
- id: owners
  call: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  fn: getOwners()(address[])
  is:
  - '0x0f1f06c7f5ba93908b16cee76eccae3b71941570'
  - '0xbb6c8993d98ce2c3ba19d1bb9f7e05e84dba4717'
  - '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  says: 'the stored owner list at the block: three addresses'
  for:
  - action
  - what
  - whose
- id: required
  call: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  fn: getRequired()(uint256)
  is: '2'
  says: two of the three owners must sign
  for:
  - justification
  - what
- id: spendnonce
  call: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  fn: getSpendNonce()(uint256)
  is: '8'
  says: eight signed spends have succeeded
  for:
  - what
- id: reserves
  call: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  fn: getReservesList()(address[])
  is: []
  says: the pool has never listed a reserve, so nothing was deposited through it
  for:
  - what
  - whose
- id: linkbal
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  is: '8822296632656365517'
  says: the pool holds 8.82 LINK at the block
  for:
  - action
  - what
- id: usdtbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  is: '10424084'
  says: the pool holds 10.42 USDT at the block
  for:
  - action
  - what
- id: used
  tx: '0x0b19962361c391a3ae1edd07b05c066e274826463f846a5df4c2513158a9b6d7'
  to: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  ok: true
  says: a real spendERC20 with two owner signatures succeeded at this address
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  has: 1626ba7e
  absent: true
  says: no final ERC-1271 isValidSignature selector in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - notes
- id: owner1-code
  code: '0x0f1f06c7f5ba93908b16cee76eccae3b71941570'
  is: empty
  says: the first owner's account holds no code at the block
  for:
  - notes
- id: owner2-code
  code: '0xbb6c8993d98ce2c3ba19d1bb9f7e05e84dba4717'
  is: empty
  says: the second owner's account holds no code at the block
  for:
  - notes
- id: owner3-code
  code: '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  is: empty
  says: the third owner's account holds no code at the block
  for:
  - notes
- id: owner1-nonce
  nonce: '0x0f1f06c7f5ba93908b16cee76eccae3b71941570'
  is: '0'
  says: the first owner's key has never sent a transaction
  for:
  - notes
- id: owner2-nonce
  nonce: '0xbb6c8993d98ce2c3ba19d1bb9f7e05e84dba4717'
  is: '0'
  says: the second owner's key has never sent a transaction
  for:
  - notes
- id: owner3-nonce
  nonce: '0x9d76dedfd07d6bd15c3fa1bf1f2aebfeabe6bf12'
  is: '2'
  says: the third owner's key has sent two transactions
  for:
  - notes
- id: team
  source: '0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe'
  file: protocol/pool/FintochPool.sol
  line: 31
  has: Main point of interaction with an Fintoch protocol's market
  says: the verified source names the Fintoch protocol's market
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5ca281f8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An Aave V3 pool fork (FintochPool, verified source) with a two-of-three multi-signature spend path
    added: spend/spendERC20 (the only transfers) call _validSignature, which recovers each signature with the ecrecover
    precompile (line 223), requires at least the stored required count (line 218) and gives them to _distinctOwners
    (lines 234-237), which accepts only addresses in the isOwner mapping with no repeats; the signed message binds
    the contract''s address, the token, the destination, the amount and a spend counter, so no replay. The constructor
    (lines 134-144) is the only write to the owner list, map and required count and the address is not a proxy,
    so the three keys cannot be replaced. Both ERC-1271 selectors are absent from the 21,085-byte code, so an owner
    account that takes real code recovers the zero address and its signature stops counting; one migrated key leaves
    two owners, two leave one and the quorum can never be met. At the block the three owners are codeless accounts
    (two have never sent a transaction, presumed live), required reads 2, the spend counter reads 8 with a real
    two-signature spendERC20 of USDT in October 2022 to this address, the reserve list is empty so the lending functions
    move nothing, and the pool holds 8.82 LINK and 10.42 USDT that only a signed spend can move: the signed path
    is open, nothing breaks by itself, and the card says what to do first (move the tokens out with spendERC20 while
    the keys still sign; an EIP-7702 delegation keeps working) - INFORMATIONAL under the migration-notice rubric,
    pattern corrected by the author from the row''s PQ-17 fixed-signer shape to this two-of-three form (refuter
    told to judge the card as written). The author read the whole path from verified source and read every owner''s
    code and nonce at the block. The refuter agreed after 22 checks of its own: no ERC-1271 or second path, spend/spendERC20
    the only outflows with the reserves list empty, and it confirmed the cited 2022 tx really emitted SpentERC20
    of USDT from this pool; no correction was needed. whose stays empty: the balances'' ownership is not established
    on chain by the card''s own checks. project fintoch is backed by a source check of the file''s line 31.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block, most against verified source: line 223 recovers each signature with ecrecover, lines 234-237 require every recovered address to be a stored owner with no repeats, line 218 requires at least the stored required count, and lines 134-144 show the constructor as the only write to the owner list, map and required count, so the keys cannot be replaced and the not-a-proxy header fact stands. On chain: three owners, all codeless at the block (two never sent a transaction, presumed live), required = 2, the spend counter reads 8 with a real 2022 two-signature spend tx to this address, and the pool holds 8.82 LINK and 10.42 USDT that only spend/spendERC20 can move. Both ERC-1271 selectors are absent, so a coded owner's signature recovering the zero address simply stops counting; with two keys migrated the two-of-three quorum can never be met and the tokens lock with no update path - but nothing breaks by itself, which is exactly the INFORMATIONAL migration-notice condition, and the card says what to do first (move the tokens out while the keys still sign). The path state is stated through these guards: the signed path is open at the block. project fintoch carries its own source check (line 31)."
  claims: "ab2e9692f49b83f0e700db05f9672db1bd62d5f126594beb02f8c193b3107232"
- who: "skylenet:T-01a263b9-2513-7346-b018-a851701e4933, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validSignature recovers each signature with the precompile and requires distinct stored owners (ecrecover, distinct, required-guard), the constructor is the only writer of the owner set and there is no proxy, both ERC-1271 selectors are absent in any form, and the balances, spend nonce and owner codeless accounts re-read at the block."
  claims: "ab2e9692f49b83f0e700db05f9672db1bd62d5f126594beb02f8c193b3107232"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three fixed owners lose; spendERC20 is open to any caller (FintochPool.sol:200), so an owner sends the transaction and calls two owners' wallets first so each vouches for its signature (ecrecover at :223 against isOwner set only in the constructor :134-145); tokens leave by ERC-20 transfer to any destination (:208), nothing else locks."
related: []
---

## What happens

The pool holds LINK and USDT that only three fixed owner keys can move; a spend needs two owner signatures. If two owner accounts take real code, their signatures stop counting and the tokens cannot move; a delegation keeps working. Eight signed spends have succeeded, the earliest in 2022.

## Evidence

- [_validSignature](https://etherscan.io/address/0x5ca281f8d13faf66d3b6744fd4bd02bd27c177fe#code) recovers each signature with ECDSA and requires two distinct addresses from the stored owners.
- A real [spendERC20](https://etherscan.io/tx/0x0b19962361c391a3ae1edd07b05c066e274826463f846a5df4c2513158a9b6d7) moved USDT with two owner signatures in 2022.

## Reviewer notes

### Mechanism

An Aave V3 pool (FintochPool) with a two-of-three multi-signature spend path added. spend (lines 184-192) sends ETH, spendERC20 (lines 200-210) sends any token held; both call _validSignature (lines 214-227), which recovers each signature with the ecrecover precompile, requires at least `required` signatures and gives them to _distinctOwners (lines 230-246), which accepts only addresses in the isOwner mapping, with no repeats. The signed message binds the contract's address, the token, the destination, the amount and the spend counter, which each spend increments, so a spend cannot replay. The constructor (lines 134-145) is the only code in the file that writes the owner list, the owner map and the required count, and the address is not a proxy: the keys cannot be replaced. Under the change, a signature whose recovered account holds real code recovers the zero address, which is in no owner list, so that signature stops counting; an EIP-7702 delegation still recovers. One migrated key leaves two working owners; two leave one, the quorum can never be met again, and the tokens cannot leave: the reserve list is empty (read on chain), so the lending functions move nothing, and the contract holds no ETH. At the block the three owners are accounts without code (two have never sent a transaction), the spend counter reads 8, the study's recovery table (2022-10-21 to 2022-12-13) matches two of the three stored owners, and nothing called the address in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and _distinctOwners checks only the isOwner mapping (lines 230-246).
- Ruled out: a fixed gas amount on the recovery: ecrecover is called as a normal precompile call, and the study's scan records no constant gas on it.
- Ruled out: another way tokens leave: the pool's reserve list is empty at the block, so supply, withdraw, liquidation and flash loans have nothing to move, and receive only takes.
- Ruled out: an uninitialized implementation: the constructor's owners read back from this address's own storage, and the study's scan shows no proxy pointing here.
- Ruled out: a replay: the study's family table lists none for this code.
- Ruled out: the row's second address: the study's family table lists one more copy of this code, valued at almost nothing (family $91.33 in all, this address $91.33 of it); this card covers this address only.
- Ruled out: a sender gas limit: the signed calls recover at most three signatures, and no real transaction of this address is on record failing under the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
