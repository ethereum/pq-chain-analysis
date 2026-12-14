---
id: kalameet-71f39bf9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  name: Kalameet
  code: verified
  code_url: https://etherscan.io/address/0x71f39bf92ccecf0f85395e35823f62c1e50b1176#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb44d16d78d06ba489cbb2ae17b95fdc764d634dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve from your own account before moving it to real code, and stop relying on permit
  signatures.
evidence_level: source
checks:
- id: supply
  call: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: recover
  source: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 50
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: okvalid
  call: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  data: '0xd505accf000000000000000000000000d51414b38692d755fc703c6c0b401e11b822111f0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c40d70847a947bd69b67776c0741a8641019566e8f00b072deaafba0f5a607ca942fedb4d7f1a6159cd90083ce160f435da591b3e94cd88f4186163a88c1d6e91'
  is: ''
  says: permit accepts a valid signature by the throwaway owner key
  for:
  - what
- id: badplain
  call: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  data: '0xd505accf000000000000000000000000d51414b38692d755fc703c6c0b401e11b822111f0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cedd12066752e4efeca0f5d89bf389a3b312d4186933214cb12bc4abd9fd428075f37a92fa64c5ed51d510072918ef8d08d372135abda16e1492ebebf9f52aedb'
  reverts_with: '0x4b800e46'
  says: permit refuses a signature by another key for that owner
  for:
  - justification
  - what
- id: badstub
  call: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  data: '0xd505accf000000000000000000000000d51414b38692d755fc703c6c0b401e11b822111f0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cedd12066752e4efeca0f5d89bf389a3b312d4186933214cb12bc4abd9fd428075f37a92fa64c5ed51d510072918ef8d08d372135abda16e1492ebebf9f52aedb'
  reverts_with: '0x4b800e46'
  override:
    '0xd51414b38692d755fc703c6c0b401e11b822111f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same refusal when the owner has code answering the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x71f39bf92ccecf0f85395e35823f62c1e50b1176'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0xd51414b38692d755fc703c6c0b401e11b822111f'
  is: true
  says: the owner can approve directly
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
- who: r-0x71f39bf9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: say the token is dormant (supply 0) and that its live owner can mint to restart it, not
    only that supply reads 0'
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections. The first refuter wanted the card to call
    the token dormant and restartable by its owner; the card states plain read values.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover reads ERC20Permit.sol:50-65 ECDSA.recover vs owner; badplain/badstub revert with and without ERC-1271 stub; direct approve ok; no isValidSignature in source"
  claims: "f53091f07e868f5ee3c5bca5402960ff356f31fdcf613e778fdc179713916100"
related: []
---

## What happens

Total supply reads 0. Permit accepts only an ECDSA signature that recovers to the owner; a signature by another key is refused even when the owner has code answering ERC-1271. A holder can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x71f39bf92ccecf0f85395e35823f62c1e50b1176#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

Check recover shows permit's only signature check is an ECDSA recovery compared with the owner. okvalid accepts a valid signature of a throwaway owner; badplain and badstub refuse a signature of another key, equally with and without code answering the ERC-1271 magic value at the owner. direct shows approve works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: badstub refuses the same signature that badplain refuses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
