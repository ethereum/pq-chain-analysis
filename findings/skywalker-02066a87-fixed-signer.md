---
id: skywalker-02066a87-fixed-signer
format: 2
title: SkyWalker buyers' whitelist mints stop if the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; buyers submit the fixed owner key's signatures and cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  name: SkyWalker
  code: bytecode
  code_url: https://etherscan.io/address/0x02066a871e21e577bfce5edbe2ed8e227eb167b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep whitelist sales closed once the owner's account takes real code; the signing key cannot be replaced.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  has: 600860009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the code loads the owner address from slot 8 and compares it with the recovered signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  has: 496e76616c6964207369676e6174757265
  says: the code carries the revert reason 'Invalid signature'
  for:
  - evidence-1
- id: slot8
  storage: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  slot: '0x8'
  is: '0x0000000500031a0a00d80101939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  says: slot 8 holds the owner 0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 with both sale flags set
  for:
  - evidence-1
  - what
  - whose
- id: no-transfer
  selector: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  absent: true
  says: there is no transferOwnership function
  fn: transferOwnership(address)
  for:
  - action
  - justification
  - what
- id: no-renounce
  selector: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  absent: true
  says: there is no renounceOwnership function
  fn: renounceOwnership()
  for:
  - justification
  - what
- id: withdraw
  bytecode: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  has: 600860009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166108fc47
  says: withdraw sends the whole balance to the owner from slot 8 with a 2,300-gas stipend
  for:
  - action
  - what
  - whose
- id: ispublic
  call: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  fn: IsPublic()(bool)
  is: 'true'
  says: the public flag is on, which the whitelist mint requires to be off
  for:
  - what
- id: setbatch
  selector: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  says: setBatch(uint256,uint256,uint16,bool) exists
  fn: setBatch(uint256,uint256,uint16,bool)
  for:
  - what
- id: setbatch-write
  bytecode: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  has: 600860146101000a81548160ff021916908315150217905550
  says: a function writes the public flag (byte 20 of slot 8) from a bool argument
  for:
  - what
- id: owner-eoa
  code: '0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: mint-tx
  tx: '0xfaada93a674f043c4464009f354bedc74ccb536770a703289d97bec53e43e4a7'
  to: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  ok: true
  says: a call to whiteListMint at this address succeeded
  for:
  - evidence-2
- id: mint-log
  logs: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000008e8757a8f8275e4824637488481641be37627bd9'
  from: 16174314
  to: 16174314
  count: 1
  says: in that mint's block a token was minted to the buyer 0x8e8757a8f8275e4824637488481641be37627bd9, not the owner
  for:
  - evidence-2
  - what
  - justification
- id: wl-sel
  selector: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  says: whiteListMint(uint256,bytes) exists
  fn: whiteListMint(uint256,bytes)
  for:
  - evidence-2
