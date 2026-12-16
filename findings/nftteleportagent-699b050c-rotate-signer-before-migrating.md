---
id: nftteleportagent-699b050c-rotate-signer-before-migrating
format: 2
title: 'NFT teleport agent: replace the signer before it moves to real code'
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  name: NftTeleportAgent
  code: bytecode
  code_url: https://etherscan.io/address/0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7#code
  proxy_of: '0x2fb9dcc7a405b98ed164a453adc9c350997b603b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6bbd9624eeca5ecd89a1dcf59ef4dcfa06b14457'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignOwner before the current signer's account moves to real code.
evidence_level: executed
checks:
- id: end-bad
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0x48bbc59c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ac1280bfc4d9deaaa351d6955e60c587df7bd9ba908482996d8c787ce96d60b771ccc22bd9444033dfcb5c2c6ba3ca738cd2b48456db82952dce62063b28fb01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000b0b01'
  reverts_with: verification failed
  says: a teleport end signed by a key other than the stored signer reverts "verification failed"
  for:
  - evidence-1
  - justification
  - what
- id: end-ok
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0x48bbc59c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411ac1280bfc4d9deaaa351d6955e60c587df7bd9ba908482996d8c787ce96d60b771ccc22bd9444033dfcb5c2c6ba3ca738cd2b48456db82952dce62063b28fb01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000b0b01'
  override:
    '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  reverts_with: zero tokens
  says: with slot 4 set to a test key, that key's signed end passes the signature check and stops later, at the
    token list
  for:
  - evidence-1
  - justification
  - what
- id: cancel-bad
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0xe9b379ea000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041c39c0bc3b8e9b4d2e67205ce8258c88e85ddb36244ad9237cfd4787eb3d4e2c60d20bfcb14c4c441c35c141b443ff7c951987681875477733a186deacbc785261b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: verification failed
  says: a signed cancel start by a key other than the stored signer reverts "verification failed"
  for:
  - what
- id: cancel-ok
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0xe9b379ea000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041c39c0bc3b8e9b4d2e67205ce8258c88e85ddb36244ad9237cfd4787eb3d4e2c60d20bfcb14c4c441c35c141b443ff7c951987681875477733a186deacbc785261b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  is: 0x
  says: 'with slot 4 set to the test key''s address, the same signed cancel start succeeds at the block: the signed
    path is open'
  for:
  - what
- id: signer-slot
  storage: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  slot: '0x4'
  is: '0x000000000000000000000000231b745a63b66f799d16a25c4b40cf1bf0a19527'
  says: storage slot 4, the key the signed paths compare with, holds the signer 0x231b…9527
  for:
  - evidence-3
  - what
- id: signer
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  fn: signOwner()(address)
  is: '0x231b745a63b66f799d16a25c4b40cf1bf0a19527'
  says: signOwner() returns 0x231b…9527 at the block
  for:
  - action
  - evidence-3
- id: signer-code
  code: '0x231b745a63b66f799d16a25c4b40cf1bf0a19527'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - evidence-3
- id: no1271
  selector: '0x2fb9dcc7a405b98ed164a453adc9c350997b603b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point to ask a signer that has code
  for:
  - what
- id: owner
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  fn: owner()(address)
  is: '0xf78f1f5df075bbe8fcf18d5d0107c55704e79476'
  says: the owner at the block is 0xf78f…9476
  for:
  - evidence-2
  - justification
- id: owner-code
  code: '0xf78f1f5df075bbe8fcf18d5d0107c55704e79476'
  is: empty
  says: the owner is an account without code, not a zero or dead address
  for:
  - evidence-2
  - justification
- id: rotate-owner
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  fn: setSignOwner(address)()
  args:
  - '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  from: '0xf78f1f5df075bbe8fcf18d5d0107c55704e79476'
  is: 0x
  says: the owner's call to setSignOwner with a new key succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  fn: setSignOwner(address)()
  args:
  - '0x563bd9e11d18b6ea60c2f159f8d3062d30e8039e'
  from: '0x00000000000000000000000000000000000b0b01'
  reverts_with: 'Ownable: caller is not the owner'
  says: 'anyone else''s call to setSignOwner reverts: only the owner replaces the signer'
  for:
  - evidence-2
  - what
- id: owner-end
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0xbf437ade000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000b0b010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf78f1f5df075bbe8fcf18d5d0107c55704e79476'
  reverts_with: zero tokens
  says: the owner's unsigned teleport end with a named recipient reaches the same token-list check as the signed
    end, with no signature
  for:
  - evidence-2
  - what
