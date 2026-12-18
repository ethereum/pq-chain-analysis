---
id: contract-8443c16d-rotate-signer-before-migrating
format: 2
title: Token minter must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Minting stops if the minter's account takes real code; the owner can name another minter first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  code: bytecode
  code_url: https://etherscan.io/address/0x8443c16d1fb62fc89f76fe34845474bb38a49356#code
  copies: 1
  upgradeable: 'no'
  admin: '0x308c62431ccafde8ae24ecb9fdc2ea9f771409c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Name a different ECDSA-signing minter with setMinter before the minter's account moves to real code.
evidence_level: bytecode
checks:
- id: minter
  call: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  fn: minter()(address)
  is: '0x308c62431ccafde8ae24ecb9fdc2ea9f771409c5'
  says: the stored minter is 0x308c...09c5
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  fn: owner()(address)
  is: '0x308c62431ccafde8ae24ecb9fdc2ea9f771409c5'
  says: the owner is the same account as the minter
  for:
  - action
  - evidence-2
  - justification
- id: minter-eoa
  code: '0x308c62431ccafde8ae24ecb9fdc2ea9f771409c5'
  is: empty
  says: the minter's account has no code today, so it signs with its ECDSA key
  for:
  - action
  - what
- id: caller-cmp
  bytecode: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  has: 6008546001600160a01b0316913383900361137d57
  says: the mint function loads the minter from slot 8 and jumps to a revert unless the caller equals it
  for:
  - evidence-1
  - what
- id: recover-cmp
  bytecode: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  has: 5b6001600160a01b03160361128c57
  says: the recovered address is compared with the minter and a mismatch jumps to the 'Bad minter sig' revert
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig-msg
  bytecode: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  has: 426164206d696e74657220736967
  says: the code holds the revert text 'Bad minter sig'
  for:
  - evidence-1
- id: recover-gas
  bytecode: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  has: 60015afa
  says: the call to the recovery precompile (address 1) forwards all remaining gas
  for:
  - what
- id: set-gate
  bytecode: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  has: 6005546001600160a01b0316330361265a57
  says: the owner gate reverts unless the caller equals the address in slot 5
  for:
  - action
  - evidence-2
  - justification
- id: set-body
  bytecode: '0x8443c16d1fb62fc89f76fe34845474bb38a49356'
  has: 5b610297612646565b6001600160a01b03166102ab811515612507565b600854816001600160a01b0382167f3b0007eb941cf645526cbb3a4fdaecda9d28ce4843167d9263b536a1f1edc0f65f80a36001600160a01b0319161760085500
  says: setMinter runs the owner gate, rejects the zero address, logs the change and writes slot 8
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8443c16d, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: minor, not blocking: the contract line says ''unnamed'' while name() returns ''Deutsche Bank Treasury''
    (DBT); a reader would find it easier to identify; minor, not blocking: the evidence-2 link ends in #readContract,
    which does not exist for unverified code'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Token minter must be replaced before its account moves to real code. This token''s mint function
    needs the stored minter as caller and an ECDSA signature that recovers to that same minter. If the minter''s
    account moves to real code, that recovery fails and minting stops; an EIP-7702 delegation keeps working. Name
    a different ECDSA-signing minter with setMinter before the minter''s account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This token's mint function needs the stored minter as caller and an ECDSA signature that recovers to that same minter. If the minter's account moves to real code, that recovery fails and minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [Token bytecode](https://etherscan.io/address/0x8443c16d1fb62fc89f76fe34845474bb38a49356#code): the signature's recovered address must equal the stored minter, else 'Bad minter sig'.
- [setMinter](https://etherscan.io/address/0x8443c16d1fb62fc89f76fe34845474bb38a49356#readContract) is owner-only and writes the minter; the owner and the minter are one account today.

## Reviewer notes

### Mechanism

mintWithFullProof (selector 0xdb5a7088) loads the minter from slot 8 and reverts 'Only minter' unless the caller is it (bytes 0x04f2-0x0506). It hashes the typed data, recovers the signer with the OpenZeppelin ECDSA routine (65-byte signatures; staticcall to address 1 with all gas forwarded, 0x2a45-0x2a48) and compares it with the minter, reverting 'Bad minter sig' on a mismatch (0x06bb-0x06c9). setMinter (selector 0xfca3b5aa, 0x028f-0x02ec) calls the owner gate at 0x2646 (slot 5 must equal the caller), rejects the zero address and writes slot 8. At the block the owner and the minter are both 0x308c...09c5, an account with no code and nonce 19. A real-code minter cannot pass: the recovery of its own ECDSA signature returns nothing under EIP-8151. The owner gate checks the caller, not a signature, so owner functions keep working. A new minter must itself sign with an ECDSA key, because the call and the recovery must both give the minter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with real code: the bytecode holds no isValidSignature call in the mint path; the recovered address is compared directly with the minter (0x06bb-0x06c9).
- Ruled out: Direct path without a signature: the only mint selector is 0xdb5a7088, and the dispatcher holds no other mint; no pause function (paused() reverts).
- Ruled out: Fixed-gas recovery (PQ-14): the staticcall to address 1 forwards all gas (GAS before STATICCALL, 0x2a45-0x2a48), so no gas amount fixes it.
- Ruled out: Unused key: the minter is set (slot 8) and is an account with no code; the dossier lists a successful call to the token at block 25,898,272 and a reverted one at 25,898,824 whose reason was not read.
- Ruled out: The contract holds no ETH and no priced tokens at the block (dossier facts), so no pooled funds are at stake; the token supply is 7,000,000,000 DBT. The token is named after a bank; nothing read shows who runs it, so no project is named.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
