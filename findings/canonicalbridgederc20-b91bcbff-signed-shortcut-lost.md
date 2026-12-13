---
id: canonicalbridgederc20-b91bcbff-signed-shortcut-lost
format: 2
title: tacUSD token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the token's own permit is lost for a holder who moves to real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb91bcbff95aa6948282b997ed35b79f056ae1044'
  name: CanonicalBridgedERC20
  label: 'deployed by Tacit: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xb91bcbff95aa6948282b997ed35b79f056ae1044#code
  copies: 57
  family: 02c7ecb824dc7a864fcea37c402dd6aa
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb91bcbff95aa6948282b997ed35b79f056ae1044'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 448
  - 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit recovers the signer with the ecrecover precompile and requires it to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb91bcbff95aa6948282b997ed35b79f056ae1044'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 200
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb91bcbff95aa6948282b997ed35b79f056ae1044'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens are issued at the block
  for:
  - what
- id: mint
  source: '0xb91bcbff95aa6948282b997ed35b79f056ae1044'
  file: src/CanonicalBridgedERC20.sol
  lines:
  - 101
  - 104
  has: if (msg.sender != MINTER) revert NotMinter();
  says: only the minter can mint tokens
  for:
  - what
- id: minter
  call: '0xb91bcbff95aa6948282b997ed35b79f056ae1044'
  fn: MINTER()(address)
  args: []
  is: '0x00000000D296Cc50D450BDFC3501060a4a4EeC13'
  says: the token's minter is set at the block
  for:
  - what
- id: minter-code
  code: '0x00000000d296cc50d450bdfc3501060a4a4eec13'
  is: contract
  says: the minter is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b91bcbff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''only gasless approval is lost'' is inexact; the token fixes Permit2''s allowance
    at infinity and Permit2 accepts ERC-1271 signatures, so only the token''s own EIP-2612 permit is lost; it should
    say so, and the action may name Permit2 as the signed path that remains (the card was edited after this answer)'
- who: reader-55, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tacit''s tacUSD token (verified CanonicalBridgedERC20): permit accepts only an ecrecover result
    equal to the holder, with no ERC-1271 selector; approve stays open, and the token''s built-in Permit2 allowance
    still lets a holder with code approve through Permit2. Supply is 0 at the block. A PQ-19 migration notice, INFORMATIONAL
    (was LOW). Corrections: after the refuter''s objection, the justification says only the token''s own permit
    is lost; the dossier predated the code''s verification, so I rebuilt it and the card now carries the contract''s
    name.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only an ecrecover result equal to owner (ERC20.sol:448-454, no ERC-1271) while approve sets the caller's allowance unsigned (200-203); supply 0, MINTER a contract"
  claims: "2f4d15fc31ee5b47a335363b37146fc4eab5cf43cd4f0ae60c3096af08d26e9e"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No tokens are issued at this block; its minter, a contract, can mint.

## Evidence

- [permit](https://etherscan.io/address/0xb91bcbff95aa6948282b997ed35b79f056ae1044#code) recovers the signer with ECDSA and requires it to equal the holder; approve needs no signature.

## Reviewer notes

### Mechanism

CanonicalBridgedERC20 (symbol tacUSD, name Tacit Token) inherits Solady's ERC20. permit (ERC20.sol, lines 389-466) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454); it then sets the allowance. approve (lines 186-209) sets the caller's allowance with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for that holder while approve stays open. At the block totalSupply is 0; the immutable MINTER, a contract, alone can mint and burn (CanonicalBridgedERC20.sol lines 101-113). The token is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999; 57 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20.sol lines 389-466).
- Ruled out: a break with nobody migrating: permit forwards all gas to the precompile (line 448); no fixed gas amount.
- Ruled out: the family's replay 0x65330c65f9ef1d0bbe9212776fe033a04f32a8b71a266e031ea0efb643beae36 is not cited: the dossier does not show it reaches this address, and it fails only with code at the signer, which is the notice itself.
- Ruled out: the other 56 addresses running this code are separate rows; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
