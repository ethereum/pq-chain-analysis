---
id: synapsenetwork-6911f552-signed-shortcut-lost
format: 2
title: SNP holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and direct approve and transfer stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  name: SynapseNetwork
  label: 'Synapse Network: SNP Token'
  code: verified
  code_url: https://etherscan.io/address/0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xceabf0c553925d83eef07ed8ff76c390073da0c8'
value:
  usd: 2651
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Before moving an account to real code, call approve or transfer on the token directly instead of signing
  a permit.
evidence_level: source
checks:
- id: permit-rec
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  line: 164
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  lines:
  - 165
  - 167
  has: 'require(signer == _owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder, then sets the allowance
  for:
  - evidence-1
  - what
- id: twp-rec
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  line: 186
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: transferWithPermit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: twp-cmp
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  line: 187
  has: 'require(signer == _owner, "ERC20Permit: invalid signature");'
  says: transferWithPermit requires the recovered address to equal the holder
  for:
  - evidence-1
  - what
- id: twp-move
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  line: 189
  has: _transfer(_owner, to, value);
  says: transferWithPermit moves the holder's tokens
  for:
  - what
- id: ecrecover
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/external/openzeppelin/ECDSA.sol
  lines:
  - 79
  - 80
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and rejects an empty result
  for:
  - what
- id: approve
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  lines:
  - 75
  - 77
  has: _approve(msg.sender, spender, amount);
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d'
  file: contracts/SynapseNetwork.sol
  lines:
  - 66
  - 68
  has: _transfer(msg.sender, recipient, amount);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6911f552, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Synapse Network SNP token (verified): permit and transferWithPermit accept only ECDSA signatures
    (the library rejects an empty recovery), no ERC-1271 path; approve and transfer stay direct: migration notice,
    INFORMATIONAL (PQ-19), down from the study''s LOW. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require ECDSA.recover == _owner (SynapseNetwork.sol:164-165,186-187); approve and transfer act for msg.sender (lines 66-77)"
  claims: "287aa905cb51cdebd7a15da319e5f647647238f3a17c4eb583a98a8af37f02ac"
related: []
---

## What happens

The Synapse Network token lets a third party submit a holder's ECDSA signature to approve a spender (permit) or move tokens (transferWithPermit). Holders whose accounts take real code lose these; EIP-7702 delegations still work. Direct approve and transfer still work.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d#code) recover the signer with ECDSA and require it to equal the holder named in the call.
- [approve and transfer](https://etherscan.io/address/0x6911f552842236bd9e8ea8ddbb3fb414e2c5fa9d#code) act for the caller, with no signature.

## Reviewer notes

### Mechanism

permit (SynapseNetwork.sol, lines 147-168) builds an EIP-712 hash over the owner, spender, value, nonce and deadline, recovers it with ECDSA.recover (line 164, which calls ecrecover at ECDSA.sol line 79 and rejects address zero) and requires the result to equal _owner (line 165) before _approve. transferWithPermit (lines 170-191) does the same with the Transfer typehash (lines 186-187) and then calls _transfer from _owner. Under EIP-8151 ecrecover returns nothing for an account with real code, ECDSA.recover then reverts, and both signed paths fail for that holder. approve (lines 75-78) and transfer (lines 66-69) act for msg.sender with no signature, and transferFrom still honours allowances set by approve, so the holder keeps every act by calling directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and transferWithPermit have none (lines 147-191).
- Ruled out: a fixed gas amount: the recovery is a plain Solidity ecrecover that forwards the gas it needs (ECDSA.sol line 79).
- Ruled out: a difference between the paths: the transfer fee and the throttler in _transfer apply the same to transfer and transferWithPermit (lines 107-128).
- Ruled out: a signature held by another party and checked later: a permit is used once when submitted, and the holder can approve or transfer directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
