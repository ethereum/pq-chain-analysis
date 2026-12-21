---
id: eurocoin-91b02ca9-signed-shortcut-lost
format: 2
title: EuroCoin permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  name: EuroCoin
  code: verified
  code_url: https://etherscan.io/address/0x91b02ca99f31953fbc1a05b94e54c456ddf5340d#code
  copies: 2
  family: b674f5058c5894f119d36e42c999b400
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: inherits
  source: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  file: contracts/EuroCoin.sol
  line: 16
  has: contract EuroCoin is ERC20Permit, IEuroCoin, ERC165 {
  says: the token inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: permit-recover
  source: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-compare
  source: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 63
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 127
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setup-guard
  source: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  file: contracts/EuroCoin.sol
  line: 72
  has: require(totalSupply() == 0 && reserve.totalSupply() == 0);
  says: the setup function runs only while the token and its reserve both have no supply
  for:
  - what
- id: permit-deployed
  selector: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: supply0
  call: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: reserve-addr
  call: '0x91b02ca99f31953fbc1a05b94e54c456ddf5340d'
  fn: reserve()(address)
  is: '0x8d92f00079909db231877a150b31d31e75cef720'
  says: the token's reserve is the contract its constructor created
  for:
  - evidence-2
  - what
- id: reserve-supply0
  call: '0x8d92f00079909db231877a150b31d31e75cef720'
  fn: totalSupply()(uint256)
  is: 0
  says: the reserve has issued no shares at the block
  for:
  - evidence-2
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
- who: r-91b02ca9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): EuroCoin''s permit checks ECDSA only against
    the owner; approve does the same directly. Dormant: the token and its reserve have no supply, and it can still
    be set up. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA and requires signer == owner (ERC20Permit.sol:61-63), approve needs no signature (ERC20.sol:127-130); supply and reserve supply read 0, so the guard at EuroCoin.sol:72 still passes"
  claims: "1f017d953fb6ba7d86d1f5bbd74f222ded379ef55dd8ddf2d9182549f0535a9c"
related: []
---

## What happens

The token lets a holder approve a spender by a permit signed with ECDSA or by calling approve directly. A holder whose account takes real code loses the permit but keeps approve; an EIP-7702 delegation keeps working. At the block no tokens exist, and the contract can still be set up.

## Evidence

- [permit](https://etherscan.io/address/0x91b02ca99f31953fbc1a05b94e54c456ddf5340d#code) accepts a signature only if ECDSA recovers the owner; approve takes no signature.
- [The token](https://etherscan.io/address/0x91b02ca99f31953fbc1a05b94e54c456ddf5340d#readContract) has a total supply of 0 at the block, and so has its reserve.

## Reviewer notes

### Mechanism

EuroCoin inherits ERC20Permit (EuroCoin.sol line 16). permit (ERC20Permit.sol lines 44-67) checks the caller-given deadline, hashes the request with the owner's nonce, recovers the signer with ECDSA.recover (line 61, which calls ecrecover at ECDSA.sol line 148) and reverts unless it equals the owner named in the call (line 62); it then sets the allowance. approve (ERC20.sol lines 127-130) sets the caller's own allowance with no signature. Guards on the signed path: the deadline argument and the per-owner nonce; there is no pause, window or role. The setup function (EuroCoin.sol lines 71-75) can run only while the token and its reserve, created in the constructor (line 68), both have a total supply of 0 (line 72).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature call; permit compares the ECDSA result with the owner (ERC20Permit.sol lines 61-62).
- Ruled out: the reserve's own permit: the reserve is a separate address (created at EuroCoin.sol line 68) and is not this card.
- Ruled out: the implicit allowance of minters (EuroCoin.sol lines 110-119): it takes no signature and is not on the permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
