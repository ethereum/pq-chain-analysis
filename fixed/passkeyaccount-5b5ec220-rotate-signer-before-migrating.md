---
id: passkeyaccount-5b5ec220-rotate-signer-before-migrating
format: 2
title: Passkey wallet's secondary ECDSA key stops counting if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if the key holder''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  name: PasskeyAccount
  code: verified
  code_url: https://etherscan.io/address/0xeca8076dd2f67e408daf89196a322d9459f25dd4#code
  proxy_of: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  copies: 3
  family: 83cdbd4ac0c11c397c537cff6d132eac
  upgradeable: 'yes'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the secondary signer with updateSecondarySigner before that key's account moves to real code.
evidence_level: source
checks:
- id: entrypoint
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet trusts ERC-4337 EntryPoint v0.6
  for:
  - what
- id: signer
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  fn: secondarySigner()(address)
  is: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  says: the stored secondary ECDSA key at the block
  for:
  - evidence-1
  - what
- id: passkey
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0xcedf9e03'
  is: '0xc87b6ac83aa6c18e652c18b9ab87c24c8fa175fbd429b3c76acdfd739964f0afb22d207703161e67981179f9b59fcf1692f7c7cac30e9a617ab0a096eacdb56f'
  says: passkeyPublicKey() returns the wallet's P-256 public key
  for:
  - what
- id: rotate-self
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0x94bac241000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  is: 0x
  says: updateSecondarySigner succeeds when the wallet calls itself
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-other
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0x94bac241000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  reverts_with: only passkey owner
  says: any other caller, the secondary key's own address included, is refused
  for:
  - action
  - evidence-3
  - what
- id: rotate-via-op
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0xb61d27f60000000000000000000000005b5ec220037eaa52d026e731dd3a37b888eecc7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002494bac241000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: an operation run by the EntryPoint can make the wallet call updateSecondarySigner on itself
  for:
  - action
  - justification
  - what
- id: registry-ok
  call: '0x96b47fb025fe2cdc18a64e18248d7d01113c04bc'
  data: '0x6e573eee0000000000000000000000005b5ec220037eaa52d026e731dd3a37b888eecc7e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002494bac241000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the registry allows the wallet's call to updateSecondarySigner on itself, also in secondary-signer mode
  for:
  - action
- id: signer-nonce
  nonce: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  is: 0
  says: the secondary key has never sent a transaction
  for:
  - notes
- id: signer-code
  code: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  is: empty
  says: the secondary key's account has no code at the block
  for:
  - notes
- id: op-tx
  tx: '0xff0e9c6103c27fa1dffd3a77ea9ae53993d329f3246cc27a8da1a89b8878a384'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the handleOps transaction carrying the wallet's operation succeeded
  for:
  - evidence-2
- id: op-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x6b77fbfe053969125f589a84e8419edb80c68d08f3325ef7e0b7d46ed9e6b3e8'
  - '0x0000000000000000000000005b5ec220037eaa52d026e731dd3a37b888eecc7e'
  from: 24332485
  to: 24332485
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: the EntryPoint reports this wallet's operation, nonce 0, as successful
  for:
  - evidence-2
- id: op-sig
  call: '0x0000000000000000000000000000000000000001'
  data: '0x03a48d4391fd41260c7fb89a83d90c1a7a0fe81e382b8f29aa8cac4574d48c95000000000000000000000000000000000000000000000000000000000000001b77c01f100fefaa29aed2cf6bca92e6c241d83f859e87389596b027149218ca0b519a5cda3d6f1386b53cf5e500dbfcda6fe19b79e45019e6e1287f0b63a056bd'
  is: '0x0000000000000000000000007dbee31f35260789c9c526598d1b9a8d3a1b403a'
  says: the operation's 65-byte signature, over the eth-signed userOpHash 0x6b77fbfe..., recovers the stored secondary
    key
  for:
  - evidence-2
