---
id: contract-0e7e2710-rotate-signer-before-migrating
format: 2
title: Paused NFT whitelist mint stops if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed whitelist mint stops if the signer takes real code; the owner can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  code: bytecode
  code_url: https://etherscan.io/address/0x0e7e27104d19678ac61b1b846e52154252c95e87#code
  copies: 2
  family: fc4f358b9a703fe75341ad6fd55220c6
  upgradeable: 'no'
  admin: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the whitelist signer with setSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 5b6020604051602081039080840390855afa
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 600960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the address stored in slot 9
  for:
  - evidence-1
  - justification
  - what
- id: caller
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 611a9f611a993361298f565b826129e556
  says: the whitelist mint hashes the caller's address and passes it to the signature check
  for:
  - what
- id: signer
  storage: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  slot: '0x9'
  is: '0x000000000000000000000000b92f76122d51dc463178bdf7f8fc94bd683fa54b'
  says: the stored signer is 0xb92f…a54b
  for:
  - evidence-1
  - what
- id: pause
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 5b600860149054906101000a900460ff161561190857
  says: the whitelist mint first reverts when the pause byte in slot 8 is set
  for:
  - what
- id: paused
  call: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  data: '0x6ed99fbc000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: paused
  says: the whitelist mint reverts 'paused' at the block
  for:
  - what
- id: pausesetter
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 5b61144261273a565b80600860146101000a81548160ff0219169083151502179055
  says: an owner-checked function writes the pause byte in slot 8
  for:
  - what
- id: unpause
  call: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  data: '0x57d159c60000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
  is: 0x
  says: the owner can clear the pause
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: setsig
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 5b61187461273a565b80600960006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setSigner runs the owner check and writes the new signer to slot 9
  for:
  - action
  - justification
- id: ownerok
  call: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - justification
- id: notowner
  call: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xb92f76122d51dc463178bdf7f8fc94bd683fa54b'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else, the signer included, cannot call setSigner
  for:
  - justification
- id: owner
  call: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  fn: owner()(address)
  is: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
  says: the owner is 0x9c0d…c156
  for:
  - action
  - what
- id: ownercode
  code: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
  min: 215
  says: the owner has sent transactions, so its key is live
  for:
  - action
  - what
- id: no1271
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: no1271b
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector in the code
  for:
  - what
- id: tx
  tx: '0x6335592d140653faf7964c260f38a24d878df4784d2b63b64d2d6e21f013caab'
  to: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  ok: true
  says: a whitelist mint call to this contract succeeded
  for:
  - evidence-2
- id: wlslot
  storage: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  slot: '0x12'
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: slot 18 byte 0, the whitelist flag, is 0
  for:
  - what
- id: wlguard
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 5b601260009054906101000a900460ff16611a8d57
  says: the whitelist mint continues only when slot 18 byte 0 is set, else it reverts
  for:
  - what
- id: wloffstr
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 7f574c206973206f6666
  says: the code holds the revert text 'WL is off'
  for:
  - what
- id: selpause
  selector: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  fn: togglePause(bool)
  says: the code has togglePause(bool)
  for:
  - what
- id: selwl
  selector: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  fn: toggleWhitelist(bool)
  says: the code has toggleWhitelist(bool)
  for:
  - what
- id: wlsetter
  bytecode: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  has: 5b611d8261273a565b80601260006101000a81548160ff0219169083151502179055
  says: an owner-checked function writes the whitelist flag in slot 18
  for:
  - what
- id: wlowner
  call: '0x0e7e27104d19678ac61b1b846e52154252c95e87'
  data: '0x80e3f1ad0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156'
  is: 0x
  says: the owner can turn the whitelist on with toggleWhitelist(true)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e7e2710, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL candidate on bytecode: whitelist mint needs one stored signer; dormant (paused,
    whitelist off), live owner can reopen and setSigner; what-2 corrected after the refuter''s objection, refuter
    re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paused NFT whitelist mint stops if its signer key takes real code: all 25 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers this"
  claims: "634f8c82a1459851bb2f596e9ef66c0e42890459ec8b792185f84172f04bc63c"
related: []
---

## What happens

This NFT's whitelist mint needs one stored key's signature of the caller's address. It is paused, its whitelist is off and it holds no ETH; the owner can turn both on (togglePause, toggleWhitelist). If the signer's account takes real code, its signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [bytecode](https://etherscan.io/address/0x0e7e27104d19678ac61b1b846e52154252c95e87#code) recovers the signer with ecrecover and requires it to equal the stored signer 0xb92f…a54b.
- A [whitelist mint](https://etherscan.io/tx/0x6335592d140653faf7964c260f38a24d878df4784d2b63b64d2d6e21f013caab) in April 2023 succeeded with such a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (the decompiler did not resolve this function). Selector 0x6ed99fbc (uint8 amount, two words and a uint8: r, s, v) jumps to 0x18b8. It reverts 'paused' when byte 20 of slot 8 is set (0x18b9-0x18cd), checks supply, mint limit and price, reverts 'WL is off' unless byte 0 of slot 18 (whitelist flag) is set (0x1a3e-0x1a52), then hashes CALLER (0x298f) and calls 0x29e5, which calls precompile 1 with all remaining gas (0x29e9, 0x2a27-0x2a28), requires a non-zero result and returns whether it equals the address in slot 9 (0x2ab5-0x2b05). Slot 9 holds 0xb92f76122d51dc463178bdf7f8fc94bd683fa54b, the address recovered in the 2023 mints. setSigner (0x6c19e783, body 0x186c) runs the owner check at 0x273a and writes slot 9. togglePause(bool) (0x57d159c6, body 0x143a) sets the pause byte and toggleWhitelist(bool) (0x80e3f1ad, body 0x1d7a) sets the whitelist flag, both owner-only. The owner in slot 8 is the EOA 0x9c0db7b7619b13a727e22e1078bdf9dda5cfc156 with nonce 215, so it is live. At the block the mint is paused and the whitelist flag is off, so the owner must unpause and turn it on before the signed path runs again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b occurs in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (0x2a27-0x2a28), so nothing breaks with nobody migrating.
- Ruled out: the path closed for good: the pause and the whitelist flag both have owner-only setters, and the owner is a live EOA.
- Ruled out: the public mint (mintPublic) needs no signature, but it is a separate sale phase, not the same act for whitelisted callers.
- Ruled out: the dossier's single copy of this code is not named; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
