---
id: fundtoken-37930a05-signed-shortcut-lost
format: 2
title: NOUS-B fund token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37930a05ebf7b719c58a306fcaa307892bce528d'
  name: FundToken
  code: verified
  code_url: https://etherscan.io/address/0x05a0dda87567e452993d3b7aeb1d7cc67da72907#code
  proxy_of: '0x05a0dda87567e452993d3b7aeb1d7cc67da72907'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6cb1b08b359cf1e31cf42f97ed627e11f469c551'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: symbol
  call: '0x37930a05ebf7b719c58a306fcaa307892bce528d'
  fn: symbol()(string)
  is: NOUS-B
  says: the token's symbol on chain is NOUS-B
  for:
  - what
- id: permit-call
  call: '0x37930a05ebf7b719c58a306fcaa307892bce528d'
  fn: VERSION()(string)
  is: 1.3.0
  says: the proxy runs FundToken version 1.3.0
  for:
  - what
- id: permit-approve
  source: '0x05a0dda87567e452993d3b7aeb1d7cc67da72907'
  file: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol
  lines:
  - 2483
  - 2485
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance once the signature is valid
  for:
  - what
  - whose
- id: recover
  source: '0x05a0dda87567e452993d3b7aeb1d7cc67da72907'
  file: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol
  line: 2542
  has: ECDSA.tryRecover(digest, v, r, s)
  says: the permit signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x05a0dda87567e452993d3b7aeb1d7cc67da72907'
  file: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol
  line: 2546
  has: if (recoveredSigner != signer) revert BadSignatory();
  says: permit reverts unless the recovered address is the owner; no other path is tried
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x05a0dda87567e452993d3b7aeb1d7cc67da72907'
  file: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol
  lines:
  - 3045
  - 3047
  has: _approve(owner, spender, amount);
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
  - whose
- id: supply
  call: '0x37930a05ebf7b719c58a306fcaa307892bce528d'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: mint
  source: '0x05a0dda87567e452993d3b7aeb1d7cc67da72907'
  file: protocol/token/src/fund/v1.3.0/FundTokenV1_3_0.sol
  lines:
  - 4541
  - 4545
  has: _checkOwner();
  says: mint is restricted to the owner
  for:
  - what
- id: owner
  call: '0x37930a05ebf7b719c58a306fcaa307892bce528d'
  fn: owner()(address)
  is: '0xeEcDabbCdb5606DaC63f47e7845863751F0C3f0E'
  says: the token's owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xeecdabbcdb5606dac63f47e7845863751f0c3f0e'
  is: empty
  says: the owner is an account with no code, so it can still mint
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
- who: r-37930a05, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NOUS-B fund token (Superstate FundToken 1.3.0): permit is ECDSA-only, direct approve still works.
    Supply 0 at the block, but the owner (no code) can mint. LOW to INFORMATIONAL, PQ-19 migration notice. Project
    left empty: code is Superstate''s, token named for Robot Ventures, no check shows who acts. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA.tryRecover and reverts BadSignatory unless it equals owner, no ERC-1271 path, while approve sets the caller's allowance unsigned; all node checks ok"
  claims: "6eacdfb604969f42da5dc2133a484c519493660bd00122e5625222438e46618c"
related: []
---

## What happens

NOUS-B is a fund token whose permit grants an allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve needs no signature. No tokens exist at the block; the owner can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x05a0dda87567e452993d3b7aeb1d7cc67da72907#code) recovers the signer with ECDSA and reverts unless it is the owner; there is no ERC-1271 path.
- The [token's](https://etherscan.io/address/0x37930a05ebf7b719c58a306fcaa307892bce528d#readProxyContract) total supply is zero at the block.

## Reviewer notes

### Mechanism

The address is a transparent proxy running FundToken 1.3.0. permit (lines 2472-2487) builds the EIP-712 digest and calls _isValidSignature, which uses ECDSA.tryRecover (line 2542) and reverts BadSignatory unless the recovered address equals owner (line 2546); then the nonce rises and _approve sets the allowance. Under EIP-8151 an owner account with real code no longer recovers, so its permit reverts. ERC20Upgradeable.approve (line 3045) sets an allowance for msg.sender with no signature, so the holder keeps a direct path. Total supply is 0 at the block; mint is owner-only (lines 4541-4545) and the owner is an EOA, so the token can be issued later.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: _isValidSignature (lines 2537-2549) has none, only tryRecover and an address compare.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin through OpenZeppelin ECDSA, which forwards all gas.
- Ruled out: an unused implementation: this is the initialized proxy (name, symbol, owner set at the block); the implementation 0x05a0dda8 disables its initializers.
- Ruled out: a rechecked signature held by another party: permit consumes the signature at once and only sets an allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
