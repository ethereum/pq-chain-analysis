---
id: childmintableerc1155-47dd3069-signed-shortcut-lost
format: 2
title: Relayed token calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed relayed path; the holder's own direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  name: ChildMintableERC1155
  code: verified
  code_url: https://etherscan.io/address/0x47dd306909fcd7cd22dfbf2548f7e43a8594b243#code
  copies: 5
  family: 7c8b2be806b1086415a55371a3148f09
  upgradeable: 'no'
  admin: '0x3e5e1a443feb2e5e7f611c4f2426c275811a46f5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders to call the token directly instead of through a relayer before moving their account to real
  code.
evidence_level: source
checks:
- id: exec
  source: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 59
  - 60
  has: address(this).call(
  says: the signed call is run on the contract itself with the holder appended
  for:
  - what
- id: ecrec
  source: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 96
  - 98
  has: ecrecover(
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  file: contracts/common/NativeMetaTransaction.sol
  lines:
  - 96
  - 97
  has: signer ==
  says: the recovered address is compared with the signer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: no1271a
  selector: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - justification
  - what
- id: no1271b
  selector: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - justification
  - what
- id: directsrc
  source: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  file: contracts/child/ChildToken/ChildMintableERC1155.sol
  line: 99
  has: _burn(_msgSender(), id, amount);
  says: withdrawSingle burns from the caller itself
  for:
  - action
  - evidence-2
  - what
  - whose
- id: directcall
  call: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  data: '0x2262f53f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 0x
  says: a holder's own call to withdrawSingle runs without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: liveok
  call: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2262f53f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d438e45a374681279c0700ff5c7fcfa54b1ce7629ea1d29e615722e85f9f34a'
  - '0x39cd63df2b6010dd91d2b40480941da74f325a46bd7523ebebd60afb7a826f3b'
  - 27
  is: 0x
  says: a valid signature by a throwaway key runs the relayed call
  for:
  - what
- id: livebad
  call: '0x47dd306909fcd7cd22dfbf2548f7e43a8594b243'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2262f53f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  - '0x8d438e45a374681279c0700ff5c7fcfa54b1ce7629ea1d29e615722e85f9f34a'
  - '0x39cd63df2b6010dd91d2b40480941da74f325a46bd7523ebebd60afb7a826f3b'
  - 28
  reverts_with: Signer and signature do not match
  says: the same call with a wrong signature reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-47dd3069, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the relayed executeMetaTransaction path recovers
    with ecrecover only (no ERC-1271 selector); live as read; the holder''s direct calls still work.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify() (NativeMetaTransaction.sol:93-98) requires signer == ecrecover, no isValidSignature in source or code; withdrawSingle (ChildMintableERC1155.sol:99) burns _msgSender() directly; path live."
  claims: "8b6cce416f9624277be379e55313bb51648b39425a2f86925deb0a07c6ee73da"
related: []
---

## What happens

A relayer can run a holder's call if the holder signed it; the contract recovers the signer with ecrecover and compares it to the holder. It never asks the holder's account through ERC-1271, so holders whose accounts take real code lose this path. Direct calls by the holder still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x47dd306909fcd7cd22dfbf2548f7e43a8594b243#code) compares the result of ecrecover with the signer named in the call.
- [withdrawSingle](https://etherscan.io/address/0x47dd306909fcd7cd22dfbf2548f7e43a8594b243#code) burns from the caller itself, so a direct call needs no signature.

## Reviewer notes

### Mechanism

exec runs the signed call on the contract itself; ecrec and cmp show the signer is recovered with ecrecover and compared with the named holder; liveok and livebad show a valid signature runs and a wrong one reverts at the block; no1271a and no1271b show neither ERC-1271 selector is in the code; directsrc and directcall show the holder's own call needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: no1271a and no1271b show neither selector is in the code.
- Ruled out: a closed path: liveok shows a valid signature runs at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
