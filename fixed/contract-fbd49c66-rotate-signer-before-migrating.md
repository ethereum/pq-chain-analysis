---
id: contract-fbd49c66-rotate-signer-before-migrating
format: 2
title: Fee-signing key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The fee key's signatures stop counting once its account takes real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  code: bytecode
  code_url: https://etherscan.io/address/0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00bd4fe83c64e81b82b1df5f8782c78debb30bcc'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setFeeAuth with a new key before the owner account, which is also the fee key, takes real code.
evidence_level: bytecode
checks:
- id: sel-collect
  selector: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  fn: sharedUserCollectFees(address,string,bytes)
  says: the contract has the function sharedUserCollectFees
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the s-value bound of an ECDSA recovery (OpenZeppelin tryRecover)
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - what
- id: compare
  bytecode: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  has: 6009549091506001600160a01b03808316911614
  says: the recovered address is compared with the address in storage slot 9
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  has: 496e76616c6964207369676e6174757265
  says: the revert text 'Invalid signature' is in the code
  for:
  - what
- id: no1271
  selector: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: setter
  selector: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  fn: setFeeAuth(address)
  says: the contract has setFeeAuth(address)
  for:
  - action
  - justification
  - what
- id: key
  storage: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  slot: '0x9'
  is: '0x00000000000000000000000000bd4fe83c64e81b82b1df5f8782c78debb30bcc'
  says: storage slot 9, the fee key, is 0x00bd4fe8...0bcc
  for:
  - action
  - evidence-2
  - what
- id: owner
  storage: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  slot: '0x0'
  is: '0x00000000000000000000000000bd4fe83c64e81b82b1df5f8782c78debb30bcc'
  says: the owner, slot 0, is the same account as the fee key
  for:
  - action
  - evidence-2
  - what
- id: setter-owner
  call: '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  fn: setFeeAuth(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: 'Ownable: caller is not the owner'
  says: a caller that is not the owner cannot call setFeeAuth
  for:
  - action
  - justification
  - what
- id: key-code
  code: '0x00bd4fe83c64e81b82b1df5f8782c78debb30bcc'
  is: empty
  says: the fee key's account has no code at the block
  for:
  - evidence-2
  - what
- id: key-nonce
  nonce: '0x00bd4fe83c64e81b82b1df5f8782c78debb30bcc'
  min: 12
  says: the fee key's account has sent at least 12 transactions
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09'
  is: '357500000000000'
  says: the contract holds 0.0003575 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fbd49c66, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: 0 calls in 90 days and about $1 held, yet the card never says the contract looks dormant;
    a dormant contract a live owner could restart must state it; direct-path could not be checked'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified fee contract (19,099 bytes, no proxy, owner and fee key are the same plain account with
    12 transactions sent, holds 0.0003575 ETH): sharedUserCollectFees(address,string,bytes) recovers the signer
    with OpenZeppelin tryRecover and requires it to equal the fee key in slot 9, which only the owner can replace
    with setFeeAuth; no ERC-1271 selector: INFORMATIONAL PQ-17 notice, candidate (unverified code). Refuter disagreed
    on two points. (1) Dormancy not stated: the card''s header says 0 transactions in 90 days (study data); that
    is the state, nothing more can be checked. (2) Direct path not ruled out: collectFees(address) and sharedCreatorCollectFees(address)
    take no signature but the author found they do not reach the recovery; the signed act is a user''s claim authorised
    by the fee key, which the key holder cannot do for the user directly, so PQ-17 not PQ-19. What those two functions
    pay and to whom was not established in unverified code; the card does not claim it.'
related: []
---

## What happens

sharedUserCollectFees recovers a signer with ECDSA and reverts unless it is the stored fee key, the owner's account. If that account takes real code its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setFeeAuth. The contract holds 0.0003575 ETH.

## Evidence

- [Contract code](https://etherscan.io/address/0xfbd49c66061ee40c6733f53a0c9ca03052cc1c09#code): sharedUserCollectFees compares the recovered ECDSA signer with the stored fee key.
- [The fee key](https://etherscan.io/address/0x00bd4fe83c64e81b82b1df5f8782c78debb30bcc) is the owner's account: a plain account with 12 transactions sent.

## Reviewer notes

### Mechanism

Unverified bytecode, read opcode by opcode. Selector 0x05b00ee9 (sharedUserCollectFees(address,string,bytes)) is the only external function whose path reaches the ecrecover precompile (a standard OpenZeppelin tryRecover with the s-malleability bound and the 'Ethereum Signed Message' prefix). The recovered address is compared with storage slot 9 and the call reverts with 'Invalid signature' on a mismatch. Slot 9 is set only by selector 0x348ef988 (setFeeAuth(address)), which reverts for any caller but the owner (slot 0). At the block slots 0 and 9 hold the same address, a plain account (no code, 12 transactions sent). No code-size branch and no ERC-1271 selector (0x1626ba7e) is in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a fee key with code: selector 0x1626ba7e is absent from the code, and the recovery has no code-size branch.
- Ruled out: A key that is unset or already a contract: slot 9 holds a plain account with 12 transactions sent.
- Ruled out: A direct path without the signature for the same act: collectFees(address) (0xa480ca79) and sharedCreatorCollectFees(address) (0x783b8d1b) take no signature and do not reach the recovery; what they pay and to whom was not established.
- Ruled out: Setter nobody can call: the owner is a live plain account (12 transactions sent) and a call from it to setFeeAuth does not revert.
- Ruled out: Breaks by itself under the change: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount is in the code.

### Questions

- Who relies on the signed path and how much ETH or tokens it can pay out? Per-user balances and the coins launched here show only in event logs; the contract holds 0.0003575 ETH and no priced token, and no transaction called it in the 90 days to the block (dossier lead, not re-run).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
