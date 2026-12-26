---
id: contract-c5e1cc09-7702-own-key-only
format: 2
title: This account's own signatures would stop counting if it took real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; only its own move to real code voids its signatures.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5e1cc098645d0efe467a08246f244b83b8a5bbb'
  code: decompiled
  code_url: code/0xd1596a99608e02d0468c876e8ab0c639ca4d4590848f3b901f724e64d4957611.sol
  copies: 124
  family: '0x5268ab666d60e05843411ec61986b2ebbb317573e083e298b4deaca6c31e8285'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc5e1cc098645d0efe467a08246f244b83b8a5bbb'
  is: delegation
  target: '0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0'
  says: the account holds an EIP-7702 delegation to the delegate code
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: erc1271
  selector: '0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0'
  fn: isValidSignature(bytes32,bytes)
  says: the delegate code answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: self
  bytecode: '0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0'
  has: 5b6001600160a01b03163014905081611ca1
  says: in isValidSignature the recovered address is compared with the address the code runs at (ADDRESS EQ)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0'
  has: 630b135d3f60e11b
  says: the code builds the ERC-1271 magic value 0x1626ba7e that isValidSignature returns on a match
  for:
  - evidence-1
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5e1cc098645d0efe467a08246f244b83b8a5bbb'
  is: '5792911320000'
  says: the account holds 0.00000579291132 ETH at the block
  for:
  - what
  - whose
- id: tx
  tx: '0xb5edd1cba95ea53be17284e298c9ceb3e4d4dd414a72e70df0d2f660daaa8756'
  to: '0xc5e1cc098645d0efe467a08246f244b83b8a5bbb'
  ok: true
  says: a plain ETH transfer to the account succeeded at block 26,235,773
  for:
  - evidence-2
- id: nonce
  nonce: '0xc5e1cc098645d0efe467a08246f244b83b8a5bbb'
  is: 3
  says: the account has a nonce of 3, so its key has been used
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5e1cc09-x, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 delegated account whose unverified delegate code answers isValidSignature only when
    a signature recovers to the account''s own address; its other entry points are self-only or protocol callbacks.
    Nothing breaks while it stays a delegation; if the account took real code its own signatures would stop counting
    and its small ETH balance would have no exit. A PQ-20 migration notice, INFORMATIONAL (was LOW), impact funds-locked;
    a candidate on bytecode evidence. The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate 0x0a180eef isValidSignature (0x1c53) recovers once (0x23c5, GAS) and returns 0x1626ba7e only if signer == ADDRESS (0x1cdf); account holds a 7702 delegation and ETH."
  claims: "804182b6ae135476100e328e8f1904c536a2461ac857eb3365f22867109b8872"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code answers isValidSignature only when the recovered address equals the account itself. All 8 checks re-ran ok on the node at block 26,438,999."
  claims: "b656a94527e373ec45183213e534c59f998a0a2b4c31fd572a3b633448c8b633"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovery with ADDRESS (bytecode checks); the decompiled code gates other entries to self, Morpho, Balancer, PoolManager or a self-initiated Spark call"
  claims: "12bc04537c45248d7829919b462873f7c01ed8a1ed7d4b59f131d0ab448e9d81"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "c42e85176e1fe702ee7b2d7cc554a8afceb32de9f23d0358438d14a2f8d15e75"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 124 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "7a8ac0ae5758b5ac222a9797650f0adeebd78db57636224b6ae479d88483ae9c"
related: []
---

## What happens

This account delegates through EIP-7702 to code that tells other contracts a signature is valid only when it recovers to the account's own address. As a delegation this keeps working; if the account took real code, its signatures would stop counting and the ETH it holds would be locked.

## Evidence

- The [delegate code](https://etherscan.io/address/0x0a180eefac5cc5b83de45744cf64f7c7d01bdcc0#code) answers isValidSignature only when the recovered address equals the account itself.
- The [account](https://etherscan.io/address/0xc5e1cc098645d0efe467a08246f244b83b8a5bbb) holds an EIP-7702 delegation to that code and [received ETH](https://etherscan.io/tx/0xb5edd1cba95ea53be17284e298c9ceb3e4d4dd414a72e70df0d2f660daaa8756) at block 26,235,773.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x0a180eef (unverified, 12,829 bytes). Its dispatcher sends isValidSignature (0x1626ba7e) to 0x1c53, which calls a recovery routine (0x23c5) that checks s against half the curve order and calls precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x3017). At 0x1cd5 the recovered address is compared with ADDRESS; on a match and no recovery error it returns 0x1626ba7e (built as 0x0b135d3f << 1), else 0xffffffff. This is the only call to the recovery routine. Under EIP-8151 an account with a delegation still recovers, so nothing changes while the delegation stays. If the account took this logic as real code, the recovery would return nothing for its own address, so no signature it gives other contracts through isValidSignature would count; the other entry points check msg.sender (the account itself, Morpho, Balancer V3 Vault, Uniswap PoolManager, and a contract the code names Spark), not a signature, and an account with real code cannot send ordinary transactions (EIP-3607), so the ETH it holds would have no exit through this logic. The account received 0.012 ETH in a plain transfer at block 26,235,773 and holds about 0.0000058 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 597 addresses run this code.
- Ruled out: A stored or replaceable key: the disassembly of the delegate has no SLOAD or SSTORE opcode (only transient storage for a reentrancy lock), so the only key is the account itself.
- Ruled out: A fixed gas amount: the recovery is called with GAS (all remaining gas), so nothing fails under EIP-8151 with nobody migrating; the dossier lists no replays for this family.
- Ruled out: An ERC-1271 path for a signer with code: the signer is the account itself; the code asks no other contract about the signature.
- Ruled out: Other copies: the dossier counts 597 addresses running this code; each is its own account and is not covered here.
- Copies (#3670): 124 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 597, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-19: copies 597 -> 124, the in-use accounts, with their list (#3670, parithosh:01a25a43-beea).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
