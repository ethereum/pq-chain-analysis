---
id: draggableshares-25f5119d-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Permit stops working only for a holder that moves its account to real code; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  name: DraggableShares
  code: verified
  code_url: https://etherscan.io/address/0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31#code
  copies: 3
  family: 3b0e5384a8cf617dc1e4cb7337616526
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  file: src/ERC20/ERC20PermitLight.sol
  line: 34
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  file: src/ERC20/ERC20PermitLight.sol
  line: 57
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be non-zero and equal the owner named in the call; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-own
  source: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  file: src/ERC20/ERC20PermitLight.sol
  line: 58
  has: _approve(recoveredAddress, spender, value);
  says: permit sets the allowance over the signer's own tokens
  for:
  - whose
- id: approve
  source: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  file: src/ERC20/ERC20Flaggable.sol
  lines:
  - 130
  - 131
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wrap-mint
  source: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  file: src/draggable/ERC20Draggable.sol
  lines:
  - 111
  - 113
  has: _mint(shareholder, amount);
  says: shares are minted to the shareholders who wrap the underlying shares
  for:
  - whose
- id: supply
  call: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares are issued at the block
  for:
  - what
- id: no-proxy
  storage: '0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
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
- who: r-25f5119d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DraggableShares (Internal Test Company Shares SHA): permit accepts only an ECDSA signature of
    the named owner (ERC20PermitLight.sol 57), no ERC-1271 path; approve works directly. Supply 0, but wrap can
    still mint. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed.
    Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0d5552cfc38d163236a779e26e1c652923091a5eda6560c80bfafb0ed53d5070"
related: []
---

## What happens

This share token lets a holder approve a spender by an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No shares are issued at the block.

## Evidence

- [permit](https://etherscan.io/address/0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x25f5119d4c9b599dbfc16e4445e16ad3f1fddf31#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitLight.sol, lines 22-60) builds the EIP-712 Permit digest, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner argument, then sets that owner's allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails and permit reverts for that owner. approve (ERC20Flaggable.sol, lines 130-133) sets the same allowance for msg.sender with no signature, so the holder keeps the act by a direct call. Shares are minted to a shareholder by wrap or onTokenTransfer against the wrapped token; totalSupply is 0 at the block, and the wrapped token's totalSupply is also 0, so no holder can use either path today until shares are issued.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 22-60).
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty.
- Ruled out: a fixed gas amount for the recovery: permit uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a signature held and acted on by another party: permit is checked in the same call that uses it.
- Ruled out: the row's 7 transactions in 90 days: the dossier's own use read shows 0 calls in 90 days, so the card states no activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
