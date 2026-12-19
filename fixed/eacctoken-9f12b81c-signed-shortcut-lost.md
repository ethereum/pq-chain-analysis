---
id: eacctoken-9f12b81c-signed-shortcut-lost
format: 2
title: EACC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  name: EACCToken
  code: verified
  code_url: https://etherscan.io/address/0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8115f3dbb2df930cc07b8d910c3bb06b5b9bf573'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: inherits
  source: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  file: contracts/EACCToken.sol
  line: 16
  has: contract EACCToken is ERC20, ERC20Permit, Ownable {
  says: the token inherits ERC20 and ERC20Permit
  for:
  - what
- id: recover
  source: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: the recovered address must be the holder before the holder's allowance is set
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-fn
  selector: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: approve-fn
  selector: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  fn: approve(address,uint256)
  says: the runtime code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  source: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  fn: totalSupply()(uint256)
  is: '6969702247221419465150190000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a'
  fn: symbol()(string)
  is: EACC
  says: the token's symbol is EACC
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
- who: r-9f12b81c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EACCToken (EACC) ERC-20: OpenZeppelin permit recovers the holder''s ECDSA signature beside a
    direct approve; no ERC-1271 path; not upgradeable; supply in circulation at the block. A holder that moves to
    real code loses permit only. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: ERC20Permit.sol:44-66 confirms live ECDSA-only permit; direct approve survives under PQ-19. Pinned checks confirm deployed use and no ERC-1271; no duplicate is listed."
  claims: "b5389cdbd037a5cf7e5a4b9ffa7d388bc9a6f3cedb93e528a69350f62abf6b7a"
related: []
---

## What happens

The EACC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x9f12b81cec37bda3d5863376bd0c99da51ffcd8a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

EACCToken inherits OpenZeppelin ERC20Permit (EACCToken.sol line 16). permit (ERC20Permit.sol lines 44-67) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 61, which calls the ecrecover precompile at ECDSA.sol line 142 with all remaining gas) and reverts unless the recovered address equals the holder (line 62), then sets the allowance. approve (ERC20.sol lines 132-136) sets the caller's own allowance with no signature. Nothing in the code asks the holder's account: neither ERC-1271 selector is in the runtime code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The token is in use at the block: its supply is about 6.97 billion EACC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit has no such branch.
- Ruled out: another signed function: the only recovery in the source is ECDSA.recover, called only from permit; the token's own functions (setEACCBar, setEACCBarPercent, depositForStream, multitransfer) take no signature.
- Ruled out: an unused address: totalSupply() at the block is 6,969,702,247,221,419,465,150,190,000 base units, and the address is not a proxy.
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover, which forwards all remaining gas, so the higher price fixes no gas budget here.
- Ruled out: a key the team holds: the only key permit trusts is each holder's own; the owner (an account with no code at the block) can only set the EACCBar address and percent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
