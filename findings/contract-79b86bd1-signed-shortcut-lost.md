---
id: contract-79b86bd1-signed-shortcut-lost
format: 2
title: Bond Coin holders with real code can no longer approve by permit
status: candidate
severity: INFORMATIONAL
justification: Only gasless permits stop for holders whose accounts take real code; approve by direct call keeps
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  code: bytecode
  code_url: https://etherscan.io/address/0x79b86bd100bf0ebe7732d88921adeaa63a700eea#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  fn: name()(string)
  is: Bond Coin
  says: the token calls itself Bond Coin
  for:
  - what
- id: permit-sel
  selector: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit
  for:
  - what
- id: ecrecover
  bytecode: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to precompile 1 (ecrecover) that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: permit-ok
  call: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cd30125170cbd7ea8348756691a1003048c541c1e7383b453d355d09bb09f26ec1d890626ccfe5c2419cf90586cabb8055b97664db70df054cca8c4924f7244a4'
  is: 0x
  says: a permit signed with ECDSA by the owner's own key succeeds
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-bad
  call: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cd30125170cbd7ea8348756691a1003048c541c1e7383b453d355d09bb09f26ec1d890626ccfe5c2419cf90586cabb8055b97664db70df054cca8c4924f7244a4'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered signer is not the owner reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x79b86bd100bf0ebe7732d88921adeaa63a700eea'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79b86bd1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it instructs holders, not the team; it should be ''Tell holders that permit stops once
    their account takes real code; a direct approve call keeps working.''; title (minor): ''lose permit approvals''
    can read as losing existing allowances; ''can no longer approve by permit'' is clearer (the card was edited
    after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-19, candidate. Refuter objected to the action (addressed holders) and the
    title (could read as losing granted allowances); both reworded. delegateBySig is closed for good (votesEnabled
    is a pure false), so it stays off the card.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by bytecode checks and simulated calls: an owner-signed permit succeeds and one with another signer reverts ERC2612InvalidSigner, a direct approve succeeds, the recovery forwards all gas, no ERC-1271 selector is present, and name() is Bond Coin. It stays a candidate on unverified code."
  claims: "ffbf158b039b68fe30b4db4d9f71c250cc726b8db038c15d23602fdd6a44297d"
related: []
---

## What happens

Bond Coin is a token whose permit sets an allowance when the holder signs it with ECDSA. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The same holder can still approve spenders by calling approve directly.

## Evidence

- The [contract's code](https://etherscan.io/address/0x79b86bd100bf0ebe7732d88921adeaa63a700eea#code) accepts a permit signed by the holder and rejects one whose recovered signer differs from the owner.
- Its [code](https://etherscan.io/address/0x79b86bd100bf0ebe7732d88921adeaa63a700eea#code) has a direct approve, which a holder calls without a signature.

## Reviewer notes

### Mechanism

Unverified code (22,252 bytes). permit (0xd505accf) builds the EIP-712 digest for domain Bond Coin / version 1, calls the ecrecover precompile with all remaining gas (STATICCALL at 0x42bc, gas from GAS, address 1), and reverts with ERC2612InvalidSigner(recovered, owner) when the recovered address differs from the owner. A permit signed by a test key for its own address succeeds in eth_call at the block; the same signature with another owner reverts with ERC2612InvalidSigner. The code holds no ERC-1271 selector (0x1626ba7e or 0x20c13b0b), so an owner with real code has no signed path. approve(address,uint256) from a holder returns true without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas to the precompile: the only STATICCALL to address 1 forwards GAS, so no gas amount is fixed in code.
- Ruled out: ERC-1271 path for owners with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: delegateBySig (0xc3cda520): it reverts with VotesDisabled at the block, as does delegate; it is not part of this card. Whether votes can be switched on later was not read.
- Ruled out: a rated issue: nothing here checks a signature another party already acted on, and no replay of this contract is in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
