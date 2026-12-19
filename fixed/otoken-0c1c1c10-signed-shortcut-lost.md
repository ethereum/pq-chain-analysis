---
id: otoken-0c1c1c10-signed-shortcut-lost
format: 2
title: CHIP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e'
  name: OToken
  project: usd-ai
  code: verified
  code_url: https://etherscan.io/address/0xc233a56556d09ddead0a6c74b19b8403caaae010#code
  proxy_of: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  copies: 1
  upgradeable: 'yes'
  admin: '0xaa93f045b057ac64f79ae3f7d115cd3880e854d9'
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
  bytecode: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: permit-body
  source: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e'
  fn: totalSupply()(uint256)
  is: '8529391593014000000000000'
  says: the token has holders' balances at this address
  for:
  - what
  - whose
- id: symbol
  call: '0x0c1c1c109fe34733fca54b82d7b46b75cfb71f6e'
  fn: symbol()(string)
  is: CHIP
  says: the token's symbol is CHIP
  for:
  - what
- id: team
  source: '0xc233a56556d09ddead0a6c74b19b8403caaae010'
  file: src/omnichain/OToken.sol
  line: 20
  has: USD.AI Foundation
  says: the verified source names USD.AI Foundation as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0c1c1c10, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. The CHIP token proxy runs OToken 0xc233...: permit
    checks the signer with ecrecover only (ECDSA.sol line 190), with no ERC-1271 path, and pausing blocks only mint
    and burn; approve sets the caller''s allowance with no signature. Supply is 8.53e24 and it is not paused. It
    breaks only if a holder moves its own account to code, so the old LOW becomes an INFORMATIONAL migration notice.
    project usd-ai rests on the verified source''s author line. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ECDSA and reverts unless signer==holder (ERC20PermitUpgradeable.sol:64-66), no 1271 selector in bytecode, approve stays direct (ERC20Upgradeable.sol:143): PQ-19 fits."
  claims: "b6e75edbc554bc117d5a227f39d58e45054805097f4f6425ea27825820db1e29"
related: []
---

## What happens

The CHIP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc233a56556d09ddead0a6c74b19b8403caaae010#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc233a56556d09ddead0a6c74b19b8403caaae010#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is a transparent proxy whose implementation is OToken (version 1.1). permit (ERC20PermitUpgradeable.sol, lines 47-70) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover (line 64), which calls ecrecover, and reverts unless the signer equals the holder (lines 65-67) before setting the allowance. approve (ERC20Upgradeable.sol, lines 143-145) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the implementation's code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. Pause gates only mint and burn (OToken.sol, lines 114-129), and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no other function in the source recovers a signature; mint and burn are reserved to the adapter, pause and unpause to a role.
- Ruled out: an unused address: the proxy is initialized and in use: name Chip, symbol CHIP, totalSupply 8,529,391.593014 tokens (18 decimals) at the block, paused() false.
- Ruled out: a fault that breaks by itself under EIP-8151: permit forwards all gas to the recovery through ECDSA.recover; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
