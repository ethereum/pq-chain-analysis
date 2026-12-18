---
id: contract-0229c005-signed-shortcut-lost
format: 2
title: Voters on this airdrop contract whose accounts take real code lose delegateBySig
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0229c00583f64aebdc4533272e885ac065730917'
  code: bytecode
  code_url: https://etherscan.io/address/0x0229c00583f64aebdc4533272e885ac065730917#code
  proxy_of: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: bytecode
checks:
- id: sel-dbs
  selector: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has delegateBySig
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  has: e48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf
  says: the signed message is a Delegation(address delegatee,uint256 nonce,uint256 expiry)
  for:
  - what
- id: ecrecover
  bytecode: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  has: 60015afa
  says: the recovery calls precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: any-key
  call: '0x0229c00583f64aebdc4533272e885ac065730917'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bd86e2c6140c95c254d8d0a1358b80d9b730aa3bddfabf16c00261961eace83270b9a112e9ce79be22a83dbd16569ff46f1c59284bcc3979c25f1b015efda74bf'
  is: 0x
  says: 'a delegateBySig signed by a fresh key (0x267228fC…) is accepted: no stored signer is required'
  for:
  - evidence-1
  - justification
  - whose
- id: direct
  call: '0x0229c00583f64aebdc4533272e885ac065730917'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: 0x
  says: any account can delegate by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x0229c00583f64aebdc4533272e885ac065730917'
  fn: getPastTotalSupply(uint256)(uint256)
  args:
  - '1794960000'
  is: '0'
  says: no votes exist at the block
  for:
  - what
- id: root
  call: '0x0229c00583f64aebdc4533272e885ac065730917'
  fn: merkleRoot()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the airdrop's merkle root is unset
  for:
  - what
- id: sel-delegate
  selector: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  fn: delegate(address)
  says: the implementation has a direct delegate
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xb37d21b71f5a36cbe053ec0d467742f5be279c41'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0229c005-c, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An initialized proxy (unverified implementation 0xb37d21b7, whose own row was removed as code never
    used alone) of an airdrop vote token: no stored key signs (a fresh key''s signature passes delegateBySig), so
    the row''s root issue fails; the first refuter showed delegateBySig recovers the holder''s ECDSA signature beside
    a direct delegate, with no ERC-1271 path, and I sent it back to a fresh author. Moved from signer-upgrade-only
    (LOW) to signed-shortcut-lost, INFORMATIONAL, PQ-19. Zero supply and an unset merkle root decide nothing; a
    timelock can upgrade it, so it is not closed. A candidate on bytecode. The card''s refuter agreed with every
    part.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: delegateBySig accepts any key via ecrecover with no ERC-1271 selector, and a direct delegate(address) call from any account succeeds"
  claims: "860a1a05e23aa5be0a2ce83f7a5eb669d5b7b55daae8d6d493878f5f38ffd465"
related: []
---

## What happens

Holders delegate votes by an ECDSA signature (delegateBySig) or by a direct delegate call. A holder whose account takes real code loses the signed way: there is no ERC-1271 path. An EIP-7702 delegation keeps working. At the block no votes exist and the airdrop's merkle root is unset.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x0229c00583f64aebdc4533272e885ac065730917#code) recovers the signer with ECDSA and delegates that account's votes; the code holds no isValidSignature.
- [delegate(address)](https://etherscan.io/address/0x0229c00583f64aebdc4533272e885ac065730917#code) does the same act by a direct call from any account.

## Reviewer notes

### Mechanism

Proxy (EIP-1967) to unverified implementation 0xb37d21b7 (AirdropVesting, OpenZeppelin Votes). The runtime holds one STATICCALL to precompile 0x01 (pc 12596, forwarding all gas), inside the ECDSA tryRecover at pc 0x30e4; its only caller is the wrapper at pc 0x28c4, jumped to only from pc 4278 inside delegateBySig (selector 0xc3cda520, body from pc 0x0f69), which builds the Delegation typehash, checks expiry (VotesExpiredSignature 0x4683af0e), recovers the signer, checks its nonce (InvalidAccountNonce) and delegates the recovered account's own votes. delegate(address) (0x5c19a95c) delegates msg.sender's votes directly. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code. No other function takes a signature: claim(uint256,bytes32[]) uses a Merkle proof; the merkle-root setter (0xe6e28265) checks msg.sender against a stored address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A stored signer key (the row's old claim): a signature from a fresh key (0x267228fC…) passes delegateBySig in an eth_call at the block, so the recovered address is compared with no stored key.
- Ruled out: A fixed gas amount: the one recovery forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL).
- Ruled out: An implementation never used alone: this address is an initialized EIP-1967 proxy that answers delegateBySig and delegate itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
