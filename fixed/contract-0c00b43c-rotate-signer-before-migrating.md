---
id: contract-0c00b43c-rotate-signer-before-migrating
format: 2
title: STBL token issuers must rotate their keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an issuer's account takes real code; the default admin can grant the issuer role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c00b43cc17bb5659909f247f9b3cf61fd745392'
  code: bytecode
  code_url: https://etherscan.io/address/0x0c00b43cc17bb5659909f247f9b3cf61fd745392#code
  proxy_of: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  copies: 2
  family: 40f98207dbc2375d42a99c977186fc78
  upgradeable: 'yes'
  admin: '0xa9fc013809baad1a0d183170ff24e10f2f99d60f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Grant the issuer role to a new key, or hand over the default admin, before moving an issuer's account to
  real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-cmp
  bytecode: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  has: 600254600090600160901b900460ff166132ea84611bd4565b156132f957600191505061094c565b8061331857826001600160a01b0316846001600160a01b031614610a2f56
  says: the permit check accepts an issuer, or the owner itself only when the slot 2 flag is zero
  for:
  - evidence-1
  - what
- id: unfreeze-cmp
  bytecode: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  has: 6000611d5f82613159565b90506000611d6f82878787613186565b9050611d7a816124e1565b611da257
  says: the signed unfreeze recovers the signer and requires isIssuer of it
  for:
  - evidence-1
  - what
- id: issuer-fn
  bytecode: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  has: 5b600061094c600080516020615210833981519152836124ab56
  says: isIssuer checks the role stored at code offset 0x5210
  for:
  - evidence-1
  - justification
  - what
- id: or-admin
  bytecode: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  has: 5b60006124b78383611bf8565b806124da57506124c5611bee565b6001600160a01b0316826001600160a01b0316145b
  says: the role check is hasRole or equality with defaultAdmin
  for:
  - evidence-1
  - what
- id: flag
  storage: '0x0c00b43cc17bb5659909f247f9b3cf61fd745392'
  slot: '0x2'
  is: '0x0000000000000000000000000001019b1d971800019b1d9718000193cb0c4800'
  says: the byte at bit 144 of slot 2 is 1, so the owner's own permit signature is not accepted
  for:
  - what
- id: no-1271
  selector: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - what
- id: admin
  call: '0x0c00b43cc17bb5659909f247f9b3cf61fd745392'
  fn: defaultAdmin()(address)
  is: '0x5931f5dB98D0ad49F19c5541D34522829c78425c'
  says: the default admin at the block
  for:
  - action
  - evidence-2
  - justification
- id: admin-issuer
  call: '0x0c00b43cc17bb5659909f247f9b3cf61fd745392'
  fn: isIssuer(address)(bool)
  args:
  - '0x5931f5dB98D0ad49F19c5541D34522829c78425c'
  is: 'true'
  says: the default admin counts as an issuer
  for:
  - evidence-2
- id: admin-code
  code: '0x5931f5db98d0ad49f19c5541d34522829c78425c'
  is: empty
  says: the default admin has no code at the block
  for:
  - evidence-2
- id: role-admin
  call: '0x0c00b43cc17bb5659909f247f9b3cf61fd745392'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the issuer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: grant
  selector: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  fn: grantRole(bytes32,address)
  says: grantRole is in the code
  for:
  - action
  - evidence-2
  - justification
- id: admin-transfer
  selector: '0x73de50e848bde4a68e6b3717026d69e1bd66a51e'
  fn: beginDefaultAdminTransfer(address)
  says: beginDefaultAdminTransfer is in the code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c00b43c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: STBL token proxy (unverified implementation): permit and signed unfreeze accept only an issuer''s
    ECDSA signature (the default admin counts as one; holders cannot sign their own permits, flag in slot 2 is 1),
    no ERC-1271, all gas forwarded. PQ-17, INFORMATIONAL: the live default admin grants the issuer role to a new
    key before an issuer migrates. A candidate on bytecode evidence; which other accounts hold the issuer role stays
    open. Kept; the refuter read the bytecode and agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode at 0x32d1 accepts isIssuer(recovered) and skips owner==recovered since slot 2 flag is 1; isIssuer is ISSUER_ROLE (0x5210) or defaultAdmin, an EOA that holds grantRole"
  claims: "e08ca8e602669463701d52894298b8ab2558472db541a614439eb454445acf78"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp re-read at the block: permits accept only an issuer's ECDSA signature (owner branch off, flag 1), the live default admin counts as issuer and grants the role; all checks matched"
  claims: "e08ca8e602669463701d52894298b8ab2558472db541a614439eb454445acf78"
related: []
---

## What happens

This STBL token accepts permits and signed unfreezes only when an issuer signs them with ECDSA; the default admin counts as an issuer. An issuer whose account moves to real code stops counting here; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x0c00b43cc17bb5659909f247f9b3cf61fd745392#code) recovers the signer with ECDSA and accepts it only if it holds the issuer role or is the default admin.
- The [default admin](https://etherscan.io/address/0x5931f5db98d0ad49f19c5541d34522829c78425c) is an account without code that counts as an issuer and can grant the issuer role.

## Reviewer notes

### Mechanism

Proxy (EIP-1967) to unverified implementation 0x73de...a51e. permit (0xd505accf) builds the EIP-712 hash, recovers it with the ecrecover precompile (staticcall to address 1 with all gas at 0x3a7a) and calls the check at 0x32d1: it returns true if isIssuer(recovered); otherwise, only when the byte at slot 2 bit 144 is zero, it accepts recovered == owner. At the block that byte is 1, so only issuer-signed permits pass. unfreezePartialTokensWithPermit (0x99ac99b0) requires a non-zero designated caller to be msg.sender, checks the deadline, recovers the signature and requires isIssuer(recovered) (0x1d55-0x1d7f). isIssuer (0x1bd4 -> 0x24ab) is hasRole(ISSUER_ROLE, account) or account == defaultAdmin(). ISSUER_ROLE's admin role is DEFAULT_ADMIN_ROLE, so the default admin grants and revokes it; the default admin itself moves by the two-step transfer with a 86,400-second delay.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for issuers with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's bytecode.
- Ruled out: a holder's own permit signature: the owner==recovered branch is skipped while the slot 2 flag is 1 (read at the block), so holders are not the key holders here.
- Ruled out: PQ-19: an issuer can call unfreezePartialTokens directly, but has no direct call that sets another holder's allowance as a permit does, so the signed permit path is not fully covered by a direct call.
- Ruled out: a fixed gas amount: the precompile call passes GAS, all remaining gas.
- Ruled out: the three latest transactions (batchMint, batchBurn) are direct calls by the default admin and recover nothing.

### Questions

- Which accounts besides the default admin hold ISSUER_ROLE? The role is not enumerable; only the RoleGranted/RoleRevoked logs show it.
- The implementation is unverified: the reading rests on bytecode, and the team behind the STBL token is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
