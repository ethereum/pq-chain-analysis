---
id: token-6d2fd318-signed-shortcut-lost
format: 2
title: NXL holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x6d2fd31834b9d56a895cfd5d6357a09616a00d72#code
  copies: 2
  family: 8e0ab4a50a23e6622b383aea3e46a728
  upgradeable: 'no'
  admin: '0xc1fc64b34fa86d8fac48565e44882a32cc08eb97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - what
- id: delegatebysig-fn
  selector: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: vote-recover
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 184
  has: signer := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: delegateBySig recovers the signer with the ecrecover precompile and all the gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vote-revert
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20Votes.sol
  lines:
  - 188
  - 190
  has: expiry := iszero(returndatasize())
  says: delegateBySig reverts when the precompile returns no address
  for:
  - evidence-2
  - what
- id: vote-apply
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20Votes.sol
  line: 198
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
- id: delegate-body
  source: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  file: lib/solady/src/tokens/ERC20Votes.sol
  lines:
  - 140
  - 142
  has: _delegate(msg.sender, delegatee);
  says: delegate sets the caller's own delegate without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  fn: symbol()(string)
  is: NXL
  says: the token's symbol is NXL
  for:
  - what
- id: code-here-notes
  code: '0x6d2fd31834b9d56a895cfd5d6357a09616a00d72'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6d2fd318, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-120, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose the signed
    path, which accepts only an ECDSA signature from the named holder with no ERC-1271 path, while the direct call
    stays open. NXL (verified Solady ERC20Votes): permit and delegateBySig; supply held. Refuter agreed. Reader
    added a code check so the reviewer notes are backed; Card check ran on the final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:448,454) and delegateBySig (ERC20Votes.sol:184-198) need ecrecover, no 1271 selector; approve and delegate (ERC20.sol:186, ERC20Votes.sol:140) stay open"
  claims: "6e05f9c71f5a54b79f648cf169d90d04f4ed3d61f7aed87eb43e4d300376691f"
related: []
---

## What happens

The NXL governance token lets a holder approve a spender by an ECDSA-signed permit or a direct approve call, and delegate its votes by signature or a direct delegate call. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6d2fd31834b9d56a895cfd5d6357a09616a00d72#code) reverts unless the ecrecover precompile returns the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x6d2fd31834b9d56a895cfd5d6357a09616a00d72#code) delegates the votes of the address ecrecover returns, and reverts when it returns none.
- [approve and delegate](https://etherscan.io/address/0x6d2fd31834b9d56a895cfd5d6357a09616a00d72#code) act for the caller itself, with no signature.

## Reviewer notes

### Mechanism

Token (src/Token.sol, line 11) is a Solady ERC20Votes token with an owner. permit (lib/solady/src/tokens/ERC20.sol, line 389) builds the EIP-2612 digest, calls the ecrecover precompile with all the gas (line 448) and reverts with InvalidPermit unless the returned address equals the named holder (line 454). delegateBySig (lib/solady/src/tokens/ERC20Votes.sol, line 145) recovers the signer (line 184), reverts when the precompile returns no data or the nonce differs (lines 188-190), then delegates the signer's votes (line 198). approve (ERC20.sol, line 186) and delegate (ERC20Votes.sol, lines 140-142) act for msg.sender with no signature. No code path calls the holder's account. Under EIP-8151 the precompile returns nothing for an account with real code, so both signed functions revert for it; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code, and neither permit (ERC20.sol, lines 389-469) nor delegateBySig (ERC20Votes.sol, lines 145-199) has such a branch.
- Ruled out: a fixed gas amount for the recovery: both calls pass gas() to the precompile (ERC20.sol line 448, ERC20Votes.sol line 184).
- Ruled out: another signed function: no other file of the source calls the precompile; Token.sol and Ownable.sol have no recovery.
- Ruled out: Permit2: the token fixes Permit2's allowance at infinity (ERC20.sol, lines 125, 172, 596), so signatures made for Permit2 are checked by Permit2, not by this token; this card does not cover them.
- Ruled out: an unused address: totalSupply() at this address is 1,000,000,000,000,000,000,000,000 base units.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
