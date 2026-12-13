---
id: pendleinstadapplendingsy-f3a4aae3-signed-shortcut-lost
format: 2
title: SY Fluid USDC holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders who move to real code; a direct approve call still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3a4aae37b90810c263c99538a47ad6f31837e19'
  name: PendleInstadappLendingSY
  code: verified
  code_url: https://etherscan.io/address/0x65de80565dc177f5057e596f4291bfd34aae71e7#code
  proxy_of: '0x65de80565dc177f5057e596f4291bfd34aae71e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0xf3a4aae37b90810c263c99538a47ad6f31837e19'
  fn: name()(string)
  is: SY Fluid USDC
  says: the token at this address is SY Fluid USDC
  for:
  - what
- id: recover
  source: '0x65de80565dc177f5057e596f4291bfd34aae71e7'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x65de80565dc177f5057e596f4291bfd34aae71e7'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x65de80565dc177f5057e596f4291bfd34aae71e7'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 147
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x65de80565dc177f5057e596f4291bfd34aae71e7'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - notes
- id: unpaused
  call: '0xf3a4aae37b90810c263c99538a47ad6f31837e19'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xf3a4aae37b90810c263c99538a47ad6f31837e19'
  fn: totalSupply()(uint256)
  is: 107203782
  says: holders own 107,203,782 units of SY shares
  for:
  - whose
- id: held
  call: '0x9fb7b4477576fe5b32be4c1843afb1e55f251b33'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf3a4aae37b90810c263c99538a47ad6f31837e19'
  is: 107203782
  says: the token holds fUSDC equal to its share supply, backing the holders' shares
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
- who: r-f3a4aae3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SY Fluid USDC proxy (code of 0x65de8056): permit accepts only an ECDSA signature recovering to the
    owner, no ERC-1271; approve still works and the token is not paused. PQ-19 migration notice, INFORMATIONAL.
    Refuter agreed; no corrections. The add note''s ''about 107.2M'' was raw units: about 107.2 shares (6 decimals).'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules (migration notice)."
  claims: "7122619391b7c6ee6150b9bc266d8e6ee88b848b7841f5744a70d2ba336a01b6"
related: []
---

## What happens

SY Fluid USDC is a Pendle wrapper token whose permit sets an allowance when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and a direct approve call still sets the allowance.

## Evidence

- [permit](https://etherscan.io/address/0x65de80565dc177f5057e596f4291bfd34aae71e7#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller instead.

## Reviewer notes

### Mechanism

The proxy runs PendleInstadappLendingSY. permit (PendleERC20PermitUpg.sol, lines 36-55) hashes the EIP-712 Permit struct, recovers the signer with ECDSA.recover (line 51), requires it to equal owner (line 52) and calls _approve. approve (PendleERC20Upg.sol, lines 144-147) calls _approve for msg.sender with no signature. At the block the token is not paused, its supply is 107,203,782 units (6 decimals) and it holds the same amount of fUSDC, owed to the share holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 36-55) and the implementation's code holds no 0x1626ba7e selector.
- Ruled out: a dormant contract: paused() is false at the block.
- Ruled out: other signature checks in the code: ECDSA.recover appears only in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
