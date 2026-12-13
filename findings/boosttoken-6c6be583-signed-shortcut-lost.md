---
id: boosttoken-6c6be583-signed-shortcut-lost
format: 2
title: PERP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  name: BoostToken
  code: verified
  code_url: https://etherscan.io/address/0x6c6be583c45075a5a3da03f81c2874607ac111f8#code
  copies: 2
  family: e025aa8c9a0fd36ef3951809303807ce
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  file: ../UORE/reference/unipeg-source/npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  file: ../UORE/reference/unipeg-source/npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  file: ../UORE/reference/unipeg-source/npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder, else permit reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  file: ../UORE/reference/unipeg-source/npm/solady@0.1.26/src/tokens/ERC20.sol
  lines:
  - 186
  - 203
  has: mstore(0x00, caller())
  says: approve stores the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply of 1,000,000 tokens held by its holders
  for:
  - what
  - whose
- id: name
  call: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  fn: name()(string)
  is: Uniperp
  says: the token's name is Uniperp
  for:
  - what
- id: symbol
  call: '0x6c6be583c45075a5a3da03f81c2874607ac111f8'
  fn: symbol()(string)
  is: PERP
  says: the token's symbol is PERP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c6be583, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Uniperp PERP (Solady ERC20): permit accepts only the holder''s ECDSA signature, approve stays open;
    INFORMATIONAL PQ-19. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit calls ecrecover with all gas and reverts unless the holder; approve stores the caller's allowance with no signature; no ERC-1271 selectors"
  claims: "3e04939b4b332289bdceb079c472526a943ce224dbed0e2a5148037aee12342a"
related: []
---

## What happens

The Uniperp (PERP) token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6c6be583c45075a5a3da03f81c2874607ac111f8#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x6c6be583c45075a5a3da03f81c2874607ac111f8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

BoostToken (src/token/BoostToken.sol) is a fixed-supply Solady ERC20 that only overrides name and symbol. Solady's permit (ERC20.sol, line 389) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the recovered address equals owner (line 454); then it bumps the nonce and stores the allowance (lines 459-463). approve (line 186) stores the caller's own allowance with no signature (line 203). Nothing in the code asks the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The precompile gets gas(), not a fixed amount, so no call fails with nobody migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the staticcall forwards gas() (line 448), so the higher price breaks nothing by itself.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the bytecode, and permit has no such branch.
- Ruled out: an unused address: totalSupply() is 1,000,000 PERP at the block and the dossier counts 28 transactions to it in the 90 days to the block.
- Ruled out: Permit2: the token gives Permit2 an infinite allowance by default (line 172); Permit2's own signature checks are Permit2's, not this contract's, and are not part of this card.
- Ruled out: the second address running this code is not named in the dossier; it is not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
