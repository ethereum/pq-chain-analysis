---
id: contract-8c992f3e-signed-shortcut-lost
format: 2
title: Signed trading start uses the owner's key; the direct call needs none
status: candidate
severity: INFORMATIONAL
justification: The signed call accepts the stored owner key's signature; the owner can do the same act directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  code: bytecode
  code_url: https://etherscan.io/address/0x8c992f3ece693a807a974d5e2c49c00c31c1e598#code
  copies: 2
  family: 5eeb7905bd3f8440a06ad1b9ed2e1d02
  upgradeable: 'no'
  admin: '0xb15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner switch trading on by the direct call before moving its account to real code.
evidence_level: bytecode
checks:
- id: sel-signed
  selector: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: the code carries the selector 0xa90eab8c, a function that takes v, r and s
  for:
  - what
- id: sel-direct
  selector: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  fn: enableTrading()
  says: the code carries the selector 0x8a8c523c
  for:
  - what
- id: slot5
  storage: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  slot: '0x5'
  is: '0x000000000000000000000000b15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
  says: storage slot 5 reads the address 0xb15e...1bfd
  for:
  - what
- id: owner-call
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  fn: owner()(address)
  args: []
  is: '0xb15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
  says: owner() returns the address that slot 5 holds
  for:
  - what
- id: owner-code
  code: '0xb15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
  is: empty
  says: that address holds no code
  for:
  - what
- id: owner-nonce
  nonce: '0xb15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
  is: 9
  says: that address has sent 9 transactions
  for:
  - what
- id: bad-sig
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a call of selector 0xa90eab8c with a wrong signature reverts with the text Invalid signature
  for:
  - notes
- id: signed-own
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001b0e3b934af2526d5e9a1cef2066a04250fda60d0914f8223f8e7305d1cdef3ab471f34b4463d8a0bb16234ab6fe20582ea6cc7e2eb6e3d226739a4c30fef3cbde'
  override:
    '0x8c992f3ece693a807a974d5e2c49c00c31c1e598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000640af8a0a2f5c0072fd764752b31de9faaed4e53'
  is: 0x
  says: with slot 5 set to a throwaway key's address, a call of selector 0xa90eab8c signed by that key returns
  for:
  - justification
  - what
- id: signed-other
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001c14a44330bc3ca17d5b249dde8416a23a084edb82b261d1c227e8428cd217937e43cd272dd2b40f41aede7aadce9d534a004734bdc58b4ada7b06356abf063f58'
  override:
    '0x8c992f3ece693a807a974d5e2c49c00c31c1e598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000640af8a0a2f5c0072fd764752b31de9faaed4e53'
  reverts_with: Invalid signature
  says: the same call with another key's signature, slot 5 set the same way, reverts with Invalid signature
  for:
  - justification
  - what
- id: signed-code-owner
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001b0e3b934af2526d5e9a1cef2066a04250fda60d0914f8223f8e7305d1cdef3ab471f34b4463d8a0bb16234ab6fe20582ea6cc7e2eb6e3d226739a4c30fef3cbde'
  override:
    '0x8c992f3ece693a807a974d5e2c49c00c31c1e598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000000000000000000000000000000000000000571b1'
    '0x00000000000000000000000000000000000571b1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid signature
  says: with slot 5 set to an address that holds code answering the ERC-1271 magic value, the same signature reverts
    with Invalid signature
  for:
  - notes
- id: trading-off
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  fn: tradingActive()(bool)
  args: []
  is: false
  says: tradingActive() returns false
  for:
  - action
  - evidence-1
  - what
- id: direct-owner
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0x8a8c523c'
  from: '0xb15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
  is: 0x
  says: a call of selector 0x8a8c523c from that address returns, with no signature
  for:
  - action
  - what
- id: direct-stranger
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0x8a8c523c'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'the same call from another address reverts with Ownable: caller is not the owner'
  for:
  - action
  - what
- id: setter-owner
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb15ef83ca65da92f2ac212fc9eb59e2dc67a1bfd'
  is: 0x
  says: a call of selector 0xf2fde38b from that address returns
  for:
  - notes
- id: setter-stranger
  call: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'the same call from another address reverts with Ownable: caller is not the owner'
  for:
  - notes
- id: flag-base
  call: '0x00000000000000000000000000000000000d1ce5'
  data: '0xbbc0c742'
  override:
    '0x00000000000000000000000000000000000d1ce5':
      code: '0x366000600037600060003660006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635763bbc0c74260e01b610200526020600060046102006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635760206000f35b60006000fd'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a helper that forwards its calldata to the contract and then reads tradingActive() reads false when forwarding
    a read of tradingActive()
  for:
  - what
