---
id: mintableburnableerc20-v2-8415371e-signed-shortcut-lost
format: 2
title: haEUR permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose permit only; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8415371e36bee02b99059c30049f4bbfe8e55785'
  name: MintableBurnableERC20_v2
  code: verified
  code_url: https://etherscan.io/address/0x42de1654a77f57395dcfdcda6790583965697219#code
  proxy_of: '0x42de1654a77f57395dcfdcda6790583965697219'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9babfc1a1952a6ed2cac1922bffe80c0506364a2'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell haEUR holders to approve spenders by a direct call once their accounts take real code; permit then
  fails.
evidence_level: source
checks:
- id: permit-recover
  source: '0x42de1654a77f57395dcfdcda6790583965697219'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x42de1654a77f57395dcfdcda6790583965697219'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address is the token owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x42de1654a77f57395dcfdcda6790583965697219'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: name
  call: '0x8415371e36bee02b99059c30049f4bbfe8e55785'
  fn: name()(string)
  args: []
  is: Harbor anchored EUR
  says: the proxy is initialized as the Harbor anchored EUR token
  for:
  - what
- id: supply
  call: '0x8415371e36bee02b99059c30049f4bbfe8e55785'
  fn: totalSupply()(uint256)
  args: []
  is: '2559360261103112209'
  says: 'the token has holders: its supply is about 2.56 haEUR at the block'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8415371e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: haEUR proxy (Harbor): permit checks the holder only with ECDSA.recover, no ERC-1271 selector
    in the implementation; approve stays open. LOW to INFORMATIONAL: a migration notice for holders. Project left
    empty, since no check names the team''s slug. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless the result equals the owner, approve needs no signature, and the token name is read on chain. INFORMATIONAL fits a holder-side migration notice with a direct path open."
  claims: "908357e4dee0dcb10c4feb08463275d63c83b9e132194d7fe5ab3484e5bfac35"
related: []
---

## What happens

The Harbor anchored EUR token (haEUR) lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The same holder still approves by calling approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x42de1654a77f57395dcfdcda6790583965697219#code) recovers the signer with ECDSA and reverts unless it equals the token owner.
- [approve](https://etherscan.io/address/0x42de1654a77f57395dcfdcda6790583965697219#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 UUPS proxy for MintableBurnableERC20_v2, initialized as Harbor anchored EUR (haEUR) with a supply of about 2.56 tokens at the block. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash, calls ECDSA.recover (the ecrecover precompile) and reverts with ERC2612InvalidSigner unless the recovered address equals owner; then _approve. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such a holder. approve (ERC20Upgradeable, lines 143-147) sets the allowance of msg.sender directly, so nothing is locked.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: the token's sources contain no isValidSignature call; permit compares the recovered address only (lines 64-67).
- Ruled out: a fixed gas amount: permit uses OpenZeppelin ECDSA, which calls the precompile with all available gas.
- Ruled out: an unused address: name() and totalSupply() answer through the proxy at the block, so it is initialized and in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
