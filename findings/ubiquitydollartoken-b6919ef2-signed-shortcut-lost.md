---
id: ubiquitydollartoken-b6919ef2-signed-shortcut-lost
format: 2
title: Ubiquity Dollar holders whose accounts take real code lose permit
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
  address: '0xb6919ef2ee4afc163bc954c5678e2bb570c2d103'
  name: UbiquityDollarToken
  code: verified
  code_url: https://etherscan.io/address/0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972#code
  proxy_of: '0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972'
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
- id: recover
  source: '0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb6919ef2ee4afc163bc954c5678e2bb570c2d103'
  fn: totalSupply()(uint256)
  is: 108425048354635152639443
  says: the token has a non-zero supply at this address, so it is in use here
  for:
  - what
- id: name
  call: '0xb6919ef2ee4afc163bc954c5678e2bb570c2d103'
  fn: name()(string)
  is: Ubiquity Dollar
  says: the token's name read through the proxy
  for:
  - what
- id: symbol
  call: '0xb6919ef2ee4afc163bc954c5678e2bb570c2d103'
  fn: symbol()(string)
  is: UUSD
  says: the token's symbol read through the proxy
  for:
  - what
- id: paused
  call: '0xb6919ef2ee4afc163bc954c5678e2bb570c2d103'
  fn: paused()(bool)
  is: false
  says: token transfers are not paused at the block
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
- who: r-b6919ef2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ubiquity Dollar (UUSD) proxy: permit is ECDSA only, beside approve for the caller; supply at
    the block, not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder (recover); approve direct (approve-body); UUSD, supply, not paused read at the block"
  claims: "8f5ce424c855126d7020ccc7c8d4dbdf85c3ca493c81c3cc0fce78bbb85e8f2e"
related: []
---

## What happens

The Ubiquity Dollar token (UUSD), not paused at the block, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x7745a062c0a8aaefaa7e7df1e1aabbbafc988972#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy running UbiquityDollarToken. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, consumes the holder's nonce, builds the EIP-712 digest and recovers the signer with ECDSAUpgradeable.recover (line 71), which calls ecrecover (ECDSAUpgradeable.sol, line 139); the recovered address must equal the holder (line 72) before _approve sets the allowance. Neither permit nor _approve is gated by the pause. approve (ERC20Upgradeable.sol, lines 141-145) sets the caller's own allowance with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call; permit uses ECDSA recovery alone.
- Ruled out: another signed function: the only recovery in the source outside the ECDSA library is in permit (ERC20PermitUpgradeable.sol, line 71).
- Ruled out: an unused address: totalSupply() through the proxy is non-zero at the block, so the token is in use here.
- Ruled out: a pause guard on the signed path: permit and _approve carry no whenNotPaused; paused() is false at the block.
- Ruled out: the earlier Ubiquity token at 0x0f644658 is a different address with its own card; this card covers this proxy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
