---
id: premiaerc20-6399c842-signed-shortcut-lost
format: 2
title: Premia token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for holders whose accounts take real code; approve by a direct call
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  name: PremiaErc20
  project: premia
  code: verified
  code_url: https://etherscan.io/address/0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 168
impact: liveness
action: Tell holders to use approve directly, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permit-fn
  source: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  file: contracts/ERC20Permit.sol
  line: 40
  has: function permit(
  says: the token has a permit function
  for:
  - what
- id: recover
  source: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  file: contracts/ERC20Permit.sol
  line: 184
  has: address signer = ecrecover(hash, v, r, s);
  says: the permit signature is recovered with ecrecover only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  file: contracts/ERC20Permit.sol
  line: 103
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  file: contracts/ERC20Permit.sol
  line: 106
  has: _approve(owner, spender, amount);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
  - whose
- id: approve
  source: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: team
  source: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  file: contracts/PremiaErc20.sol
  lines:
  - 7
  - 8
  has: The Premia token
  says: the verified source names the contract the Premia token, by Premia
  for:
  - project
- id: no-proxy
  storage: '0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6399c842, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PremiaErc20 (verified, not a proxy, no owner or setter): permit accepts only an ecrecover result
    equal to the owner, no ERC-1271; direct approve sets the same allowance. PQ-19, INFORMATIONAL (re-rated from
    LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover only (ERC20Permit.sol:184) and requires signer == owner (:103), no ERC-1271; approve (ERC20.sol:134-135) sets the same allowance directly"
  claims: "726a3dd002a7541c4ea28a9db9c080b51516ccd20eb887b2c7f2f1da845a5b71"
related: []
---

## What happens

The Premia token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit, since the recovered address must be the holder; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70#code) recovers the signer with ecrecover and requires it to equal the owner, with no other way to sign.
- [approve](https://etherscan.io/address/0x6399c842dd2be3de30bf99bc7d1bbf6fa3650e70#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 40-107) builds the EIP-712 hash, calls _recover (lines 157-188), which checks s and v and calls ecrecover (line 184), then requires the recovered address to equal owner (line 103), increments the nonce and calls _approve(owner, spender, amount) (line 106). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an account with real code, so _recover reverts on the zero address and permit fails for that holder. approve (ERC20.sol, lines 134-137) sets the caller's allowance with no signature, so the same act stays open. The token is not a proxy and holds nothing itself; the holders' allowances are what the permit sets.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit and _recover have none (ERC20Permit.sol, lines 40-107 and 157-188).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty and the tool reads the contract as not upgradeable.
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas, no fixed gas amount; the dossier lists no replays that fail under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
