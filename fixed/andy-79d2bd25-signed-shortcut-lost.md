---
id: andy-79d2bd25-signed-shortcut-lost
format: 2
title: Andy's Club signed trading enable dies when the owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signed shortcut beside the owner's direct call; it stops when that account takes real code and
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  name: ANDY
  code: bytecode
  code_url: https://etherscan.io/address/0x79d2bd2586cba575c04c8653447aec7d573a0a5d#code
  copies: 2
  family: 2c2c0bccfab8c21cc14031a86489ff14
  upgradeable: 'no'
  admin: '0x7cba96646eb6d6852db35b631adc6e5040755b7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: After the owner account takes real code, use the direct owner call; replace the key first if the signed
  path must keep working.
evidence_level: bytecode
checks:
- id: sel-permit
  selector: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)
  says: the code routes enableTradingWithPermit(uint8,bytes32,bytes32), the signed path
  for:
  - what
- id: sel-direct
  selector: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  fn: enableTrading()
  says: the code routes enableTrading(), the owner-only direct twin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-rotate
  selector: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  fn: transferOwnership(address)
  says: the code routes transferOwnership(address), which replaces the stored owner
  for:
  - action
- id: fp-recover
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the precompile at address 1 to recover a signature
  for:
  - evidence-1
  - justification
  - what
- id: fp-compare
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 61172d6005546001600160a01b03169056
  says: right after the recovery the code loads storage slot 5 and compares it with the recovered address
  for:
  - evidence-1
  - what
- id: fp-invalid
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 70496e76616c6964207369676e6174757265
  says: a failed comparison reverts with 'Invalid signature'
  for:
  - what
- id: fp-msg
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 7f07e4ca7f0c414d237f9df43639d0673c51201469c22695492434205e0b759df3
  says: the signed message hashes the fixed value 'Enable Trading'
  for:
  - notes
- id: no-1271
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-shape
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 630b135d3f
  absent: true
  says: the code holds no OpenZeppelin 5.6 shifted ERC-1271 selector shape either
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: owner
  call: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  fn: owner()(address)
  is: '0x0000000000000000000000007cba96646eb6d6852db35b631adc6e5040755b7b'
  says: the owner at the block is 0x7cba96646eb6d6852db35b631adc6e5040755b7b
  for:
  - evidence-1
  - what
- id: slot5
  storage: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000000007cba96646eb6d6852db35b631adc6e5040755b7b'
  says: storage slot 5, the value the recovery is compared with, holds the same address
  for:
  - what
- id: flags
  storage: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000e'
  is: '0x0000000000000000000000000000000000000000000000000000000000010101'
  says: the flag slot the signed function writes holds 0x0101 at the block
  for:
  - evidence-2
- id: owner-code
  code: '0x7cba96646eb6d6852db35b631adc6e5040755b7b'
  is: empty
  says: 'the owner''s account has no code at the block: a plain ECDSA key controls it'
  for:
  - notes
- id: owner-nonce
  nonce: '0x7cba96646eb6d6852db35b631adc6e5040755b7b'
  is: 6
  says: 'the owner has sent transactions: a live key'
  for:
  - notes
- id: name
  call: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  fn: name()(string)
  is: Andy's Club
  says: the token is named Andy's Club
  for:
  - what
