---
id: pursetoken404-95987b0c-signed-shortcut-lost
format: 2
title: PURSE holders whose accounts take real code lose permit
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
  address: '0x95987b0cdc7f65d989a30b3b7132a38388c548eb'
  name: PurseToken404
  code: verified
  code_url: https://etherscan.io/address/0x3c37353efb833cf7f648e439773bdcef197cc9e8#code
  proxy_of: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x95987b0cdc7f65d989a30b3b7132a38388c548eb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  says: the proxy runs the PurseToken404 implementation
  for:
  - what
- id: permit-body
  source: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  file: contracts/InheritERC404.sol
  line: 292
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-super
  source: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  file: contracts/InheritERC404.sol
  line: 307
  has: return super.permit(owner, spender, value, deadline, v, r, s);
  says: permit passes to the OpenZeppelin ERC-2612 permit
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 71
  has: if (signer != owner) {
  says: the recovered address must be the holder before the allowance is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  file: contracts/InheritERC404.sol
  line: 218
  has: return erc20Approve(spender_, valueOrId_);
  says: approve with an amount sends it to erc20Approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-erc20
  source: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  file: contracts/InheritERC404.sol
  line: 88
  has: _approve(msg.sender, spender_, value_);
  says: erc20Approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3c37353efb833cf7f648e439773bdcef197cc9e8'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x95987b0cdc7f65d989a30b3b7132a38388c548eb'
  fn: totalSupply()(uint256)
  is: 9457925003687125808009622497
  says: the token has a nonzero supply at this address at the block
  for:
  - what
- id: symbol
  call: '0x95987b0cdc7f65d989a30b3b7132a38388c548eb'
  fn: symbol()(string)
  is: PURSE
  says: the token's symbol at this address is PURSE
  for:
  - what
- id: paused
  call: '0x95987b0cdc7f65d989a30b3b7132a38388c548eb'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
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
- who: r-95987b0c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PURSE token proxy running PurseToken404 with its own supply: permit recovers with ECDSA only
    and must match the holder, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the holder, no ERC-1271 (recover, match, no-1271); approve sets the caller's allowance (approve-body, approve-erc20); proxy runs it (impl-slot)"
  claims: "c802a058823e0a957e595a41299d6ba3142c9f674cc367a89bcb16a61f1e1957"
related: []
---

## What happens

The PURSE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x3c37353efb833cf7f648e439773bdcef197cc9e8#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x3c37353efb833cf7f648e439773bdcef197cc9e8#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot names PurseToken404. permit (InheritERC404.sol, line 292) refuses a value in the ERC-721 id range (line 303) and calls the OpenZeppelin ERC20PermitUpgradeable permit (line 307), which checks the deadline (line 58), uses the holder's nonce, recovers the signer with ECDSA.recover (line 66, which calls ecrecover with all the gas, ECDSA.sol line 142) and reverts unless the signer is the holder (line 67) before setting the allowance (line 71). approve (InheritERC404.sol, line 211) sends an amount outside the ERC-721 id range to erc20Approve (line 218), which sets the caller's own allowance with _approve (line 88). Nothing in the code calls the holder's account: neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The pause flag guards transfers (_update, ERC20PausableUpgradeable.sol line 37), not permit or approve, and is off at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit's source (InheritERC404.sol lines 292-308, ERC20PermitUpgradeable.sol lines 49-72) has no such branch, and neither isValidSignature selector is in the implementation's code.
- Ruled out: another signed function: the verified source recovers a signature only in permit, through the OpenZeppelin ECDSA library.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover as a plain Solidity call with all the gas (ECDSA.sol line 142).
- Ruled out: an unused address: totalSupply() through the proxy is nonzero at the block, and the implementation itself, which disables its initializers, is a separate row removed as not in use on its own.
- Ruled out: a paused token: paused() through the proxy reads false at the block; the pause stops transfers only, never permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
