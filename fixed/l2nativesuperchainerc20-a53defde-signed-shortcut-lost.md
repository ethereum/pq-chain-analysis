---
id: l2nativesuperchainerc20-a53defde-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit never asks the owner address through ERC-1271; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  name: L2NativeSuperchainERC20
  code: verified
  code_url: https://etherscan.io/address/0xa53defdef755da91b7e838e2a3e50a04f61b6863#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Holders approve from their own account instead of signing permits before moving that account to real code.
evidence_level: source
checks:
- id: selpermit
  selector: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code carries the permit function
  for:
  - notes
- id: no1271
  selector: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code carries no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: total supply reads 10000000000000000000000000000
  for:
  - what
- id: permitok
  call: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 18446744073709551616
  - 27
  - '0xf3e76ab58e1c359ecff5cf89c17aaf1ce0c53bd6f77b2a4850c96975a0dcfd77'
  - '0x767a41813a2b83563406a3c7d4b1f02bb7669bceaccd5b0a7e98804aec285b4a'
  is: []
  says: permit accepts a valid signature of a throwaway owner at nonce 0 and a far deadline
  for:
  - evidence-1
  - justification
  - what
- id: permitokcode
  call: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 18446744073709551616
  - 27
  - '0xf3e76ab58e1c359ecff5cf89c17aaf1ce0c53bd6f77b2a4850c96975a0dcfd77'
  - '0x767a41813a2b83563406a3c7d4b1f02bb7669bceaccd5b0a7e98804aec285b4a'
  is: []
  override:
    '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code at the owner that answers the ERC-1271 magic value, today's permit accepts the same valid signature
  for:
  - notes
- id: badplain
  call: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 18446744073709551616
  - 27
  - '0xf3e76ab58e1c359ecff5cf89c17aaf1ce0c53bd6f77b2a4850c96975a0dcfd77'
  - '0x767a41813a2b83563406a3c7d4b1f02bb7669bceaccd5b0a7e98804aec285b4b'
  reverts_with: '0x4b800e46'
  says: permit refuses a bad signature and the revert data carries the recovered address and the owner
  for:
  - evidence-1
  - what
- id: badcode
  call: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119'
  - '0x000000000000000000000000000000000000dead'
  - 1000
  - 18446744073709551616
  - 27
  - '0xf3e76ab58e1c359ecff5cf89c17aaf1ce0c53bd6f77b2a4850c96975a0dcfd77'
  - '0x767a41813a2b83563406a3c7d4b1f02bb7669bceaccd5b0a7e98804aec285b4b'
  override:
    '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46'
  says: with the same code at the owner that answers the ERC-1271 magic value, permit refuses the same bad signature
    in the same way
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the code placed at the owner returns the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1000
  from: '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119'
  override:
    '0x8e4a858e75ee48fead4fa23d6ed317ac36f02119':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called from the owner address, which holds that code, succeeds
  for:
  - action
  - justification
  - what
- id: name
  source: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  file: contracts/superchain/L2NativeSuperchainERC20.sol
  line: 15
  has: contract L2NativeSuperchainERC20 is
  says: the contract declaration names it
  for:
  - name
- id: recover
  source: '0xa53defdef755da91b7e838e2a3e50a04f61b6863'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 44
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa53defde, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections. Rewritten once as a verified-code card after
    the first objection (header and name); re-judged by a second first-refuter, who agreed.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok/badplain/badcode read permit accepting a valid sig and refusing a bad one with or without ERC-1271 code; no1271 shows no isValidSignature; approve from owner succeeds; permit is live."
  claims: "f4ce82ce87c61acd5c02a90efb653a8b2ca4bd8ee7dfa58e35d6f673aa665cdc"
related: []
---

## What happens

Total supply reads 10000000000000000000000000000, and permit accepts a valid owner signature. It refuses a bad signature the same way with or without ERC-1271-answering code at the owner. Approve from the owner address still succeeds.

## Evidence

- [The contract](https://etherscan.io/address/0xa53defdef755da91b7e838e2a3e50a04f61b6863#code) accepts a valid permit signature and refuses a bad one with or without ERC-1271 code at the owner.

## Reviewer notes

### Mechanism

permitok accepts a valid signature; badplain and badcode show a bad signature is refused alike with and without code at the owner that stub shows returns the magic value; no1271 shows no isValidSignature selector. approve shows the direct call works from that owner. recover shows permit recovers with ECDSA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: no1271 and badcode show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
