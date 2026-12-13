---
id: contract-3d553709-rotate-signer-before-migrating
format: 2
title: Redeems stop if the trusted signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d5537092e25ebdac13c5f00a272853c945ac79b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Set a new key with setTrustedSigner before the current trusted signer's account takes real code.
evidence_level: bytecode
checks:
- id: router
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 5b6002546001600160a01b03163314610485
  says: the function at 0x42b requires the caller to be the address in slot 2, the router
  for:
  - what
- id: disabled
  call: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  fn: isDisabled()(bool)
  is: false
  says: 'the redeem and collect switch is off: redeem is enabled at the block'
  for:
  - what
- id: recov
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 60035461062b91168c89858561096b56
  says: redeem loads the trusted signer from slot 3 and passes it to the signature check at 0x96b
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 610a0e8286610e12565b6001600160a01b031614
  says: the check recovers an address (ECDSA at 0xe12) and compares it with EQ to the signer it was given
  for:
  - evidence-1
  - what
- id: static
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
- id: invalid
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 696e76616c6964207369676e6174757265
  says: the revert text 'invalid signature' follows a failed comparison
  for:
  - evidence-1
- id: signer
  call: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  fn: trustedSigner()(address)
  is: '0xe00663f0e1bc01ee173c14e9690e307fc69ea8fc'
  says: the stored trusted signer at the block
  for:
  - action
- id: slot3
  storage: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  slot: 3
  is: '0xe00663f0e1bc01ee173c14e9690e307fc69ea8fc'
  says: slot 3, the slot trustedSigner() reads and redeem checks against, holds the signer
  for:
  - notes
- id: signercode
  code: '0xe00663f0e1bc01ee173c14e9690e307fc69ea8fc'
  is: empty
  says: the signer's account has no code today, so it can sign
  for:
  - notes
- id: setter
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 5b6000546001600160a01b031633146106e35760405162461bcd60e51b81526004016103739061193e565b600380546001600160a01b0319166001600160a01b039290921691909117905556
  says: setTrustedSigner requires the owner (slot 0) as caller and writes the new address into slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsel
  selector: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  fn: setTrustedSigner(address)
  says: setTrustedSigner(address) is in the dispatcher
  for:
  - evidence-2
- id: owner
  call: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  fn: owner()(address)
  is: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  says: the owner who can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownerlive
  nonce: '0x02f086dbc384d69b3041bc738f0a8af5e49da181'
  min: 884
  says: the owner has sent 884 transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
- id: no1271
  bytecode: '0x3d5537092e25ebdac13c5f00a272853c945ac79b'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d553709, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified redeem contract at 0x3d553709: a stored-signer notice (PQ-17), re-rated from LOW to
    INFORMATIONAL, and kept a candidate at bytecode level. Selector 0x26320284 (redeem) accepts calls only from
    its router (slot 2, a contract) while the slot-8 disable flag is off (it is off at the block, and the runtime
    code has no writer for it). It recovers an EIP-191 signature with OpenZeppelin ECDSA, giving the precompile
    all remaining gas, and compares the result with trustedSigner in slot 3 (0xe00663f0, no code). setTrustedSigner
    (0x56a1c701, owner-only) is the only writer of slot 3, and the owner 0x02f086db is a live account without code.
    There is no ERC-1271 path and no fallback. The Merkle-proof collect path does not use the signer. whose is left
    empty: no check shows whose tokens or service are at stake. The explorer tag names no team on the card. Refuter
    agreed; verify_card accepted (--answer). No correction.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show redeem recovers with ECDSA and compares with slot 3, setTrustedSigner (owner-only) is the only writer, and the slot-8 disable flag is off"
  claims: "7034669fc51e1f3b1234ca59d29aeb0f9278d5e49ed31ffc2c7ed6308b006518"
related: []
---

## What happens

Its redeem function, callable only by its router, needs an ECDSA signature from one stored trusted signer; redeem is enabled. If that signer's account takes real code, redeems revert until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x3d5537092e25ebdac13c5f00a272853c945ac79b#code) recovers the signer with ECDSA, compares it with the stored trusted signer, else reverts "invalid signature".
- [setTrustedSigner](https://etherscan.io/address/0x3d5537092e25ebdac13c5f00a272853c945ac79b#code) lets the owner, an account without code that sends transactions, replace the signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x26320284 (code at 0x42b) first requires msg.sender == slot 2 (the router, revert 'only callable by PAI router'), then slot 8 low byte false ('redeem is disabled'), then a token-id list equal to the stored list in slot 5, then a per-address nonce in mapping slot 7 not yet used ('signature already used'), which it marks used. It then loads trustedSigner from slot 3 and calls the internal check at 0x96b (also public as 0xcffc18eb): keccak of the packed address and two uint256, wrapped in the EIP-191 'Ethereum Signed Message:\n32' prefix, recovered by OpenZeppelin ECDSA (STATICCALL to precompile 1 with all remaining gas) and compared with EQ to the signer; on mismatch it reverts 'invalid signature', else it emits an event. setTrustedSigner (0x56a1c701, code at 0x6b9) requires msg.sender == owner (slot 0) and writes slot 3; it is the only SSTORE to slot 3. The other user path, 0xca48fb80 ('collect'), uses a Merkle proof against slot 9 and moves ERC-1155 tokens with safeBatchTransferFrom from the slot-4 holder; it does not use the signer. Slot 8 has no writer in the runtime code. No fallback: unmatched selectors revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code, and the recovered address is compared with EQ only.
- Ruled out: a gas amount fixed in the code: the recovery STATICCALL forwards all remaining gas (GAS opcode), so nothing breaks with nobody migrating.
- Ruled out: a closed path: isDisabled() is false at the block, the trusted signer is set (0xe00663f0e1bc01ee173c14e9690e307fc69ea8fc, no code), and the owner is an account without code with 884 transactions.
- Ruled out: a direct path without the signature: redeem needs the router as caller and the signature; the owner has no function that does the same act. The Merkle 'collect' path is a different act.
- Ruled out: a rated finding for a signature another party relies on later: the signature is checked in the same call that uses it (relayed through the router), so this is a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
