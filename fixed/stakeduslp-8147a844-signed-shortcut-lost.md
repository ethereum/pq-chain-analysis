---
id: stakeduslp-8147a844-signed-shortcut-lost
format: 2
title: Staked USLP holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder whose account takes real code still approves by a direct
  call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8147a844c3c03b308330ef1842a6bae1400ccff3'
  name: StakedUSLP
  code: verified
  code_url: https://etherscan.io/address/0xf90c5c56d3c57b1e428a1d2c91e8eb6d8d1451bf#code
  proxy_of: '0xf90c5c56d3c57b1e428a1d2c91e8eb6d8d1451bf'
  copies: 2
  family: 050052bc7ac620fe6c5f9753a4117fb8
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit stops
  working for them.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xf90c5c56d3c57b1e428a1d2c91e8eb6d8d1451bf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - what
- id: recover
  source: '0xf90c5c56d3c57b1e428a1d2c91e8eb6d8d1451bf'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 448
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit calls the ecrecover precompile and reverts unless the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf90c5c56d3c57b1e428a1d2c91e8eb6d8d1451bf'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x8147a844c3c03b308330ef1842a6bae1400ccff3'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no Staked USLP shares exist at the block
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
- who: r-8147a844, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Staked USLP (Solady ERC20) proxy: permit accepts only the holder''s ECDSA signature (no ERC-1271,
    all gas); approve stays open. Dormant: no shares issued; owner live (nonce 870). LOW to INFORMATIONAL PQ-19.
    Refuter agrees; no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "322050322d78e66e5badfe23e41bf05688db651201b762f55142449eb9a5c6b8"
related: []
---

## What happens

The Staked USLP token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. At this block no Staked USLP has been issued.

## Evidence

- [permit](https://etherscan.io/address/0xf90c5c56d3c57b1e428a1d2c91e8eb6d8d1451bf#code) recovers the signer with ECDSA and reverts unless it equals the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for the StakedUSLP implementation, which inherits Solady's ERC20. permit (ERC20.sol lines 389-466) reverts after the deadline (line 415), rejects a Permit2 spender unless the value is the maximum, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (line 454). Under EIP-8151 the precompile returns nothing for an owner with real code, so the comparison reads the digest and fails. approve (lines 186-207) writes the allowance of msg.sender with no signature. StakedUSLP adds no pause or role check to permit or approve; its stakePaused and redeemPaused flags guard only stake and startRedeem, and both are false at the block. totalSupply is 0 and nextRequestId is 0 at the block, so nobody holds shares yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none, it compares the ecrecover result only (line 454).
- Ruled out: a rated issue: the precompile gets all gas (line 448), so no fixed gas amount; a permit is used at once by its spender and is not checked again later.
- Ruled out: a closed path: the owner 0x89c5...a26f is an account with an EIP-7702 delegation and nonce 870, and the token is not paused; the contract has issued nothing yet but staking is open.
- Ruled out: the Permit2 route: Solady fixes Permit2's allowance at the maximum, which is a separate path not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
