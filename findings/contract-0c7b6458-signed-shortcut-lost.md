---
id: contract-0c7b6458-signed-shortcut-lost
format: 2
title: OVAULT USDC share holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; a direct approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c7b64584bd2e38724216610b67acb3d2b874001#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 12
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve directly, not permit, for vault shares once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  fn: name()(string)
  is: OVAULT - USDC
  says: the vault's name on chain
  for:
  - what
- id: token
  call: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  fn: token()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the vault's asset is USDC
  for:
  - what
- id: supply
  call: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  fn: totalSupply()(uint256)
  is: '500194000'
  says: 500.194 vault shares are outstanding at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  is: '11940008'
  says: the vault holds 11.94 USDC directly
  for:
  - notes
- id: permitsel
  selector: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the vault has a permit function taking a packed signature
  for:
  - evidence-1
  - justification
  - what
- id: approvesel
  selector: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  fn: approve(address,uint256)
  says: the vault has a direct approve
  for:
  - action
  - justification
  - what
- id: ecrec
  bytecode: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  has: 60015afa5060c0511461178e57
  says: permit calls the ecrecover precompile with all gas and reverts unless the result equals the owner word
  for:
  - evidence-1
  - justification
  - what
- id: permitguards
  bytecode: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  has: 4260643510155b61149a57
  says: permit checks its expiry argument against block.timestamp; the path reads no pause flag before the recovery
  for:
  - what
- id: no1271
  bytecode: '0x0c7b64584bd2e38724216610b67acb3d2b874001'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c7b6458, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDC vault named OVAULT - USDC on chain (Yearn V2 interface, apiVersion 0.4.2; unverified), read
    from bytecode: permit forwards all gas to ecrecover and accepts only the owner; no ERC-1271, no pause; approve
    works directly. A holder whose account takes real code loses permit only: migration notice, LOW to INFORMATIONAL,
    same pattern. Refuter agreed; no corrections. Candidate: bytecode evidence, and whose is an open question (500
    of 500.194 shares are held by an account not established).'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode calls the ecrecover precompile with all gas and reverts unless the result equals the owner word (ecrec); permit and a direct approve both exist (permitsel, approvesel); no 1271 selector"
  claims: "126f675756d4db638ebd9c5322facd7c760be9e1a46f59f7514c7e5ff3bc0062"
related: []
---

## What happens

This USDC vault (OVAULT - USDC) lets a share holder approve a spender with an ECDSA-signed permit or a direct approve. Permit is open at the block: no pause flag guards it. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- The [vault's code](https://etherscan.io/address/0x0c7b64584bd2e38724216610b67acb3d2b874001#code) is unverified; its permit recovers the signer and requires it to equal the owner argument.

## Reviewer notes

### Mechanism

The code is unverified Vyper with the Yearn V2 vault interface (apiVersion 0.4.2). permit (selector 0x9fd5a6cf) requires owner != 0 and expiry >= block.timestamp, reads the owner's nonce (slot 0x18 mapping) and the stored domain separator, builds the 0x1901 EIP-712 digest with the Permit typehash 0x6e71edae..., calls the ecrecover precompile with all remaining gas (STATICCALL GAS, 1 at 0x1780), reverts unless the result equals calldata word 0 (owner), then writes the allowance and increments the nonce. No pause or shutdown flag is read on that path. approve (0x095ea7b3) and increaseAllowance set the same allowance from the holder's own call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas for the recovery: the precompile call at 0x1780 passes GAS (all remaining), so the higher cost under EIP-8151 does not break it.
- Ruled out: An ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b occurs in the runtime code.
- Ruled out: Not in use: the address has 500.194 shares outstanding, 501.94 USDC of assets, and 11.94 USDC held directly; it is no proxy and the dossier lists no copies.
- Ruled out: Who holds the shares: governance 0x5893226d... holds 0.194 shares; the holder of the other 500 is not read.

### Questions

- Who holds the remaining 500 of the 500.194 shares (the depositor in the vault's Transfer logs after activation at block 14,273,284)? It decides whether the vault's money is users' or the operator's.
- The code has no verified source; the permit reading rests on the bytecode only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
