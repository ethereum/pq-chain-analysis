---
id: midastoken-1ed15b11-signed-shortcut-lost
format: 2
title: Midas token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; a holder still approves by a direct call, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ed15b1177971568c4afe6415b018889f797a343'
  name: MidasToken
  code: verified
  code_url: https://etherscan.io/address/0x1ed15b1177971568c4afe6415b018889f797a343#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12651e18b93fa845c79a14e808cf547092200bb3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts take real code to call approve directly, as permit stops working for them.
evidence_level: source
checks:
- id: inherit
  source: '0x1ed15b1177971568c4afe6415b018889f797a343'
  file: src/MidasToken.sol
  line: 13
  has: contract MidasToken is ERC20, ERC20Permit, Ownable2Step {
  says: the token inherits OpenZeppelin's ERC20Permit
  for:
  - what
- id: name
  source: '0x1ed15b1177971568c4afe6415b018889f797a343'
  file: src/MidasToken.sol
  line: 24
  has: ERC20("Midas", "MIDAS") ERC20Permit("Midas")
  says: the token is named Midas, symbol MIDAS
  for:
  - what
- id: permit
  source: '0x1ed15b1177971568c4afe6415b018889f797a343'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1ed15b1177971568c4afe6415b018889f797a343'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployed
  code: '0x1ed15b1177971568c4afe6415b018889f797a343'
  is: contract
  bytes: 4201
  says: the token's code is deployed at this address at the block
  for:
  - what
- id: sel-permit
  selector: '0x1ed15b1177971568c4afe6415b018889f797a343'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ed15b11, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MidasToken: permit is OpenZeppelin ERC20Permit with ECDSA only, beside approve for the caller.
    Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction
    by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: inherits OpenZeppelin ERC20Permit (inherit, permit) with ECDSA only; approve direct (approve); code deployed with permit (deployed, sel-permit)"
  claims: "c8c7b3c9905806cd0584a36050ac215c4d11871de8083aa880c3053e0cc0f655"
related: []
---

## What happens

Midas is an ERC-20 token that lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x1ed15b1177971568c4afe6415b018889f797a343#code) accepts only an ECDSA signature whose recovered address is the holder.
- [approve](https://etherscan.io/address/0x1ed15b1177971568c4afe6415b018889f797a343#code) lets a holder set the same allowance by calling the token itself.

## Reviewer notes

### Mechanism

MidasToken inherits OpenZeppelin ERC20Permit (MidasToken.sol line 13). permit (ERC20Permit.sol lines 42-65) checks the deadline, hashes the EIP-712 permit with the holder's nonce, recovers the signer with ECDSA.recover (line 59) and reverts unless it equals the owner argument (line 60), then sets the allowance. There is no ERC-1271 path. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder. ERC20.approve (ERC20.sol lines 120-124) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover calls Solidity's ecrecover (ECDSA.sol line 190), which forwards all available gas.
- Ruled out: an ERC-1271 path for holders with code: the source has none; permit compares only the recovered address with the owner (ERC20Permit.sol lines 59-60).
- Ruled out: a signature another party relies on later: permit checks the signature in the same call that uses it, so it is not a rechecked signature.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
