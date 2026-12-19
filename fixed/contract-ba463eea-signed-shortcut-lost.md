---
id: contract-ba463eea-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: permit stops for holders whose accounts take real code; approve still works.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  code: bytecode
  code_url: https://etherscan.io/address/0xba463eea1e1656e7ff64b8e394a3e94287a13582#code
  copies: 2
  family: 0f9b8837828205c2cff8f302ffc6b448
  upgradeable: 'no'
  admin: '0x5cbd67d85891276efc9275442ccca118c70e4559'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Use approve instead of a signed permit before moving a holder's account to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - notes
- id: recover
  bytecode: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with a gas-forwarding STATICCALL
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent from the code
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4B46f500Bef20C3BAa337dCE683459136c4B5829'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0x581f915062b3e2f93a9a4b669dade731ddea8da006490c1bf592b5a4b60f8c83'
  - '0x3eb0586f1fc703394d1bf1b5f63d468718ff934ec10c4374a79fe2b02ab2ca2e'
  is: ''
  says: permit runs for a valid signature of an account without code
  for:
  - justification
  - what
- id: permit-code
  call: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4B46f500Bef20C3BAa337dCE683459136c4B5829'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0x581f915062b3e2f93a9a4b669dade731ddea8da006490c1bf592b5a4b60f8c83'
  - '0x3eb0586f1fc703394d1bf1b5f63d468718ff934ec10c4374a79fe2b02ab2ca2e'
  is: ''
  override:
    '0x4b46f500bef20c3baa337dce683459136c4b5829':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: today permit also accepts that signature with real code at the owner, because the recovered address alone
    decides
  for:
  - what
- id: permit-stub
  call: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '18446744073709551615'
  - '28'
  - '0xa27673e15ca18751fbdd1cf7b7d97920ac98a9735eba1d78ae990c35dfb7a12a'
  - '0x4833874340deb6f0008a58892998424659bd93deee2ccc52767b58ebbb04f34c'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'an owner with real code that answers the ERC-1271 magic value is refused when the signature is another
    key''s: the owner is never asked'
  for:
  - what
- id: approve-code
  call: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve succeeds from an account with real code
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is not zero
  for:
  - what
- id: nonce0
  call: '0xba463eea1e1656e7ff64b8e394a3e94287a13582'
  fn: nonces(address)(uint256)
  args:
  - '0x4B46f500Bef20C3BAa337dCE683459136c4B5829'
  is: '0'
  says: the signing account's permit nonce is unused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba463eea, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: 'agree: header (not a part): contract name reads "unnamed" but name() on chain is GweiPepe (GWEPE); minor,
    nothing in the card depends on it'
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Permit stops working for holders whose accounts take real code.
    Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic value is refused;
    the holder''s direct call still works); path state as the card states it from the guards read: Under EIP-8151
    a holder whose account takes real code stops being recognised; approve still works from it. Evidence: bytecode
    evidence (unverified code), a candidate. No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-code/permit-stub show recovered address alone decides, no1271 shows no ERC-1271 selector, approve-code shows approve works from code; live per supply and nonce0"
  claims: "378a386d57f7028b72e1b3aa5cbd72cd365d569cc79dd30379c36fb927a7e740"
related: []
---

## What happens

This token's permit accepts a signature only if it recovers to the owner's address; it never asks the owner account. It is live: a valid signature is accepted and the supply is not zero. Under EIP-8151 a holder whose account takes real code stops being recognised; approve still works from it.

## Evidence

- [Contract code](https://etherscan.io/address/0xba463eea1e1656e7ff64b8e394a3e94287a13582#code) calls the ecrecover precompile and holds no ERC-1271 selector.

## Reviewer notes

### Mechanism

Check permit-sel shows the permit entry; recover shows its recovery call to the ecrecover precompile; no1271 shows the ERC-1271 selector is absent. permit-ok accepts a valid signature of an account without code; permit-code accepts it with real code placed at that account today; permit-stub refuses an owner with real code that answers the ERC-1271 magic value, when the signature is another key's. approve-code shows approve works from an account with real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: no1271 and permit-stub show none.
- Ruled out: The other address that runs the same code was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
