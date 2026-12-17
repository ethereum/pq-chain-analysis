---
id: 0xbitcointoken2-b14316e6-signed-shortcut-lost
format: 2
title: 0xBitcoin2 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  name: _0xBitcoinToken2
  code: verified
  code_url: https://etherscan.io/address/0xb14316e64a3441ad56470bab5bc7f09a0ec49689#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to set any allowance they need with approve before moving their account to real code.
evidence_level: source
checks:
- id: name
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: name()(string)
  is: 0xBitcoin2
  says: the token's name is 0xBitcoin2
  for:
  - what
- id: symbol
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: symbol()(string)
  is: 0xBTC2
  says: the token's symbol is 0xBTC2
  for:
  - notes
- id: supply
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply is zero at the block
  for:
  - evidence-3
  - what
- id: inherits
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 417
  has: contract _0xBitcoinToken2 is ERC20Standard("0xBTC2","0xBitcoin2",8), EIP2612 {
  says: this contract is an ERC-20 token with the EIP-2612 permit extension
  for:
  - what
- id: permit-fn
  selector: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 628
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-calls
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 637
  has: _permit(owner, spender, value, deadline, v, r, s);
  says: permit runs the EIP-2612 check and allowance write
  for:
  - what
- id: recover
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 388
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: the recovered signer must equal the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip712
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 332
  has: return ECRecover.recover(digest, v, r, s);
  says: EIP712.recover calls ECRecover.recover with the digest
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 258
  has: address signer = ecrecover(digest, v, r, s);
  says: ECRecover.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: ecrecover-zero
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 259
  has: 'require(signer != address(0), "ECRecover: invalid signature");'
  says: the recovery reverts when ecrecover returns no address
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 392
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance
  for:
  - what
- id: approve-body
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 144
  has: return _approve(msg.sender, spender,tokens);
  says: approve passes the caller as the allowance owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sets
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 150
  has: allowed[owner][spender] = tokens;
  says: the allowance is written directly without a signature
  for:
  - evidence-2
  - what
- id: approve-call
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  is: true
  says: a direct approve call from a plain account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-valid
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 9999999999
  - 28
  - '0xbd2b012f83617b4b93a4c404bdeac44b9232e679a7898130f9387a76326cfb9c'
  - '0x4d7b067f688fc764a90f1b400b3b4c270fe391e1ce491ad4e5901bd003ac8bea'
  is: 0x
  says: a valid permit from a plain account succeeds at the block
  for:
  - what
- id: permit-wrong
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2c7536E3605D9C16a7a3D7b1898e529396a65c23'
  - '0x000000000000000000000000000000000000bEEF'
  - 2
  - 9999999999
  - 28
  - '0xbd2b012f83617b4b93a4c404bdeac44b9232e679a7898130f9387a76326cfb9c'
  - '0x4d7b067f688fc764a90f1b400b3b4c270fe391e1ce491ad4e5901bd003ac8bea'
  reverts_with: 'EIP2612: invalid signature'
  says: a permit with a changed value reverts, so the signature is checked
  for:
  - evidence-1
- id: no-1271
  bytecode: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: mint-public
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 493
  has: function mintTo(uint256 nonce, address minter) public returns (bool success) {
  says: mintTo is public with no access control
  for:
  - evidence-3
  - what
- id: mint-pow
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 499
  has: if(uint256(digest) > miningTarget) revert();
  says: mintTo requires a proof of work below the mining target
  for:
  - what
- id: mint-cap
  source: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  file: _0xBitcoinToken2.sol
  line: 511
  has: require(tokensMinted <= maxSupplyForEra);
  says: mintTo stops at the era supply cap
  for:
  - evidence-3
  - what
- id: tokens-minted
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: tokensMinted()(uint256)
  is: 1083590000000000
  says: tokensMinted is 1,083,590,000,000,000 base units
  for:
  - evidence-3
  - what
- id: era-cap
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: maxSupplyForEra()(uint256)
  is: 1575000000000000
  says: maxSupplyForEra is 1,575,000,000,000,000 base units, above tokensMinted
  for:
  - evidence-3
  - what
- id: last-reward
  call: '0xb14316e64a3441ad56470bab5bc7f09a0ec49689'
  fn: lastRewardEthBlockNumber()(uint256)
  is: 0
  says: no mining reward has been recorded at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b14316e6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0xBitcoin2 (0xBTC2, verified source): permit recovers the holder with ecrecover (reverting on a zero
    result) and requires it to equal the holder, while approve sets the caller''s own allowance directly; under
    EIP-8151 permit stops for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration
    notice, PQ-19, INFORMATIONAL: nothing is locked, the contract holds $0. At the block totalSupply is 0 but mintTo
    is public and tokensMinted is below maxSupplyForEra, so holders can still exist; neither ERC-1271 selector is
    in the code, and the contract is not a proxy. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xBitcoin2's permit recovers the holder with ecrecover and reverts on a zero result, with direct approve beside it; no ERC-1271 selector, and minting by proof of work is open."
  claims: "e656d4b76e00cf25161d6ac7c8c42db63d68dfb39ecb0a5a5ff11ef9d2f47d83"
related: []
---

## What happens

0xBitcoin2 lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. Its total supply is zero at the block, and minting by proof of work is open. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xb14316e64a3441ad56470bab5bc7f09a0ec49689#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb14316e64a3441ad56470bab5bc7f09a0ec49689#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0xb14316e64a3441ad56470bab5bc7f09a0ec49689) is zero at the block; mintTo is public and tokensMinted is below maxSupplyForEra.

## Reviewer notes

### Mechanism

permit (_0xBitcoinToken2.sol, lines 628-638) calls _permit (lines 368-393), which builds the EIP-712 digest from PERMIT_TYPEHASH, owner, spender, value, the holder's nonce and deadline and calls EIP712.recover (line 388). EIP712.recover (lines 318-333) hashes the data and calls ECRecover.recover (line 332), which calls the ecrecover precompile (line 258) and reverts when it returns no address (line 259). The recovered address must equal the owner argument (line 388), so under EIP-8151 a valid signature from an account whose address holds real code recovers nothing and permit reverts; an EIP-7702 delegation still recovers. The code never calls the owner's account: there is no ERC-1271 branch and neither selector is in the runtime code. _permit then calls _approve(owner, spender, value) (line 392). approve (lines 142-146) calls _approve(msg.sender, spender, tokens), which writes allowed[owner][spender] (line 150) with no signature. State at the block: totalSupply is 0; mintTo (lines 493-511) is public, requires a proof of work below miningTarget and tokensMinted <= maxSupplyForEra, with tokensMinted 1,083,590,000,000,000 below maxSupplyForEra 1,575,000,000,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and _permit has no call to the owner's account.
- Ruled out: another signed function left out: the only ecrecover call in the verified source is ECRecover.recover (line 258), reached from permit through EIP712.recover; mintTo checks a proof of work, not a signature.
- Ruled out: a fixed gas amount on the recovery (a rated issue beside this notice): the source calls the ecrecover builtin, which forwards all gas, and the dossier holds no replay of a transaction at this address to show a failing one.
- Ruled out: a signature another party holds and the contract checks later: permit is checked and used in the same call, so the signer is the only party involved.
- Ruled out: a closed path: totalSupply is 0 at the block, but mintTo is public and tokensMinted (1,083,590,000,000,000) is below maxSupplyForEra (1,575,000,000,000,000), so holders can still come to exist; the contract is not a proxy and has no upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
