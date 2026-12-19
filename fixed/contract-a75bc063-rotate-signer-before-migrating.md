---
id: contract-a75bc063-rotate-signer-before-migrating
format: 2
title: Signed call compares a signature with a stored signer account
status: candidate
severity: INFORMATIONAL
justification: The signer slot reads the zero address and the owner's call to the setter does not revert.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  code: bytecode
  code_url: https://etherscan.io/address/0xa75bc06355f34ff83bc7935f62d962bc0a1811f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e335f97a37b8193120aa77f1dd8b0cf99798f6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: sel-mint
  selector: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: presaleMint(bytes32,bytes,string,uint256)
  says: the code contains the selector of this function
  for:
  - evidence-1
  - what
- id: sel-set
  selector: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: setPresaleSigner(address)
  says: the code contains the selector of this function
  for:
  - what
- id: slot8
  storage: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  slot: '0x8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 8 reads the zero address
  for:
  - justification
  - what
- id: own-key
  call: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: presaleMint(bytes32,bytes,string,uint256)()
  args:
  - '0x3b3a661ce41069ae62e930b966c285c1bb42db5cc879765035fc84fd30411a92'
  - '0x652f22f68548991b8456398dfd2efdad8a9f9645dca9e3fa5c0cb3b59ced77d119713c9d80a11e8880cc443df4c0aaac6a9733b381acf86fdcb269e79b0dde141c'
  - abc
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  says: with slot 8 set to the test account, the test account's signature does not revert
  override:
    '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000e35ab5531300144cf38482e033379e31b791a980'
  is: 0x
  for:
  - what
- id: other-key
  call: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: presaleMint(bytes32,bytes,string,uint256)()
  args:
  - '0x3b3a661ce41069ae62e930b966c285c1bb42db5cc879765035fc84fd30411a92'
  - '0xe79a2f8c914ebe510285b24dc08c4ff3901bc82204f58e651ce767a8768e4f990812ef9e0c791d8b4bcb8bfa219d7e3d21b0354348fe4ed7885d9964e7b2e21b1c'
  - abc
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  says: with the same slot, another account's signature reverts
  override:
    '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x000000000000000000000000e35ab5531300144cf38482e033379e31b791a980'
  reverts_with: DIRECT_MINT_DISABLED
  for:
  - what
- id: stock
  call: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: presaleMint(bytes32,bytes,string,uint256)()
  args:
  - '0x3b3a661ce41069ae62e930b966c285c1bb42db5cc879765035fc84fd30411a92'
  - '0x652f22f68548991b8456398dfd2efdad8a9f9645dca9e3fa5c0cb3b59ced77d119713c9d80a11e8880cc443df4c0aaac6a9733b381acf86fdcb269e79b0dde141c'
  - abc
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  says: without the override the same call reverts
  reverts_with: DIRECT_MINT_DISABLED
  for:
  - what
- id: owner
  call: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: owner()(address)
  is: '0x4E335F97A37B8193120aA77f1DD8B0Cf99798F6E'
  says: owner() returns this address
  for:
  - notes
- id: set-owner
  call: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: setPresaleSigner(address)()
  args:
  - '0xE35ab5531300144cf38482e033379e31b791a980'
  from: '0x4E335F97A37B8193120aA77f1DD8B0Cf99798F6E'
  says: called from the owner it does not revert
  is: 0x
  for:
  - justification
  - what
- id: set-stranger
  call: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  fn: setPresaleSigner(address)()
  args:
  - '0xE35ab5531300144cf38482e033379e31b791a980'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: called from another account it reverts
  for:
  - what
- id: no-1271
  bytecode: '0xa75bc06355f34ff83bc7935f62d962bc0a1811f7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: owner-code
  code: '0x4e335f97a37b8193120aa77f1dd8b0cf99798f6e'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x4e335f97a37b8193120aa77f1dd8b0cf99798f6e'
  is: 20
  says: the owner account has sent 20 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa75bc063, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer slot reads the zero address and the owner''s call to the setter
    does not revert. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The own-key/other-key pair, slot8, stock, owner and setter checks back every sentence, and the open questions stay stated."
  claims: "eb3fbd5acd4021f3b2acb40d07d450ff3faa824e4183d95302597577528aaf6a"
related: []
---

## What happens

With a test account written to slot 8, a call to the function with selector 0xa3b7ca1c carrying that account's signature returns; another account's signature reverts. Slot 8 reads the zero address, so the call reverts now. The owner's call to setPresaleSigner does not revert; a stranger's reverts.

## Evidence

- [Bytecode page](https://etherscan.io/address/0xa75bc06355f34ff83bc7935f62d962bc0a1811f7#code): the code is unverified; the checks read it by calls.

## Reviewer notes

### Mechanism

own-key and other-key differ only in the signature; slot8 is the overridden slot; stock is the same call with no override.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271: the ERC-1271 selector is absent from the code.

### Questions

- Who can reach the owner account is not read: the owner has no code and nonce 20 at the block. Other signed entries, the use of slot 9 and what the setter writes are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