- id: symbol
  call: '0x79d2bd2586cba575c04c8653447aec7d573a0a5d'
  fn: symbol()(string)
  is: ANDY
  says: the token's symbol is ANDY
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79d2bd25, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ANDY (Andy''s Club; unverified 12,171-byte runtime, bytecode evidence, so the card files as candidate):
    the row moves from rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost (PQ-19) on the choosing rule
    - the signed act (enableTradingWithPermit, one ecrecover compared against the owner stored at slot 5) has an
    owner-only direct twin (enableTrading) performing the identical flag write, so an owner whose account takes
    real code loses only the signed way while the direct call keeps working; an EIP-7702 delegation keeps recovering.
    The flag is still clear at the block (slot 0xe = 0x0101, the 0x010000 byte unset) so the signed act remains
    open, and the owner is a live EOA. INFORMATIONAL (the row was LOW): the migration-notice shape. Corrections:
    the row''s PQ-17 was a misassignment and the card says so; ERC-1271 is ruled out in all three byte shapes (0x1626ba7e,
    0x20c13b0b, the OZ-5.6 PUSH4 0x0b135d3f form); the code family''s second same-code address is on the task''s
    copy-hunt list and the card covers only this address. Refuter agreed with no objections (a full disassembly:
    the single ecrecover site, the slot-5 compare, the identical 0x010100 flag write in both functions, no proxy,
    /bin/bash held); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks re-ran ok at block 26438999: signed enableTradingWithPermit recovers at precompile 1 vs slot 5 (live plain-key owner); owner-only enableTrading keeps the act open; no ERC-1271."
  claims: "171f211eb72c6d44efaa5c26dbf6e770218348a0d37a1336e5047a8cea67e531"
related: []
---

## What happens

Andy's Club is an Ownable ERC-20; its only signature check sits in a signed twin of owner-only enableTrading. The twin recovers the signature and accepts only the owner stored in slot 5. When that account takes real code the signed path reverts; the direct owner call keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x79d2bd2586cba575c04c8653447aec7d573a0a5d#code) recovers the signature at the precompile and accepts only the owner stored in slot 5.
- [enableTrading](https://etherscan.io/address/0x79d2bd2586cba575c04c8653447aec7d573a0a5d#code) is the owner's direct call, writes the same flag bits, and keeps the act open when the signed path dies.

## Reviewer notes

### Mechanism

enableTradingWithPermit (selector 0xa90eab8c) builds an EIP-712 domain from the token name hash (0x65e27265…), the version hash keccak('1') (0xc89efdaa…), the chain id and this contract, hashes a fixed message built from 0x7dfdbf06… and keccak('Enable Trading') (0x07e4ca7f…), and recovers the signer with one call to the precompile at address 1, forwarding all remaining gas. That call at runtime offset 0x16fe is the only precompile-1 call in the code; the two other staticcalls carry selectors 0x9015d371 and 0xad5c4648 and call other contracts in the tax-swap path. The recovered address must equal the address in storage slot 5; anything else reverts 'Invalid signature'. owner() reads slot 5, and both return 0x7cba96646eb6d6852db35b631adc6e5040755b7b at the block, an account with no code that has sent 6 transactions. On success the call writes the flag slot 14 as (x & ~0x00ffff) | 0x010100; the slot holds 0x0101 at the block. The owner-only enableTrading (selector 0x8a8c523c) performs the identical write after checking the caller against slot 5, so the same act stays open by a direct call. removeLimits (0x751039fc), also owner-only, clears the slot's low byte. transferOwnership(address) and renounceOwnership() are owner-only and write slot 5 through a shared internal setter that emits OwnershipTransferred, so the owner can replace the key before its account takes real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 ask of the signer: the code holds no final isValidSignature selector (0x1626ba7e), no legacy one (0x20c13b0b) and no OpenZeppelin 5.6 shifted selector shape (PUSH4 0x0b135d3f); after the recovery the code compares with slot 5 and reverts 'Invalid signature'.
- Ruled out: a holders' permit or a second signature path: a control-flow read of the runtime code shows only enableTradingWithPermit's path reaches the one precompile-1 call, and no permit selector is routed.
- Ruled out: a rated signature-recheck issue (PQ-15): the signature is consumed in the same call that writes the flag, and the study records no replay for this code family.
- Ruled out: a fixed gas amount (PQ-14) or a sender gas limit (PQ-18): the precompile call forwards all remaining gas, no fixed gas constant sits in the code, and no replay is recorded for the family.
- Ruled out: a closed or unset path: the owner is set, holds a plain key (no code, 6 transactions sent), and the signed function has no already-enabled guard, so the owner can still fire it or hand the key over first.
- Ruled out: implementation-only code: no proxy points here and the address answers as a live token; the study's tables list one more address with this code, which this card does not cover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
