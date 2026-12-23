---
id: unihorns-5e6fd7f1-rotate-signer-before-migrating
format: 2
title: 'Unihorns: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist cap (300) is below the 1,953 minted. If the owner raises it, a signer with real code stops the mint.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  name: Unihorns
  code: verified
  code_url: https://etherscan.io/address/0x5e6fd7f18c366df2ccb27396dddde1e046a0d545#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2b48a8b89ef26273e5e126d3589a5f44cfeb193d'
value:
  usd: 135
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerPublicKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  file: contracts/Unihorns.sol
  line: 57
  has: require(_recoverAddress(msg.sender, signature) == _signerPublicKey, "account is not whitelisted");
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  file: contracts/Unihorns.sol
  line: 104
  has: function setSignerPublicKey
  says: setSignerPublicKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6b7fd7ed53127b63c3e45c1c1d91f16e0193b11b'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  file: 'contracts/Unihorns.sol'
  line: 56
  has: 'require(totalSupply() < maxWhitelistSupply, "whitelist mint reached max supply");'
  says: 'whitelistMint needs the supply below maxWhitelistSupply before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  fn: 'totalSupply()(uint256)'
  is: '1953'
  says: '1,953 tokens exist at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-2
  call: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  fn: 'maxWhitelistSupply()(uint256)'
  is: '300'
  says: 'The whitelist cap is 300 at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  file: 'contracts/Unihorns.sol'
  line: 112
  has: 'function setMaxWhitelistSupply(uint maxWhitelistSupply_) external onlyOwner {'
  says: 'The owner can raise the whitelist cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x5e6fd7f18c366df2ccb27396dddde1e046a0d545'
  fn: 'owner()(address)'
  is: '0x2b48a8b89ef26273e5e126d3589a5f44cfeb193d'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x2b48a8b89ef26273e5e126d3589a5f44cfeb193d'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x2b48a8b89ef26273e5e126d3589a5f44cfeb193d'
  min: 35
  says: 'The account''s transaction count at the block'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: whitelistMint (Unihorns.sol:56-57) capped at 300 with 1953 minted; owner (no code) can raise cap via setMaxWhitelistSupply and swap signer"
  claims: "a0ff4ad4561b643a2702f5477432cf0a5cfb139e35978e6a86cc6fe69f8dee0f"
related: []
---

## What happens

Unihorns' whitelistMint is dormant: 1,953 tokens exist and its cap is 300. The owner can raise the cap; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x5e6fd7f18c366df2ccb27396dddde1e046a0d545#code) needs the supply below the whitelist cap, then checks an ECDSA signature against the stored signer.
- [setMaxWhitelistSupply and setSignerPublicKey](https://etherscan.io/address/0x5e6fd7f18c366df2ccb27396dddde1e046a0d545#code) raise the cap and replace the signer; only the owner can call them.
- 1,953 tokens exist and the cap is 300; the owner is [0x2b48…193d](https://etherscan.io/address/0x2b48a8b89ef26273e5e126d3589a5f44cfeb193d), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Unihorns.sol, line 55) recovers a signer on line 57 and tests it on line 57 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerPublicKey (contracts/Unihorns.sol, line 104) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply is 1,953 and whitelistMint (line 56) needs it below maxWhitelistSupply, 300. The owner, an account without code that has sent transactions, can raise the cap with setMaxWhitelistSupply (line 112); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the whitelist cap of 300 below the 1,953 minted and the owner's setMaxWhitelistSupply that reopens it; migration notice and rating stand.
