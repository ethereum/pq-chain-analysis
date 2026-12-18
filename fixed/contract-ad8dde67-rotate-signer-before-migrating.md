---
id: contract-ad8dde67-rotate-signer-before-migrating
format: 2
title: Elverse item mint signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop counting if the signer moves to real code; the live owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  code: bytecode
  code_url: https://etherscan.io/address/0xad8dde67c7021c23e8cc2affe5130edefa9e0481#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a9bf41bc902d7ca8339c80a73b5f3cb56a4ebc6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace the signer with setSigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  fn: name()(string)
  is: Elverse - item
  says: the contract names itself Elverse item
  for:
  - what
- id: rec
  bytecode: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) with a 128-byte input and all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  has: 6012549091506001600160a01b038083166101009092041614
  says: the recovered address is compared with the address kept in storage slot 0x12
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  slot: 18
  is: '0x000000000000000000000000c231bb63b19add229c07df825ce1de27fc96ff3201'
  says: slot 0x12 holds the signer address 0xc231bb63b19add229c07df825ce1de27fc96ff32 and a flag byte
  for:
  - evidence-1
  - what
- id: signercode
  code: '0xc231bb63b19add229c07df825ce1de27fc96ff32'
  is: empty
  says: the signer is an account with no code today
  for:
  - what
- id: signernonce
  nonce: '0xc231bb63b19add229c07df825ce1de27fc96ff32'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: setter
  bytecode: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  has: 5b6111e361216e565b60128054610100600160a81b0319166101006001600160a01b03841602179055
  says: setSigner runs the owner check, then writes a new address into the signer bits of slot 0x12
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  fn: owner()(address)
  is: '0x1a9bf41bc902d7ca8339c80a73b5f3cb56a4ebc6'
  says: the owner is 0x1a9bf41bc902d7ca8339c80a73b5f3cb56a4ebc6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x1a9bf41bc902d7ca8339c80a73b5f3cb56a4ebc6'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: lasttx
  tx: '0xf71f3fb9c051b246aef572ce4fb80ac97902067d7110d0877be28efd1ac66291'
  to: '0xad8dde67c7021c23e8cc2affe5130edefa9e0481'
  ok: true
  says: the last call in the window is a successful NFT transfer
  for:
  - notes
- id: ownernonce
  nonce: '0x1a9bf41bc902d7ca8339c80a73b5f3cb56a4ebc6'
  min: 5
  says: the owner has sent at least 5 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ad8dde67, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Elverse item mint signer must rotate before moving to real code. This Elverse item NFT contract has
    a signed mint that requires a signature from one stored signer key, checked with ECDSA. If the signer''s account
    takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the
    key with setSigner. Have the owner replace the signer with setSigner before the signer''s account takes real
    code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This Elverse item NFT contract has a signed mint that requires a signature from one stored signer key, checked with ECDSA. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- The [contract code](https://etherscan.io/address/0xad8dde67c7021c23e8cc2affe5130edefa9e0481#code) recovers a signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0x1a9bf41bc902d7ca8339c80a73b5f3cb56a4ebc6) is an ordinary account that has sent transactions and can call setSigner.

## Reviewer notes

### Mechanism

The code is unverified. The signed-mint entry point (selector 0xb3d39cc8, payable) builds a digest over the contract, chain id, caller and the call's fields, then requires a 65-byte signature, recovers it with a standard ECDSA recover (ecrecover given all remaining gas) and requires the recovered address to equal the address in bits 8 to 167 of storage slot 0x12; otherwise it reverts. State changes come after that check. setSigner (0x6c19e783) first runs the owner check, then writes a new address into those bits; setSignatureSettings (0xb9f59b57) writes the same bits plus a flag and a time window. The owner is slot 9. Under EIP-8151 the recovery returns nothing once the signer's account has real code, so the compare fails for every signature. The stored signer today is an account with no code that has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch for a signer with code: the final ERC-1271 selector is absent from the code, and the recovered address is compared directly (no1271).
- Ruled out: Key state: the stored signer is an account with no code and nonce 0, not a contract and not unset (signer, signercode, signernonce).
- Ruled out: Gas: the recovery is given all remaining gas (GAS before the staticcall), no fixed amount, so no gas finding.
- Ruled out: Use: the only call in the 90 days to the block is a plain NFT transfer, which recovers nothing (lasttx). Whether the signed mint is still used needs event logs.
- Ruled out: Direct path: the owner has a mint function without a signature (a decompiler reading of selector 0x5cbaac25, owner only); buyers' signed mint is the path this card is about.
- Ruled out: The earlier note named revokeOperatorFilterRegistry as a signer setter: it is not one (it writes a different slot).

### Questions

- Who holds the signer key 0xc231bb63b19add229c07df825ce1de27fc96ff32, and is the signed mint still in use? Both need event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