- id: name
  call: '0x02066a871e21e577bfce5edbe2ed8e227eb167b4'
  fn: name()(string)
  is: SkyWalker
  says: the contract names itself SkyWalker
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02066a87, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating to fixed-signer, PQ-17, INFORMATIONAL, as the author found.
    SkyWalker''s unverified code accepts a whitelist mint only with a signature that recovers to the owner stored
    in slot 8, and no function changes that owner (no transferOwnership or renounceOwnership; every write to slot
    8 keeps the owner bytes), so the key cannot be rotated. withdraw() is the only ETH exit and pays the owner with
    a 2,300-gas transfer, so impact is funds-locked (0.0013 ETH). Whitelist mints are closed at the block (IsPublic,
    ''Sale must be active''), but the live owner (64 transactions) can reopen them with setBatch. The old Legion-sale
    template described other code. Bytecode evidence only, so it stays a candidate. The refuter agreed with no objections.
    No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered signer with the slot-8 owner; no SSTORE writes the owner bytes; whiteListMint reverts on the public flag, which owner-only setBatch can clear"
  claims: "b1551cf5a2e0452847ba72ef181ec165253ab7b4c34b8e85933cfc35664650fe"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the re-runs and my own disassembly, and the option-B ground holds: withdraw() is owner-only (CALLER compared with the slot-8 owner before a 'Must be owner.' revert) and pays the whole balance to that owner with the 2,300-gas stipend (0x08fc), so the holder sends the push itself and the card names no receive code that cannot take the stipend even warm (the owner has no code at the block); the key is truly fixed \u2014 neither transferOwnership/renounceOwnership selector nor either ERC-1271 selector is in the 18,644-byte code, and all eight slot-8 SSTORE sites write only bytes 0x14/0x15/0x1a/0x1c, never the owner bytes \u2014 so the mint stop is the PQ-17 covered case (the owner's account vouches, the signer is the loser), and the whitelist sale being off is stated with its reopen path (setBatch, live owner, nonce 64)."
  claims: "b1551cf5a2e0452847ba72ef181ec165253ab7b4c34b8e85933cfc35664650fe"
- who: "CPerezz:lead-01a252b1.Skywalker4088Fix, Claude Sonnet 4.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers send whiteListMint (mint-log: minted to sender 0x8e8757a8\u2026, not the owner), so they submit the fixed owner key's signature and cannot make it vouch (PQ-17 #3442/#3437): unfixed third-party"
  claims: "dcfeacf992faa1cd130568266e4ef72e556b7b5ffce861808e88ee6741542402"
related: []
---

## What happens

SkyWalker's whitelist mint, sent by buyers, needs a signature from the stored owner key, which no function replaces. If the owner's account takes real code, those mints stop; the buyers cannot make the owner's account vouch. The whitelist sale is off at the block; the owner can reopen it.

## Evidence

- The [runtime code](https://etherscan.io/address/0x02066a871e21e577bfce5edbe2ed8e227eb167b4#code) compares the recovered signer with the stored owner and reverts with "Invalid signature" otherwise.
- [A buyer's whitelist mint](https://etherscan.io/tx/0xfaada93a674f043c4464009f354bedc74ccb536770a703289d97bec53e43e4a7) succeeded in December 2022.

## Reviewer notes

### Mechanism

Unverified ERC721A sale, read from the runtime code and a decompilation. Storage slot 8 packs the owner address (low 20 bytes), the public flag (byte 20), the sale flag (byte 21) and uint16 batch counters. whiteListMint(uint256,bytes) (0xca6b5076) requires the sale flag on and the public flag off, hashes the request, recovers the signer with OpenZeppelin ECDSA (staticcall with all gas, no fixed amount) and requires it to equal the owner from slot 8 (code at 0x29e5), else 'Invalid signature'. whiteListMintOffChain (0xe9daf565) needs both the owner as caller and the same owner signature. Owner-only functions compare CALLER with slot 8 ('Must be owner.'). Every SSTORE to slot 8 writes only byte 0x14 (setBatch's bool), byte 0x15 (setIsSale), or the uint16 fields at 0x1a and 0x1c; none writes the owner bytes, and there is no transferOwnership or renounceOwnership selector. withdraw() sends the whole balance to the owner with a 2,300-gas stipend (0x08fc), the only ETH exit. The owner 0x939b8bb461108bc6c6bbc5176a758d5d983b8fd8 has no code and nonce 64 at the block. Buyers send whiteListMint (block 16,174,314 minted to sender 0x8e8757a8…, not the owner): they submit the fixed key's signature, so the owner's account cannot vouch (PQ-17 #3442/#3437: unfixed, third-party); impact is the mint stopping, not the ETH exit (ruling B, #3455).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the recovery staticcall forwards all gas (GAS before STATICCALL at 0x31e0), so nothing breaks with nobody migrating.
- Ruled out: An ERC-1271 or code-size path for an owner with code: the decompiled whitelist path has none; only the recovered address is compared.
- Ruled out: The old note's Legion sale template: this code is a SkyWalker ERC721A sale with no syncLegionAddresses or registry call; the signer is the owner in slot 8.
- Ruled out: A rotation setter: no function writes the owner bytes of slot 8, so the old root issue (rotate the signer) does not fit; the key is fixed.
- Ruled out: A direct path for the same act: publicMint and owner-only publicMintOffChain mint without a signature but only while public, not replacing a per-buyer whitelist mint.
- Ruled out: Path closed for good: the owner is a live account (no code, nonce 64) and setBatch can turn the public flag off again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: moved under the owners' option-B ruling (#3455): the owner's own withdrawal sends the push to itself and runs its code first, so the exit does not lock absent named receive code that cannot take the stipend even warm.
- 2026-12-21: moved back from `fixed/` after casparschwa's reading on #4107: buyers submit the owner key's signatures, so `unfixed: third-party`; impact funds-locked to liveness (the owner's own withdrawal does not lock, ruling B).