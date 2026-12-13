---
id: gcoti-af2ca40d-signed-shortcut-lost
format: 2
title: gCOTI holders whose accounts take real code lose permit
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
  address: '0xaf2ca40d3fc4459436d11b94d21fa4b8a89fb51d'
  name: GCoti
  code: verified
  code_url: https://etherscan.io/address/0x006a641635e9fbafa41bf08389b8861a342f9fc4#code
  proxy_of: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe3e75b9d3122efa0d65effbfdefe30b930bcc73e'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 56
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x006a641635e9fbafa41bf08389b8861a342f9fc4'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0xaf2ca40d3fc4459436d11b94d21fa4b8a89fb51d'
  fn: totalSupply()(uint256)
  is: '389435918032653260365796558'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0xaf2ca40d3fc4459436d11b94d21fa4b8a89fb51d'
  fn: symbol()(string)
  is: gCOTI
  says: the token's symbol is gCOTI
  for:
  - what
- id: owner-nonce
  nonce: '0xe3e75b9d3122efa0d65effbfdefe30b930bcc73e'
  is: 2166
  says: the owner key has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-af2ca40d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: gCOTI proxy runs inherited OpenZeppelin permit (ECDSA only, no ERC-1271 selector);
    approve stays open. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: inherited OZ permit by ECDSA (lines 71-72), no 1271 selector; approve open; live: only deadline and nonce guard permit"
  claims: "385093377687767efe5b36b0316bf28f1acf2c2f48590331cfa409d1e079a4a7"
related: []
---

## What happens

The gCOTI token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x006a641635e9fbafa41bf08389b8861a342f9fc4#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x006a641635e9fbafa41bf08389b8861a342f9fc4#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to GCoti, which inherits permit from ERC20PermitUpgradeable (lines 56-75) and approve from ERC20Upgradeable (lines 141-145); GCoti overrides neither (it overrides only transfer, transferFrom and _authorizeUpgrade), so these are the functions that run. permit checks the deadline, uses the holder's nonce, recovers the signer with ECDSA (line 71) and requires it to equal the holder (line 72) before setting the allowance. No pause, window or cap guards permit; the blacklist is checked only in transfer, transferFrom and mint. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. approve sets the caller's own allowance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the implementation's code, and permit has no such branch (lines 56-75).
- Ruled out: another signed function: no function in the source recovers a signature except permit.
- Ruled out: a closed or dormant path: permit has no pause or other guard besides the deadline and nonce; the path is open at the block.
- Ruled out: an unused address: totalSupply() at this address is 389,435,918,032,653,260,365,796,558 base units, and the owner key (an account without code) has sent 2,166 transactions.
- Ruled out: a fault that breaks with nobody migrating: permit forwards all gas to the recovery through the library; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
