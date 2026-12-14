---
id: brandcoin-fffa3b72-signed-shortcut-lost
format: 2
title: sh token holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving to real code; approve and delegate calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfffa3b72558561c4dfb0300dab85f48d0d5f8bed'
  name: BrandCoin
  code: verified
  code_url: https://etherscan.io/address/0x5fea2136314b3441a606f61286ce2ccd8d9cc36b#code
  proxy_of: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfffa3b72558561c4dfb0300dab85f48d0d5f8bed'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005fea2136314b3441a606f61286ce2ccd8d9cc36b'
  says: the proxy's EIP-1967 implementation slot names the BrandCoin implementation
  for:
  - what
- id: name
  call: '0xfffa3b72558561c4dfb0300dab85f48d0d5f8bed'
  fn: name()(string)
  is: sh
  says: the proxy was initialized as the token sh
  for:
  - what
- id: supply
  call: '0xfffa3b72558561c4dfb0300dab85f48d0d5f8bed'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: recover-permit
  source: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit approves only when the recovered signer is the owner
  for:
  - evidence-1
  - what
  - whose
- id: recover-delegate
  source: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 177
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-signer
  source: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 184
  has: _delegate(signer, delegatee);
  says: the recovered signer's own votes are delegated
  for:
  - evidence-1
  - what
  - whose
- id: approve-body
  source: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve lets the caller approve a spender without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 158
  - 161
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  fn: approve(address,uint256)
  says: the implementation exposes approve
  for:
  - evidence-2
  - what
- id: delegate-fn
  selector: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  fn: delegate(address)
  says: the implementation exposes delegate
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x5fea2136314b3441a606f61286ce2ccd8d9cc36b'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fffa3b72, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the BrandCoin proxy (token ''sh'', verified OpenZeppelin
    implementation 0x5fea2136) accepts permit and delegateBySig only on ECDSA signatures; approve and delegate work
    directly. No supply at the block, but initialized and not paused. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a75cfa79613366830b6b2ba00f5a331e9819f081e0a4f9179256fba2cd75efa4"
related: []
---

## What happens

The sh token lets a holder approve a spender by permit, or delegate votes by signature, both checked by ECDSA alone. A holder whose account takes real code loses those; an EIP-7702 delegation keeps working, and direct approve and delegate still work. At the block the token has no supply.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x5fea2136314b3441a606f61286ce2ccd8d9cc36b#code) recover the signer with ECDSA and act for that signer only.
- [approve and delegate](https://etherscan.io/address/0x5fea2136314b3441a606f61286ce2ccd8d9cc36b#code) let the caller do the same acts directly, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot names 0x5fea2136 (BrandCoin, OpenZeppelin upgradeable ERC20 with Permit and Votes, UUPS). permit (ERC20PermitUpgradeable.sol, lines 47-70) recovers the signer with ECDSA.recover and approves only when it equals owner. delegateBySig (VotesUpgradeable.sol, lines 166-185) recovers the signer and delegates that signer's votes. approve (ERC20Upgradeable.sol, lines 143-147) and delegate (VotesUpgradeable.sol, lines 158-161) do the same acts for msg.sender with no signature. Under EIP-8151 a holder whose account has real code no longer recovers, so only the signed paths are lost. The proxy was initialized (Initializable slot 1, name sh, symbol shh) and holds no supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the implementation's code holds neither isValidSignature selector (0x1626ba7e, 0x20c13b0b).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the ecrecover builtin, which forwards all gas.
- Ruled out: the implementation used alone: its constructor disables initializers; this proxy holds the token's state (name sh, initialized) and is the address users call.
- Ruled out: a paused token: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
