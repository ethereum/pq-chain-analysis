---
id: bolivarethreserve-3c5ac22e-signed-shortcut-lost
format: 2
title: BOLI holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit breaks for holders that move to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  name: BolivarEthReserve
  code: verified
  code_url: https://etherscan.io/address/0x3c5ac22e93476a90cee73d5b2903090b7b92d027#code
  copies: 2
  family: 2e6970fe1448685d84ac35912ee553b4
  upgradeable: 'no'
  admin: '0x16ea929ecde1d1bb4ca27572cd3b7f2b64cf364d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once your account takes real code.
evidence_level: source
checks:
- id: inherits
  source: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  file: src/BolivarEthReserve.sol
  line: 16
  has: contract BolivarEthReserve is ERC20, ERC20Burnable, ERC20Permit, Ownable, ReentrancyGuard
  says: the token inherits OpenZeppelin ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the holder, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-sel
  selector: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: supply
  call: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  fn: totalSupply()(uint256)
  is: '5050000000000000000000000'
  says: 5,050,000 BOLI exist at the block
  for:
  - notes
- id: no-proxy
  storage: '0x3c5ac22e93476a90cee73d5b2903090b7b92d027'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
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
- who: r-3c5ac22e1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BOLI (Bolivar ETH reserve), 5,050,000 supply: permit is ecrecover only, approve stays open: PQ-19
    INFORMATIONAL notice (re-rated from the study''s LOW). Holds /bin/bash. Refuter agreed. No correction by the
    reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ ERC20Permit permit requires ECDSA.recover == owner (ERC20Permit.sol:61-66), approve stays open (ERC20.sol:132-136); permit is unguarded and 5,050,000 BOLI exist, so it is live"
  claims: "673b76bfaf62fa9d6582a4000a22caf81d5408d91c1f39db69f504ded73f2559"
related: []
---

## What happens

The Bolivar Eth Reserve token (BOLI) lets a holder approve a spender with an ECDSA-signed permit and never asks a holder's account code. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x3c5ac22e93476a90cee73d5b2903090b7b92d027#code) recovers the signer with ECDSA and reverts unless it equals the holder.
- [approve](https://etherscan.io/address/0x3c5ac22e93476a90cee73d5b2903090b7b92d027#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

BolivarEthReserve inherits OpenZeppelin ERC20Permit (BolivarEthReserve.sol line 16). permit (ERC20Permit.sol lines 44-67) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 61, which calls the ecrecover precompile, ECDSA.sol line 142) and reverts with ERC2612InvalidSigner unless it equals owner (lines 62-63), then sets the allowance. No path asks ERC-1271. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so its permits fail. approve (ERC20.sol lines 132-136) sets the caller's allowance directly, so the same act stays open. The supply at the block is 5,050,000 BOLI, the constructor's initial mint; totalReserve and the WETH held are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for holders with code: none in the verified sources (no isValidSignature or SignatureChecker).
- Ruled out: A proxy: the EIP-1967 implementation slot is empty and the token has no upgrade function; the owner is a contract (a timelock by its code) but cannot change permit.
- Ruled out: Breaks by itself: permit forwards all gas to ECDSA.recover (no fixed gas), and no other signed path exists in BolivarEthReserve.sol.
- Ruled out: Copies: review/data/runs.tsv.gz lists one more address of the same deployer running this code; it is its own row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
