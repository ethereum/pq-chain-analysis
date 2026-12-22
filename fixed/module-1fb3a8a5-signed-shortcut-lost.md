---
id: module-1fb3a8a5-signed-shortcut-lost
format: 2
title: MODULE holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses the signed way only by moving its account to real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  name: Module
  code: verified
  code_url: https://etherscan.io/address/0x1fb3a8a5729847c355fb45871d9afcc79e049668#code
  copies: 2
  family: 2781f248affefb65d945729db650dd56
  upgradeable: 'no'
  admin: '0x216689fe9d8338bf882a39d9ca8599cb8e7d84a1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: code
  code: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  is: contract
  bytes: 22281
  says: the address runs 22,281 bytes of contract code at the block
  for:
  - notes
- id: name
  call: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: name()(string)
  is: Module
  says: the token's name at this address is Module
  for:
  - name
  - what
- id: permit-sel
  selector: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: permit-recover
  source: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  file: src/ERCAI.sol
  line: 1861
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  file: src/ERCAI.sol
  lines:
  - 1885
  - 1889
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  file: src/ERCAI.sol
  lines:
  - 1654
  - 1666
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: a direct approve call sets an allowance and returns true at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-bad-sig
  call: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  - '99999999999'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x815e1d64'
  says: a permit whose signature does not recover to the owner reverts InvalidSigner
  for:
  - notes
- id: supply
  call: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: erc20TotalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: minted
  call: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  fn: minted()(uint256)
  is: '0'
  says: no ERC-721 tokens are minted at the block
  for:
  - what
- id: no-1271
  bytecode: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: launch-guard
  source: '0x1fb3a8a5729847c355fb45871d9afcc79e049668'
  file: src/ERCAI.sol
  line: 2412
  has: require(erc20TotalSupply() == 0, "Already launched");
  says: the owner can still issue the supply while total supply is zero
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1fb3a8a5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The MODULE token at 0x1fb3a8a5 lets a holder approve a spender with an EIP-2612 permit or a direct
    approve. permit (src/ERCAI.sol lines 1839-1895) builds the EIP-712 digest from owner, spender, value, nonce
    and deadline, recovers with the ecrecover builtin (line 1861) and reverts unless the result is non-zero and
    equals the owner named in the call (lines 1885-1886), then writes allowance[owner][spender] (line 1889); the
    source and runtime code hold no ERC-1271 selector. approve (lines 1607-1666) sets the caller''s own allowance
    and returns true here. Supply and minted count are zero at the block, so no holder exists yet, but the owner
    can still launch. A holder whose account takes real code loses only permit: PQ-19 migration notice, INFORMATIONAL.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999. The verified source's permit (src/ERCAI.sol lines 1839-1895) builds the EIP-712 digest from owner, spender, value, nonce and deadline, recovers with the ecrecover builtin (line 1861) and reverts unless the result equals the owner named in the call (lines 1885-1886), with no ERC-1271 branch in the source or either selector in the code; approve (lines 1607-1666) sets the caller's own allowance and the call returns true. Supply and minted count are zero at the block, which the card states rather than hides. A holder whose account takes real code loses only permit, so a PQ-19 migration notice at INFORMATIONAL is right, and the header facts are backed."
  claims: "03e6e6275c392f132f986b0450dfdbf9a674e65318fee55685fbc241cd9b1f11"
related: []
---

## What happens

The MODULE token lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working, and a direct approve call still works. No tokens are issued yet: supply and minted count are zero.

## Evidence

- [permit](https://etherscan.io/address/0x1fb3a8a5729847c355fb45871d9afcc79e049668#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x1fb3a8a5729847c355fb45871d9afcc79e049668#code) sets the caller's own allowance without a signature, and the call returns true here.

## Reviewer notes

### Mechanism

permit (src/ERCAI.sol lines 1839-1895) builds the EIP-712 digest from owner, spender, value, nonce and deadline, recovers the signer with the ecrecover builtin (line 1861), reverts InvalidSigner unless the recovered address is non-zero and equals the owner named in the call (lines 1885-1886), then writes allowance[owner][spender] (line 1889). It has no ERC-1271 branch, and the runtime code holds neither ERC-1271 selector. approve (lines 1607-1633) falls through to erc20Approve (lines 1654-1666), which sets allowance[msg.sender][spender] for the caller with no signature. The token has no supply and no minted tokens at the block, so no holder exists yet; the owner can still launch it, because enableTrading's guard (total supply 0, line 2412) passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit compares the recovered address with the owner named in the call (lines 1885-1886), and neither ERC-1271 selector is in the runtime code.
- Ruled out: a fixed gas amount: permit calls the ecrecover builtin directly (line 1861) and the source sets no gas value, so the recovery forwards all gas.
- Ruled out: a stored signer to rotate: the address compared with is the owner named in the permit call, not a stored key or a constant.
- Ruled out: a closed path: a permit call reaches its signature check at the block, and the owner can still issue the supply because the launch guard reads a total supply of zero.
- Ruled out: an unused implementation: no proxy points here and no upgrade slot is set, so this is a token deployment with its own name and owner.
- Ruled out: another address runs the same code (the tool counts 2); this card describes this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
