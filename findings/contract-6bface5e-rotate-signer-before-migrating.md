---
id: contract-6bface5e-rotate-signer-before-migrating
format: 2
title: Link-drop claims stop if its signing key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a listed signer moves to real code; the sender can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  code: bytecode
  code_url: https://etherscan.io/address/0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc#code
  proxy_of: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  copies: 8
  family: 0586a373a5a771d4c3aa2b815c862fe7
  upgradeable: 'no'
  admin: '0xba287dc96a7da4a2fdaac9e84d7772fb63efc643'
value:
  usd: 2619
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner and remove the old one before the sender's account moves to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  has: 73eb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d5af4
  says: the address delegates every call to the implementation code
  for:
  - notes
- id: claim
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 610e9786868686610884565b610eb35760405162461bcd60e51b815260040161043f90611b9156
  says: claim requires the claim check routine to pass
  for:
  - what
- id: sigcheck
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 6106af565b610e0e5760405162461bcd60e51b815260040161043f90611f7f56
  says: the claim check requires the signer-signature routine to pass, else INVALID_SIGNER_SIGNATURE
  for:
  - what
- id: lookup
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 6111c8565b6001600160a01b031660009081526005602052604090205460ff16
  says: the recovered address is looked up in the signer mapping at slot 5
  for:
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 5b6001868285856040516000815260200160405260405161126d9493929190611acb565b6020604051602081039080840390855afa15
  says: recovery is a static call to precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: add
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 5b6002546000906001600160a01b0316331480610ff957506001546001600160a01b031633145b6110155760405162461bcd60e51b815260040161043f90611ae9565b6001600160a01b03821661103b5760405162461bcd60e51b815260040161043f90611e02565b506001600160a01b03166000908152600560205260409020805460ff19166001908117909155
  says: addSigner, callable by the sender (slot 2) or the owner (slot 1), sets an address in the signer mapping
  for:
  - action
  - evidence-1
  - justification
- id: remove
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 5b6002546000906001600160a01b031633146104485760405162461bcd60e51b815260040161043f90611f5a565b60405180910390fd5b6001600160a01b03821661046e5760405162461bcd60e51b815260040161043f90611e02565b506001600160a01b03166000908152600560205260409020805460ff19169055
  says: removeSigner, callable by the sender only, clears an address from the signer mapping
  for:
  - action
  - evidence-1
- id: withdraw
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 5b6002546000906001600160a01b031633146104cf5760405162461bcd60e51b815260040161043f90611f5a565b60008054600101908190556002546104f7906001600160a01b0316303163ffffffff6111131656
  says: withdraw, callable by the sender only, sends the whole ETH balance to the sender
  for:
  - whose
- id: sel-add
  selector: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  fn: addSigner(address)
  says: the code has addSigner
  for:
  - notes
- id: sel-remove
  selector: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  fn: removeSigner(address)
  says: the code has removeSigner
  for:
  - notes
- id: sender
  call: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  fn: sender()(address)
  is: '0x8b3f63d1e3b8ff3ac28e0d4ab4674fe7eaac2860'
  says: the sender that manages signers and can withdraw
  for:
  - action
  - whose
- id: sendercode
  code: '0x8b3f63d1e3b8ff3ac28e0d4ab4674fe7eaac2860'
  is: empty
  says: the sender's account has no code at the block
  for:
  - notes
- id: sendernonce
  nonce: '0x8b3f63d1e3b8ff3ac28e0d4ab4674fe7eaac2860'
  is: 102
  says: the sender has sent 102 transactions, a live key
  for:
  - notes
- id: issigner
  call: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  fn: isSigner(address)(bool)
  args:
  - '0x8b3f63d1e3b8ff3ac28e0d4ab4674fe7eaac2860'
  is: true
  says: the sender is in the signer list
  for:
  - what
- id: owner
  call: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  fn: owner()(address)
  is: '0xba287dc96a7da4a2fdaac9e84d7772fb63efc643'
  says: the owner, a contract, that can also add signers
  for:
  - notes
- id: paused
  call: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  is: 1451500000000000000
  says: the address holds 1.4515 ETH
  for:
  - what
- id: claimtx
  tx: '0x3b6f02bca31999510321a5261156be5409e069529f8449ab9a40669d8865533f'
  to: '0x6bface5ec1dd1ba63d04d4ffefe12e72839659dc'
  ok: true
  says: a claim sent to this address in 2020 succeeded
  for:
  - evidence-2
- id: no1271
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector 0x1626ba7e
  for:
  - notes
- id: no1271old
  bytecode: '0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector 0x20c13b0b
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6bface5e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A link-drop clone (unverified implementation): claims pay only when the signature recovers to
    a key in the stored signer list, never through ERC-1271; the sender, a live account in that list, can add or
    remove signers by a direct call and can cancel links or withdraw without migrating: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the ecrecover result to be in the slot-5 signer mapping (lookup, rec), the sender is in it and can addSigner/removeSigner; not paused, 1.4515 ETH held"
  claims: "50cb5f651190f2635819e298a5436d41bcab6db43dc6c12e59aab9dcaf5aa95b"
related: []
---

## What happens

This link drop pays a claim only with an ECDSA signature from a key in its signer list, which holds its sender account. If that account takes real code, links it signed stop paying; an EIP-7702 delegation keeps working. It is not paused and holds 1.45 ETH.

## Evidence

- The [contract's code](https://etherscan.io/address/0xeb7bdb0a457ca7bd351638f2ebcca2a5ac75c00d#code) recovers the signer with ecrecover and looks it up in the signer list; the sender adds and removes signers.
- A [claim in 2020](https://etherscan.io/tx/0x3b6f02bca31999510321a5261156be5409e069529f8449ab9a40669d8865533f) called this address and succeeded.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0xeb7b…c00d (unverified). claim (0xab1102fb) requires not paused, then a check routine that, after expiry, balance and link-state checks, requires a signer signature: it hashes the claim fields with version, chain id and the contract address, recovers with ecrecover (precompile 1, all gas forwarded) and requires the recovered address to be set in the mapping at slot 5 (revert INVALID_SIGNER_SIGNATURE). It then recovers a receiver signature and requires it to equal the link id. addSigner (0xeb12d61e) is callable by the sender (slot 2) or the owner (slot 1, the factory) and sets the mapping; removeSigner (0x0e316ab7) is callable by the sender only and clears it. withdraw (0x3ccfd60b) sends the whole ETH balance to the sender, callable by the sender only. All three gate on msg.sender, so the sender can still call them after its own account takes real code. At the block the sender 0x8b3f…2860 is an account without code, nonce 102, and is in the signer list; the owner 0xba28…c643 is a contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for signers with real code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: a signature relied on before an on-chain check: a link holder has given nothing for its link, and the sender can withdraw the balance at any time without migrating, so this is a notice, not a rated finding.
- Ruled out: the receiver signature: it is compared with the link id, an ephemeral link key, not with a stored key.
- Ruled out: other entries of the signer list were not read: only the sender's entry is checked here; listing others needs event logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
