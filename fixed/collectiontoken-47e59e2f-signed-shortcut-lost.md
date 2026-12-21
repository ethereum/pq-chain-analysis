---
id: collectiontoken-47e59e2f-signed-shortcut-lost
format: 2
title: Space Poggers permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  name: CollectionToken
  code: verified
  code_url: https://etherscan.io/address/0x47e59e2ff346fb686fe42afe75e1f16c81650fe0#code
  copies: 2
  family: 115facdd1872b31d22086a9f55604013
  admin: '0xaa27191eb96f8c9f1f50519c53e6512228f2fab9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Call approve from the account instead of signing a permit before moving that account to real code.
evidence_level: source
checks:
- id: name
  call: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  fn: name()(string)
  is: Space Poggers
  says: the token's name
  for:
  - what
- id: clone
  bytecode: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  has: 7377fdda181e0da621f75fbff55674267205580a1b5af4
  says: this address's code delegates every call to the address whose source is cited
  for:
  - notes
- id: contract
  source: '0x77fdda181e0da621f75fbff55674267205580a1b'
  file: CollectionToken.sol
  line: 14
  has: contract CollectionToken is ERC20PermitUpgradeable, Ownable {
  says: the code it runs is a permit token
  for:
  - name
- id: ecdsa
  source: '0x77fdda181e0da621f75fbff55674267205580a1b'
  file: ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x77fdda181e0da621f75fbff55674267205580a1b'
  file: ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 67
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: the permit reverts unless the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitok
  call: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00776Edc9AE5dddd32309A993154AD28437b4B77'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 27
  - '0x3efeffce1277f10a67c4f66eaaae228de148f4588005ab02b03f215b3a168168'
  - '0x5720baea323e18f8909abaa613ee2de960dafd03b37ed94d41eac1f931634f93'
  is: ''
  says: a valid signature of a throwaway key passes the permit
  for:
  - what
- id: nostub
  call: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4141414141414141414141414141414141414141'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 27
  - '0x3efeffce1277f10a67c4f66eaaae228de148f4588005ab02b03f215b3a168168'
  - '0x5720baea323e18f8909abaa613ee2de960dafd03b37ed94d41eac1f931634f93'
  reverts_with: '0x4b800e46'
  says: the same permit for an owner with no code reverts with the invalid-signer error
  for:
  - what
- id: stub
  call: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4141414141414141414141414141414141414141'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 27
  - '0x3efeffce1277f10a67c4f66eaaae228de148f4588005ab02b03f215b3a168168'
  - '0x5720baea323e18f8909abaa613ee2de960dafd03b37ed94d41eac1f931634f93'
  override:
    '0x4141414141414141414141414141414141414141':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: the same call reverts the same way when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x47e59e2ff346fb686fe42afe75e1f16c81650fe0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x00776Edc9AE5dddd32309A993154AD28437b4B77'
  is: true
  says: an account can call approve itself
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x47e59e2f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ECDSA alone and approve still works for the holder;
    reader correction after the local gate: the contract name (CollectionToken, from the source line of the code
    the clone runs) is stated with its source check; the refuter agreed on the earlier draft, kept as refute-before-edit.json.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers with ECDSA only (ERC20PermitUpgradeable.sol:64-67); permitok passes, stub with ERC-1271 code reverts like no code; approve works; name and contract name read."
  claims: "9e9891000c03e8964931a66cca87302b4ac1eab7d30ca4554758cc4d41cbbf4e"
related: []
---

## What happens

Space Poggers lets a holder set an allowance with a signed permit, and the permit accepts a valid ECDSA signature today. The permit never asks an owner that has code through ERC-1271, so a holder whose account takes real code loses it. The holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x77fdda181e0da621f75fbff55674267205580a1b#code) recovers the signer with ECDSA and reverts if it is not the owner.

## Reviewer notes

### Mechanism

ecdsa and compare show the permit recovers one signer and compares it with the owner. permitok shows a valid signature passes; nostub and stub show the same call reverts the same way with or without ERC-1271-answering code at the owner. clone shows this address runs that code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: nostub and stub revert identically with the same arguments, only the code at the owner differs.
- Ruled out: A direct path closed: approve shows the holder can still set an allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
