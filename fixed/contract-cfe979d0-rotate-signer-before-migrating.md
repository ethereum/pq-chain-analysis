---
id: contract-cfe979d0-rotate-signer-before-migrating
format: 2
title: Vault owner must hand ownership to a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can hand its key to another address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1'
  code: bytecode
  code_url: https://etherscan.io/address/0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1#code
  proxy_of: '0x778e762ce399c20648ba9720e4c3f0bdc7f6a39e'
  copies: 7
  family: baaae3b3600bbfd536bf9788050d0ed7
  upgradeable: 'yes'
  admin: '0x6eb10e987d8ecbc7717934a62ba15a96546cce2f'
value:
  usd: 783
  basis: held
activity:
  txs_90d: 105
impact: liveness
action: Call transferOwnership and have the new owner call acceptOwnership before moving the current owner's account
  to real code.
evidence_level: bytecode
checks:
- id: ecrecover-bytecode
  bytecode: '0x778e762ce399c20648ba9720e4c3f0bdc7f6a39e'
  has: 60015afa
  says: the vault's code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: erc1271-behaves
  call: '0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: isValidSignature rejects a signature that does not recover the stored owner
  for:
  - evidence-2
  - what
- id: owner
  call: '0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1'
  fn: owner()(address)
  is: '0x6eb10e987d8ecbc7717934a62ba15a96546cce2f'
  says: the owner the vault's signature check compares the recovered address with
  for:
  - justification
  - what
- id: owner-code
  code: '0x6eb10e987d8ecbc7717934a62ba15a96546cce2f'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1'
  is: 783686178
  says: the vault holds 783.69 USDC
  for:
  - what
- id: transfer-owner
  call: '0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6eb10e987d8ecbc7717934a62ba15a96546cce2f'
  is: 0x
  says: the owner can start a transfer of ownership by a direct call
  for:
  - action
  - justification
- id: transfer-other
  call: '0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000beef'
  says: anyone else is refused
  for:
  - justification
- id: accept
  selector: '0x778e762ce399c20648ba9720e4c3f0bdc7f6a39e'
  fn: acceptOwnership()
  says: acceptOwnership is in the dispatcher for a new owner to complete the handover
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cfe979d0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-1967 proxy to an unverified vault account: isValidSignature ecrecovers (all gas) against one
    stored owner, and executor 0x7e11..7a80 relies on it in each relayed execute; the owner cannot act directly
    (its withdraw reverts Vault__NotAllowed, setPolicy is refused), so not PQ-19; it can rotate with transferOwnership/acceptOwnership
    (Ownable2Step). Moved from signer-upgrade-only to rotate-signer-before-migrating, INFORMATIONAL PQ-17. Holds
    about 784 USDC (whose open). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node at the block. The stored owner is replaceable by a direct transferOwnership/acceptOwnership, and the break needs that owner to move its own account to code, so PQ-17 INFORMATIONAL with liveness impact and a rotate-first action follows the rules."
  claims: "2973c2a540d1ff76fc74e7ab398ccd4486d0a2a354411814469986847b197c15"
related: []
---

## What happens

This vault holds about 784 USDC and checks whether its owner approved a message by recovering the signer and comparing it to the stored owner. If the owner's account takes real code, that check stops recognising its signature; an EIP-7702 delegation still works.

## Evidence

- The [vault's code](https://etherscan.io/address/0x778e762ce399c20648ba9720e4c3f0bdc7f6a39e#code) calls the ecrecover precompile with all remaining gas, once in the code.
- Calling the [vault](https://etherscan.io/address/0xcfe979d0ecc46fe702ecda8a00a4aeafa31977e1#code)'s isValidSignature with a signature that does not recover the owner returns the ERC-1271 failure value, confirming it checks the recovered address against the owner.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (slot 0x360894a1...) for unverified code at 0x778e762c. Its dispatcher includes selector 0x1626ba7e, the standard isValidSignature(bytes32,bytes), and the only ecrecover call in the runtime code (bytes 60015afa, matching the study's scan of exactly one ecrecover site) lies past that selector's jump target: it recovers the signer and compares it with the owner kept in storage slot 0, returning the ERC-1271 magic value on a match and 0xffffffff otherwise (confirmed by calling it with a non-matching signature). owner() reads 0x6eb10e98...cce2f, an account with no code and nonce 0 at the block. transferOwnership(address) (selector 0xf2fde38b) succeeds from that owner and reverts with OwnableUnauthorizedAccount for any other caller; acceptOwnership() (selector 0x79ba5097) is in the dispatcher for the new owner to complete the handover, the Ownable2Step pattern. Seven other addresses run the same code (the study's family data); this address is the family's richest and the only one checked here.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: signer-upgrade-only (the row's old issue): the owner is not replaceable only by an upgrade; transferOwnership plus acceptOwnership replace it directly, so the issue is rotate-signer-before-migrating.
- Ruled out: a stored key already with code, asked through ERC-1271 instead: the owner read at the block has no code, so this does not apply today.

### Questions

- The code is unverified: the path from isValidSignature's dispatch entry to the ecrecover call rests on the bytecode layout and the live call's result, not on verified source.
- Whose money the vault holds (the owner's own, or funds it holds for someone else) is not shown by a check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
