---
id: contract-833bc44d-fixed-signer
format: 2
title: NFTs2Me's fixed signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the fee waiver and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3'
  name: "N2MERC721NS"
  code: verified
  code_url: https://etherscan.io/address/0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3#code
  copies: 46
  family: 'ca275994a876f68e0fe58584491b162a'
  upgradeable: 'no'
  admin: '0xdc18338fd4ca5ab6ee1fd0f7690052224dae3dea'
value:
  usd: 37
  whose: operator
  basis: held
activity:
  txs_90d: 5
impact: liveness
unfixed: third-party
action: Keep signer 0x0000...cbc9 free of real code while its signatures are needed; a 7702 delegation still works.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3'
  has: 363d3d37363d730000000000ba1808c68a4828261d14f36ccc07db5af4
  says: the clone delegates to the implementation
  for:
  - upgradeable
  - what
- id: recover-precompile
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 6020600160805f825afa
  says: STATICCALL to precompile 1 with all gas at 0x4c99
  for:
  - evidence-1
  - what
- id: not-ecrecover-56ad
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 6370a0823160601b5f525afa
  says: the STATICCALL at 0x56ad is a balanceOf call
  for:
  - notes
- id: const-compare
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 6f156d54b85de04c897356026a5ff2cbc9811415
  says: the recovered address is compared with the constant 0x...156d54b85de04c897356026a5ff2cbc9
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fee-signer-code
  code: '0x00000000156d54b85de04c897356026a5ff2cbc9'
  is: empty
  says: the constant signer has no code
  for:
  - action
  - justification
  - what
- id: caller-arg
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 331415806110ec57
  says: CALLER==argument, else jump to 0x10ec
  for:
  - notes
- id: caller-6db1
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 736db16927dbc38aa39f0ee2cb545e15efd813fb99331415611078565b
  says: '0x10ee: CALLER==0x6db1, jump to 0x1078'
  for:
  - notes
- id: target-1078
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 5b6110155761
  says: '0x1078: JUMPDEST, revert branch to 0x1015 when neither matches'
  for:
  - notes
- id: target-1015
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 5b63118cdaa760e01b
  says: 0x1015 reverts with 0x118cdaa7
  for:
  - notes
- id: no-1271
  bytecode: '0x0000000000ba1808c68a4828261d14f36ccc07db'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
- id: withdraw-owner
  call: '0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3'
  data: '0x3ccfd60b'
  from: '0xdc18338fd4ca5ab6ee1fd0f7690052224dae3dea'
  is: 0x
  says: withdraw succeeds from the collection owner
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw-other
  call: '0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3'
  data: '0x3ccfd60b'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-2
  - whose
- id: owner
  call: '0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3'
  fn: owner()(address)
  is: '0xdc18338fd4ca5ab6ee1fd0f7690052224dae3dea'
  says: the collection owner at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3'
  is: 20400000000000000
  says: the clone holds 0.0204 ETH
  for:
  - whose
- id: "who-sends"
  source: "0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3"
  file: "contracts/Common.sol"
  line: 296
  has: "function removeProtocolFee(bytes calldata signature, uint256 fee, address feeReceiver) external payable override {"
  says: "removeProtocolFee doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: r-833bc44d-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified N2M clone: the recovery compares with a constant key 0x0000...cbc9 (no code), which
    alone authorises a flag (likely the fee waiver); owner-signed mints and the owner''s withdraw keep working:
    liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (candidate). The author''s question was answered by the first
    refuter from the bytes; a second round agreed.'
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fixed platform signer's all-gas ECDSA compare, the owner-gated withdraw exercised both ways and the signer being code-less are checked at the block"
  claims: "c9b42ddd92e23240ca241c004ccfd5ce4c8065e5457683c491b71b07b7fd3976"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fee waiver (removeProtocolFee, signer must equal constant N2M_SIGNER) is the only thing lost; no deposits behind it; owner withdraw works. 15 checks ok."
  claims: "b2343c4719704f7ad06fd41a9a11ac2c4a45dab26b361f369c192fd6ea45453b"
related: []
---

## What happens

This NFTs2Me clone sets a flag, likely the fee waiver, only on an ECDSA signature from a signer fixed in its code. If that signer takes real code, creators lose the waiver and can't make it vouch. Mints the owner signed and the owner's withdraw keep working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0000000000ba1808c68a4828261d14f36ccc07db#code) recovers with all gas and compares the result with the constant 0x0000...cbc9.
- [withdraw](https://etherscan.io/address/0x833bc44d24afa21a8f9397fbf173f07dd7ea36b3#code) succeeds from the owner and reverts for anyone else.

## Reviewer notes

### Mechanism

The clone delegatecalls to 0x0000000000ba1808c68a4828261d14f36ccc07db. The recovery (STATICCALL to precompile 1 with all gas, 0x4c99) is called from function entry 0x0d9a, which compares the result only with the constant 0x00000000156d54b85de04c897356026a5ff2cbc9 and sets a flag in slot 0, and from the signed mint path (0x20a8), which accepts the constant or the collection owner. The CALLER check on 0x6db1...fb99 (0x10ee) only gates a payout function with no signature. withdraw (0x3ccfd60b) is owner-only. Amended text: creators need the key's signature and lose the fee waiver when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 46 addresses run this code.
- Ruled out: an ERC-1271 route: the selector 0x1626ba7e is absent.
- Ruled out: a direct path via 0x6db1...fb99: it only gates a payout (entry 0x1045).
- Ruled out: locked funds: withdraw succeeds from the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