- id: owner-end-other
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0xbf437ade000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f423f000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000b0b010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000b0b01'
  reverts_with: 'Ownable: caller is not the owner'
  says: the unsigned teleport end is open to the owner only
  for:
  - evidence-2
  - what
- id: version
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  fn: version()(string)
  is: NftTeleportAgent v4
  says: the code behind the proxy names itself NftTeleportAgent v4
  for:
  - name
- id: cancelend-bad
  call: '0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7'
  data: '0x47d3e94300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: verification failed
  says: the signed cancel end also reverts "verification failed" for a key other than the stored signer
  for:
  - notes
- id: owner-nonce
  nonce: '0xf78f1f5df075bbe8fcf18d5d0107c55704e79476'
  is: 1
  says: the owner's account has sent one transaction
  for:
  - notes
- id: admin-code
  code: '0x6bbd9624eeca5ecd89a1dcf59ef4dcfa06b14457'
  is: empty
  says: the proxy admin, which can upgrade the code, is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-699b050c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NftTeleportAgent EIP-1967 proxy (added for implementation 0x2fb9dcc7, unverified): ending a teleport
    or a cancel needs an ECDSA signature from the stored signOwner (no ERC-1271 path; a stub signer is refused);
    the live owner replaces it with setSignOwner and can also end any teleport or cancel unsigned, returning the
    NFT to its recipient, so nothing is lost for good (not PQ-15). Live; 262 teleports, the last start at block
    19,514,233. Re-rated LOW to INFORMATIONAL (migration notice). Stays a candidate: holdings not fully listed (the
    refuter found 2 NFTs of collection 0xede3e72d; other collections not scanned). The refuter agreed with no objections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode and override calls back each claim: ECDSA vs stored signOwner, no 1271, owner setSignOwner and unsigned end. Candidate PQ-17 INFORMATIONAL fits."
  claims: "f2bacf9bd49d047fa3e2f7bdced233557fa8263ecfdf97ed07c54c439f56cf51"
related: []
---

## What happens

This NFT bridge agent ends a teleport to the caller, and starts a cancel, when the signer it stores signs with ECDSA. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. The owner can replace the signer or act without it.

## Evidence

- [Teleport end](https://etherscan.io/address/0x2fb9dcc7a405b98ed164a453adc9c350997b603b#code) passes the signature check only for the stored signer's key; another key's signature reverts "verification failed".
- [The owner](https://etherscan.io/address/0xf78f1f5df075bbe8fcf18d5d0107c55704e79476), an account without code, can call setSignOwner and can end a teleport without a signature.
- [The signer](https://etherscan.io/address/0x231b745a63b66f799d16a25c4b40cf1bf0a19527) at the block is an account without code.

## Reviewer notes

### Mechanism

The proxy runs the unverified NftTeleportAgent v4 code. Read from its bytecode and confirmed by calls: the signed teleport end (selector 0x48bbc59c) builds a message from selector 0x1113020a, the caller, the source chain id, the teleport id and the token list, hashes it with the Ethereum signed-message prefix, requires a 65-byte signature, recovers it with ecrecover (all gas forwarded) and requires the result to equal storage slot 4 (signOwner) or reverts "verification failed". It then ends the teleport to the caller. The signed cancel start (0xe9b379ea, message selector 0xb53003ca with the two ids) uses the same check, and so does the signed cancel end (0x47d3e943). With slot 4 overridden to a test key, that key's signatures pass the check (the end then stops at "zero tokens" for an empty list; the cancel start succeeds); the stored signer's slot rejects them. The owner-only 0xbf437ade ends a teleport to a recipient it names with no signature, reaching the same token-list check; the owner (slot 0, an account without code that has sent one transaction) passes the owner check. setSignOwner is owner-only and succeeds when called by the owner. No pause guard sits on the signed paths: the override calls pass at the block, so they are open whenever the signer signs. The proxy admin 0x6bbd…4457, an account without code, can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature(bytes32,bytes) selector, and the check compares the recovered address with slot 4 only.
- Ruled out: a fixed gas amount to the precompile: the ecrecover staticcall forwards all remaining gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a signature rechecked after others relied on it: the signer's release is checked in the same call that uses it, and the owner can end any teleport to its recipient without a signature, so a signer migrating takes nothing irreversibly from a user.
- Ruled out: an unused implementation: this is the proxy in use, with its own owner, signer and 262 started teleports (teleportIdGenerator); the implementation 0x2fb9…603b alone was settled as not affected.

### Questions

- Which ERC-721 tokens does the proxy hold in escrow at block 26,438,999 (originals locked by teleports out of Ethereum)? Only Transfer logs to 0x699b050c2bcd7eddaa22bfb0362da2a79359c1f7 can list them; until then whose value is at stake stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
