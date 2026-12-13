---
id: parlaycoresimple-e6619ce7-rotate-signer-before-migrating
format: 2
title: Token launcher stops creating tokens if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can install a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  name: ParlayCoreSimple
  code: verified
  code_url: https://etherscan.io/address/0xe6619ce735732e6e6f5a06b738b6075066f40125#code
  copies: 1
  admin: '0x4000e0ecb37a3917b93f82cea2dcf0052da480ed'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  has: 6006546001600160a01b0390811691160361069057
  says: the recovered address is compared with the signer in slot 6 and a mismatch jumps to the revert at 0x690
  for:
  - evidence-1
  - justification
  - what
- id: revert-text
  bytecode: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  has: 5061726c6179436f72653a20696e76616c6964207369676e6174757265
  says: 'the revert at 0x690 carries the reason ParlayCore: invalid signature'
  for:
  - evidence-1
  - what
- id: signer
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  fn: signer()(address)
  is: '0x2ac054fd7760160a8087262f4a1d228b6292ad58'
  says: the stored signer at the block
  for:
  - evidence-2
  - what
- id: signer-then
  storage: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  slot: 6
  is: '0x2ac054fd7760160a8087262f4a1d228b6292ad58'
  at: 20331930
  says: the same signer key was stored at the July 2024 launch
  for:
  - evidence-2
- id: launch-tx
  tx: '0xa7242f7a307806bfda4b22850c831a08355158596c0aae6330a25d8583d90351'
  to: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  ok: true
  says: a createToken call with a signed request succeeded
  for:
  - evidence-2
- id: set-store
  bytecode: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  has: 600680546001600160a01b0319166001600160a01b039290921691909117905500
  says: setSigner writes its argument into slot 6, the signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-owner
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x4000e0ecb37a3917b93f82cea2dcf0052da480ed'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: set-other
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x2ac054fd7760160a8087262f4a1d228b6292ad58'
  reverts_with: '0x118cdaa7'
  says: any other caller, the signer included, is refused as not the owner
  for:
  - evidence-3
  - justification
- id: owner
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  fn: owner()(address)
  is: '0x4000e0ecb37a3917b93f82cea2dcf0052da480ed'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-live
  nonce: '0x4000e0ecb37a3917b93f82cea2dcf0052da480ed'
  is: 34
  says: the owner account has sent 34 transactions
  for:
  - action
  - evidence-3
- id: domain
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - ParlayCoreSimple
  - '1'
  - 1
  - '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract names itself ParlayCoreSimple in its signing domain
  for:
  - name
- id: fee
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  fn: etherFeeBalance()(uint256)
  is: 1000000000000000
  says: the contract records 0.001 ETH of collected fees
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  is: 1000000000000000
  says: the contract holds 0.001 ETH, the fee balance
  for:
  - whose
- id: withdraw-other
  call: '0xe6619ce735732e6e6f5a06b738b6075066f40125'
  data: '0x73df6162'
  from: '0x2ac054fd7760160a8087262f4a1d228b6292ad58'
  reverts_with: '0x118cdaa7'
  says: withdrawEtherFee is refused to anyone but the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e6619ce7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, with the reader''s correction. The ParlayCoreSimple launcher 0xe6619ce7 creates a token only
    for a request whose recovered ECDSA signer equals the signer in slot 6 (ParlayCoreSimple.sol lines 171-172;
    all gas, no ERC-1271); the owner (no code, 34 transactions) can replace it with setSigner (lines 442-443): PQ-17
    migration notice, INFORMATIONAL. The 0.001 ETH is the owner''s fees. The refuter agreed. Its source was verified
    after the card was written, and the card check rejected the ''unverified'' wording; the reader replaced it.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createToken requires recover==signer (ParlayCoreSimple.sol:171-172), no ERC-1271 or other launch path; owner-only setSigner (:442) live per set-owner/owner-live; checks pass"
  claims: "d6a24e682a1e35ab94e9ed5f8a9daf52ded584e0b721416d83143e8ae23d5862"
related: []
---

## What happens

This token launcher creates a token only when the request carries an ECDSA signature from one stored signer key. If that signer's account moves to real code, new launches fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xe6619ce735732e6e6f5a06b738b6075066f40125#code) recovers the signer with ecrecover and reverts "invalid signature" unless it equals the stored signer.
- A [launch in July 2024](https://etherscan.io/tx/0xa7242f7a307806bfda4b22850c831a08355158596c0aae6330a25d8583d90351) succeeded with a request signed by the same stored signer key.
- Only the [owner](https://etherscan.io/address/0x4000e0ecb37a3917b93f82cea2dcf0052da480ed), an account that has sent transactions, can call setSigner to replace the key.

## Reviewer notes

### Mechanism

Verified source ParlayCoreSimple.sol, also read from the bytecode. createToken (0xf8848346) builds an EIP-712 digest (0x1901 prefix, domain ParlayCoreSimple v1), recovers it with the OpenZeppelin tryRecover routine, which calls the precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL at 0x1d97), then loads slot 6 (signer) and compares it with the recovered address (0x2a7-0x2bb); on mismatch it jumps to 0x690 and reverts "ParlayCore: invalid signature". After the check it CREATEs the token. setSigner (0x6c19e783) passes the Ownable check at 0x1b2e (slot 0 must equal CALLER, else OwnableUnauthorizedAccount 0x118cdaa7) and writes the argument into slot 6 (0x123b-0x125b). At the block the signer is 0x2ac0...ad58, an account with no code and nonce 0, and the owner is 0x4000...80ed, an account with no code and nonce 34. The contract holds 0.001 ETH, equal to etherFeeBalance, which only the owner can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the only recovery is the single ecrecover call, compared directly with slot 6, with no other call in that path.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS before STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: an unset or dead key: slot 6 holds 0x2ac054fd7760160a8087262f4a1d228b6292ad58 at the block and held the same key at the July 2024 launch; the owner is an account with no code that has sent 34 transactions.
- Ruled out: a proxy: the code is not a proxy and no copies of it are known; the dossier lists no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
