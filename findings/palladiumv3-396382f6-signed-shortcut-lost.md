---
id: palladiumv3-396382f6-signed-shortcut-lost
format: 2
title: PalladiumV3 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  name: PalladiumV3
  code: verified
  code_url: https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code
  copies: 2
  family: 7bc428a7729482008aeb31ccb82ca253
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 68
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  file: PalladiumV3.sol
  lines:
  - 4909
  - 4932
  has: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s ) public virtual { if (block.timestamp > deadline) { revert ERC2612ExpiredSignature(deadline); } bytes32 structHash
    = keccak256(abi.encode(PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32 hash =
    _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value); }
  says: 'permit''s whole body: a deadline check, the digest, an ECDSA recovery, the signer check, the approval'
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  file: PalladiumV3.sol
  line: 4926
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signer-match
  source: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  file: PalladiumV3.sol
  lines:
  - 4927
  - 4929
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: the recovered address must be the holder named in the call, or permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover-lib
  source: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  file: PalladiumV3.sol
  lines:
  - 1108
  - 1112
  has: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s) internal pure returns (address) { (address
    recovered, RecoverError error, bytes32 errorArg) = tryRecover(hash, v, r, s);
  says: ECDSA.recover goes to tryRecover for these arguments
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  file: PalladiumV3.sol
  line: 1096
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile that EIP-8151 changes
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  file: PalladiumV3.sol
  lines:
  - 433
  - 435
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  fn: totalSupply()(uint256)
  is: 52643000000000000000000000
  says: the token has a supply at this address, so it is in use here
  for:
  - what
- id: symbol
  call: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  fn: symbol()(string)
  is: PLLDv3
  says: the token's symbol is PLLDv3
  for:
  - what
- id: paused
  call: '0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-396382f6, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PalladiumV3 0x396382f6, verified source read at the block: permit (ERC20Permit, lines 4909-4932)
    recovers the signer with ECDSA and reverts unless it is the holder named in the call, then sets that holder''s
    allowance; neither ERC-1271 selector is in the runtime code, and approve (lines 433-435) sets the caller''s
    own allowance with no signature. The token is in use (totalSupply 52,643,000), not paused, and permit has no
    pause check, so the path is live. PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW: a holder
    loses only the signed route by moving its own account to real code, and approve keeps working. The refuter signed
    a real permit and called approve at the block, agreed and raised no objection. The family''s second address
    is 0x54bF7547A67A6F80C8Cfe001B47C2EDA18bFB0E0 (same verified source; name test_renounce, symbol tstrnc, one
    holder that is its creator, no calls or transfers, 0 ETH at the block), a test deployment, so no copy card;
    its copies list file is missing from studies/eip-8151-impact/results/copies/ and the card''s Reviewer notes
    say so. Reopened once only to add that note; no claim changed. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires the holder named in the call while approve sets the caller's own allowance, and neither ERC-1271 selector is in the code; permit is live and accepted at the block."
  claims: "7cc21eec804bc512c1cad0f56dd15c01f9859082f8eb1381d0d457cf64bdf511"
related: []
---

## What happens

The PalladiumV3 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The token is not paused, has a supply, and permit has no pause check, so the path is live.

## Evidence

- [permit](https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code) recovers the signer with ECDSA and reverts unless it is the holder; permit never asks the holder's account.
- [approve](https://etherscan.io/address/0x396382f6048ceb0407e5b8f0b6fefeebd244c6f7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 4909-4932) builds an EIP-712 digest, recovers the signer with ECDSA.recover (line 4926), which calls the ecrecover precompile (line 1096), and reverts unless the recovered address is the holder named in the call (lines 4927-4929); it then sets that holder's allowance (line 4931). It never asks the holder's account: neither ERC-1271 selector is in the runtime code. approve (ERC20, lines 433-435) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so a holder with real code cannot use permit and can still approve; an EIP-7702 delegation still recovers. The token is in use (totalSupply 52,643,000 at the block) and not paused, and permit has no pause check, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector is in the runtime code, and permit calls ECDSA.recover directly (lines 4909-4932).
- Ruled out: a pause, window or cap that stops the signed path: permit's whole body (lines 4909-4932) has no pause check, only the deadline the signer gives and the signer match; the token is not paused and its supply is 52,643,000.
- Ruled out: another signed function left out of this card: ecrecover appears once in the source, inside ECDSA.recover, and ECDSA.recover is called only by permit (line 4926).
- Ruled out: a fixed gas amount given to the recovery: the call is Solidity's built-in ecrecover (line 1096), which forwards all gas, not an assembly staticcall with a gas argument.
- Ruled out: a transaction that fails on its own gas limit: the dossier lists no replay of this code, so none is cited.
- Ruled out: another address running this code: the row counts two copies, and this card's reads are this address's own; the family's copies list is missing from studies/eip-8151-impact/results/copies/ (family 7bc428a7729482008aeb31ccb82ca253), and the lead publishes it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