- id: src-branch
  source: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  file: PasskeyAccount.sol
  lines:
  - 136
  - 138
  has: if (userOp.signature.length == 65) { _isSecondarySignerTx = true; return _validateSecondarySignature(userOp,
    userOpHash);
  says: a 65-byte signature is checked as the secondary signer's
  for:
  - evidence-1
  - justification
  - what
- id: src-recover
  source: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  file: PasskeyAccount.sol
  lines:
  - 174
  - 176
  has: 'address recovered = ECDSA.recover(hash, userOp.signature); return (recovered == secondarySigner) ? 0 : SIG_VALIDATION_FAILED;'
  says: the secondary signature counts only when ECDSA recovery returns the stored key; no ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: src-passkey
  source: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  file: PasskeyAccount.sol
  line: 274
  has: return P256.verifySignature(messageHash, r, s, publicKeyX, publicKeyY);
  says: any other signature is a WebAuthn passkey checked with P-256, not ecrecover
  for:
  - what
- id: src-rotate
  source: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  file: PasskeyAccount.sol
  lines:
  - 290
  - 292
  has: function updateSecondarySigner(address newSigner) external onlyPasskeyOwner { address oldSigner = secondarySigner;
    secondarySigner = newSigner;
  says: updateSecondarySigner replaces the stored key, for the wallet's own calls only
  for:
  - evidence-3
  - what
- id: src-only-self
  source: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  file: PasskeyAccount.sol
  line: 83
  has: require(msg.sender == address(this), "only passkey owner");
  says: onlyPasskeyOwner admits only the wallet calling itself
  for:
  - evidence-3
  - what
- id: name
  source: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  file: PasskeyAccount.sol
  line: 23
  has: contract PasskeyAccount is BaseAccount
  says: the verified implementation is named PasskeyAccount
  for:
  - name
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "trusted-entrypoint"
  call: "0x5b5ec220037eaa52d026e731dd3a37b888eecc7e"
  fn: "entryPoint()(address)"
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: "the account trusts EntryPoint v0.6"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  data: "0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.6 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b5ec220, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-51, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, corrected by the reader after the gate''s refusal on #1291: the implementation 0xeca8076d was
    verified on Etherscan and Blockscout after filing, as PasskeyAccount. The card now cites the verified source
    (PasskeyAccount.sol lines 136-138 the 65-byte branch, 174-176 ECDSA.recover compared with secondarySigner, 274
    the P-256 passkey path, 83 and 290-292 updateSecondarySigner for the wallet''s own calls only) in place of the
    bytecode reads, with code verified, evidence source and the name PasskeyAccount backed by line 23. The source
    matches what the bytecode showed; the judgment, rating and the refuter''s agreement are unchanged.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PasskeyAccount.sol:136-176 compares ECDSA.recover with stored secondarySigner, no ERC-1271; updateSecondarySigner (290, onlyPasskeyOwner 83) rotates it; node checks and Jan 28 op hold"
  claims: "5d4758f9e44c62477fc53c19619bac23bc7f431d4a53bc9f05224c927574dd43"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "b241c2b11484ae2daa15c204a5287d706984b19e9fc056b003ebc70882851bf4"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the key holder signs the operation and can send EntryPoint v0.6 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The key holder signs for its own account and can send handleOps itself on EntryPoint v0.6, so its wallet vouches first: covered."
  claims: "25f7b5d011415f22da5a616ba2819d701b6a303b77d0fe51dda74da5f2094add"
related: []
---

## What happens

This wallet accepts operations signed by its passkey or by one stored secondary ECDSA key. If that key's account takes real code, its holder can send the operation itself through EntryPoint v0.6 and vouch first; the passkey still signs, and the wallet can replace the key.

## Evidence

- The [verified wallet code](https://etherscan.io/address/0xeca8076dd2f67e408daf89196a322d9459f25dd4#code) (PasskeyAccount.sol lines 136-176) recovers a 65-byte signature with ECDSA and compares it with the stored secondary signer.
- An [operation](https://etherscan.io/tx/0xff0e9c6103c27fa1dffd3a77ea9ae53993d329f3246cc27a8da1a89b8878a384) of this wallet signed with the secondary key succeeded on 28 January 2026.
- updateSecondarySigner on the [wallet](https://etherscan.io/address/0x5b5ec220037eaa52d026e731dd3a37b888eecc7e#code) reverts with 'only passkey owner' unless the wallet calls itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for PasskeyAccount at 0xeca8076d (verified on Etherscan and Blockscout on 2026-12-10, after the card was first written from the bytecode; the source matches what the bytecode showed). validateUserOp (0x3a871cdd), callable only by EntryPoint v0.6, branches on the signature length. A 65-byte signature sets a flag in slot 3 to 1, loads secondarySigner from slot 0 (bits 16-175), recovers the eth-signed userOpHash with ecrecover (precompile 0x01, all gas forwarded) and compares; any other signature clears the flag and is checked as a WebAuthn passkey: SHA-256 and a staticcall to the P-256 verifier 0xc2b78104. execute and executeBatch, callable only by EntryPoint, ask the registry 0x96b47fb0 whether a target is whitelisted when the flag is set; at the block the registry answers true for a call by the wallet to itself. updateSecondarySigner (0x94bac241) requires msg.sender to be the wallet and writes the new key. So a passkey-signed operation, or one signed by the secondary key itself, can replace the key. The operation in the cited transaction (userOpHash 0x6b77fbfe…) carries a 65-byte signature that recovers 0x7dbee31f, the stored key, and its UserOperationEvent reports success. The key holder can send handleOps itself on EntryPoint v0.6, which takes a caller with code, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: every call in the code, the ecrecover staticcall included, forwards GAS (60015afa).
- Ruled out: an ERC-1271 path for a secondary key with code: the recovered address is only compared with the stored key.
- Ruled out: a lock of funds: the passkey path does not use ecrecover and keeps working, so the wallet's money stays reachable.
- Ruled out: a key already unusable: the secondary key 0x7dbee31f has no code and has never sent a transaction at the block.
- Ruled out: a fault that breaks by itself: no replay is listed for this code, and the account was not called in the 90 days to the block.

### Questions

- Who holds the secondary key 0x7dbee31f35260789c9c526598d1b9a8d3a1b403a: the wallet's user, or the service whose factory (0xd4cb158f…) deployed the wallet and set it at creation?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