- id: flag-direct
  call: '0x00000000000000000000000000000000000d1ce5'
  data: '0x8a8c523c'
  override:
    '0x00000000000000000000000000000000000d1ce5':
      code: '0x366000600037600060003660006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635763bbc0c74260e01b610200526020600060046102006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635760206000f35b60006000fd'
    '0x8c992f3ece693a807a974d5e2c49c00c31c1e598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000000000000000000000000000000000000000d1ce5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with slot 5 set to the helper, forwarding selector 0x8a8c523c makes the helper read tradingActive() as true
  for:
  - action
  - justification
  - what
- id: flag-signed
  call: '0x00000000000000000000000000000000000d1ce5'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001b0e3b934af2526d5e9a1cef2066a04250fda60d0914f8223f8e7305d1cdef3ab471f34b4463d8a0bb16234ab6fe20582ea6cc7e2eb6e3d226739a4c30fef3cbde'
  override:
    '0x00000000000000000000000000000000000d1ce5':
      code: '0x366000600037600060003660006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635763bbc0c74260e01b610200526020600060046102006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635760206000f35b60006000fd'
    '0x8c992f3ece693a807a974d5e2c49c00c31c1e598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000640af8a0a2f5c0072fd764752b31de9faaed4e53'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with slot 5 set to the throwaway key's address, forwarding the throwaway key's signed call makes the helper
    read tradingActive() as true
  for:
  - justification
  - what
- id: flag-stranger
  call: '0x00000000000000000000000000000000000d1ce5'
  data: '0x8a8c523c'
  override:
    '0x00000000000000000000000000000000000d1ce5':
      code: '0x366000600037600060003660006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635763bbc0c74260e01b610200526020600060046102006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635760206000f35b60006000fd'
  reverts: true
  says: with slot 5 unchanged, the helper forwarding selector 0x8a8c523c reverts
  for:
  - notes
- id: flag-other
  call: '0x00000000000000000000000000000000000d1ce5'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001c14a44330bc3ca17d5b249dde8416a23a084edb82b261d1c227e8428cd217937e43cd272dd2b40f41aede7aadce9d534a004734bdc58b4ada7b06356abf063f58'
  override:
    '0x00000000000000000000000000000000000d1ce5':
      code: '0x366000600037600060003660006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635763bbc0c74260e01b610200526020600060046102006000738c992f3ece693a807a974d5e2c49c00c31c1e5985af1156100635760206000f35b60006000fd'
    '0x8c992f3ece693a807a974d5e2c49c00c31c1e598':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000640af8a0a2f5c0072fd764752b31de9faaed4e53'
  reverts: true
  says: with slot 5 set to the throwaway key's address, the helper forwarding another key's signed call reverts
  for:
  - what
- id: no-1271
  bytecode: '0x8c992f3ece693a807a974d5e2c49c00c31c1e598'
  has: 1626ba7e
  absent: true
  says: the bytes 1626ba7e are not in the code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8c992f3e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL (moved from PQ-17): The signed call accepts the stored owner key''s signature;
    the owner can do the same act directly. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-own/signed-other (slot 5 override pair), slot5, owner-code/nonce, trading-off, direct-owner/stranger and flag-signed/flag-direct back every sentence; path live at the block."
  claims: "50b955e2d28a9795d3f5dd4ad48228b117b24028928f87324bc5d1e759676645"
related: []
---

## What happens

A signed call accepts a signature made by the key whose address slot 5 holds, an account with no code that has sent 9 transactions. tradingActive() reads false. The owner can switch it on by a direct call with no signature; a stranger's call reverts. The signed call also switches it on.

## Evidence

- [The contract's code page](https://etherscan.io/address/0x8c992f3ece693a807a974d5e2c49c00c31c1e598#code): a call at the pinned block reads tradingActive() as false.

## Reviewer notes

### Mechanism

signed-own and signed-other show that the call of selector 0xa90eab8c accepts the signature of the key whose address slot 5 holds and rejects another key's (slot5, owner-call). direct-owner, direct-stranger and flag-direct show the owner can reach the same flag by a direct call with no signature. flag-base, flag-signed and flag-direct are single simulated runs in which a helper forwards a call and then reads tradingActive(); they show both entries turn it from false to true. setter-owner and setter-stranger show a function with selector 0xf2fde38b is owner-only. The row's issue was PQ-17; the direct twin makes it PQ-19 by the pattern choice rule.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: signed-code-owner: slot 5 holding an address with code that answers the ERC-1271 magic value does not make the call pass with the same signature; no-1271: the bytes 1626ba7e are not in the code.
- Ruled out: bad-sig: a wrong signature reverts with Invalid signature, so the call is not closed by an earlier guard at the block.
- Ruled out: This card is this address alone: one more address runs the same code and was not read.

### Questions

- Which other functions of this code take a signature was not read; only the one with selector 0xa90eab8c was traced.
- The other address that runs this code was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
