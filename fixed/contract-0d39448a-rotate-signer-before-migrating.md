---
id: contract-0d39448a-rotate-signer-before-migrating
format: 2
title: Wallet must replace its only signer before that signer takes real code
status: candidate
severity: INFORMATIONAL
justification: The only signer stops counting once its account takes real code, and only a signed batch can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a'
  code: bytecode
  code_url: https://etherscan.io/address/0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a#code
  proxy_of: '0x1e6915c91de98a01c78033b8abc69256beb8e88d'
  copies: 11
  family: 8dc804d6c76015e0aa93b76f3d140e9c
  upgradeable: 'no'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have the signer replace its key with updateSigners, sent through execute, before its account takes real
  code.
evidence_level: bytecode
checks:
- id: signer-code
  code: '0xaa3e78e700f93c7b81553a7d7c10899ba5349bc5'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the signer's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-1
  - what
- id: issigner
  call: '0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a'
  fn: isSigner(address)(bool)
  args:
  - '0xaa3e78e700f93c7b81553a7d7c10899ba5349bc5'
  is: true
  says: that account is a stored signer of the wallet
  for:
  - evidence-1
  - what
- id: numsigners
  call: '0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a'
  fn: numSigners()(uint48)
  is: 1
  says: the wallet has one signer
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  call: '0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a'
  fn: quorum()(uint48)
  is: 1
  says: one signature is enough
  for:
  - what
- id: exec
  selector: '0x1e6915c91de98a01c78033b8abc69256beb8e88d'
  fn: execute(uint256,(uint256,uint256,address,address,uint256,bytes)[],bytes[])
  says: the code behind the wallet has execute, which takes the batches and their signatures
  for:
  - what
- id: ecrecover
  bytecode: '0x1e6915c91de98a01c78033b8abc69256beb8e88d'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the precompile at address 1 (ecrecover) with all gas, the way OpenZeppelin's ECDSA does
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x1e6915c91de98a01c78033b8abc69256beb8e88d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so it never asks a signer's code
  for:
  - evidence-2
  - justification
  - what
- id: updsig
  selector: '0x1e6915c91de98a01c78033b8abc69256beb8e88d'
  fn: updateSigners(uint48,address[],bool[])
  says: the wallet has updateSigners, which replaces the signer set
  for:
  - action
  - evidence-3
- id: onlyself
  bytecode: '0x1e6915c91de98a01c78033b8abc69256beb8e88d'
  has: '3330146106925760'
  says: updateSigners starts with CALLER == ADDRESS, so only the wallet itself can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-delegated-24m
  code: '0xaa3e78e700f93c7b81553a7d7c10899ba5349bc5'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  at: 24000000
  says: the signer was already an EIP-7702 delegation at block 24,000,000
  for:
  - what
- id: idle-balance-24m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a'
  is: 5000000000000000
  at: 24000000
  says: the wallet held the same 0.005 ETH at block 24,000,000 as at the pinned block
  for:
  - what
- id: idle-nonce0
  call: '0x0d39448a5d0eb5135b71ced5ce9ed4138ce4da1a'
  fn: isNonceUsed(uint256)(bool)
  args:
  - 0
  is: false
  says: batch nonce 0 was never used
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0d39448a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: idleness: the card never says the wallet is idle; balance and nonce unchanged since block 24,000,000,
    nonces 0 to 2 unused, 0 transactions in 90 days (checks idle-balance-24m, idle-nonce0) (the card was edited
    after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Wallet must replace its only signer before that signer takes real code. This wallet runs batches
    once enough stored signers sign with ECDSA. Its one signer''s account holds an EIP-7702 delegation, which keeps
    working. If it takes real code, its signature stops counting and the wallet cannot replace it. Its ETH is unchanged
    since block 24M; batch nonce 0 is unused. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    funds-locked, whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: the sole signer (quorum 1) is a 7702-delegated account; code uses ecrecover with no ERC-1271 and updateSigners is self-only, so a signer taking real code must rotate first."
  claims: "5719bd1971db58009667943fafcbd48ee2b0f4ad08fcc96567420c116ebdf8db"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the signer''s signature submits execute after calling the signer''s account first, whose code vouches for it; updateSigners runs inside execute, so the key is replaceable before or after the migration, and the batch runs by general calls, so nothing else locks'
related: []
---

## What happens

This wallet runs batches once enough stored signers sign with ECDSA. Its one signer's account holds an EIP-7702 delegation, which keeps working. If it takes real code, its signature stops counting and the wallet cannot replace it. Its ETH is unchanged since block 24M; batch nonce 0 is unused.

## Evidence

- [The signer's account](https://etherscan.io/address/0xaa3e78e700f93c7b81553a7d7c10899ba5349bc5) holds an EIP-7702 delegation and is the wallet's only signer.
- [The wallet's code](https://etherscan.io/address/0x1e6915c91de98a01c78033b8abc69256beb8e88d#code) recovers signatures with the ecrecover precompile and has no ERC-1271 call.
- [updateSigners](https://etherscan.io/address/0x1e6915c91de98a01c78033b8abc69256beb8e88d#code) can only be called by the wallet itself.

## Reviewer notes

### Mechanism

Unverified code (a decompiler and a disassembly were read). The address is an EIP-1167 clone of 0x1e69...8e88d, solc 0.8.13. init(uint48 quorum, address[] signers) stores the signer set (isSigner, mapping at slot 1) and a quorum; here quorum() and numSigners() are 1 and isSigner(0xaa3e78e7...9bc5) is true, set by the creating transaction. execute(uint256,(...)[],bytes[]) hashes each batch with an EIP-712 domain, recovers each signature with OpenZeppelin ECDSA (65 or 64 byte signatures, ecrecover staticcall, high-s refused) and requires a stored signer in ascending order; it then CALLs the batch items. The code has no ERC-1271 selector (0x1626ba7e). updateSigners(uint48,address[],bool[]) starts with CALLER == ADDRESS, so it runs only inside execute, i.e. with a signature that counts. The dossier shows no call to this address in 90 days; this is not stated on the card because no check reads it. The signer's account (nonce 438) already holds an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271 for signers with code: no 0x1626ba7e in the code, so a signer with real code is never asked.
- Ruled out: A direct owner call that does the same as the signed path: updateSigners and execute are the only state-changing paths read, and neither is callable without a counting signature (updateSigners is self-only).
- Ruled out: A fixed-gas call to ecrecover: the call forwards GAS (the staticcall is preceded by GAS), so no fixed amount.
- Ruled out: Ten other addresses run this clone's code; their signers and state are their own and are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
