---
id: contract-aea4fa94-rotate-signer-before-migrating
format: 2
title: Whitelist mint stops if the owner's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner moves its account to real code, and it can hand ownership to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  label: 'Be VEE - Summer Collection: Summer Token'
  code: bytecode
  code_url: https://etherscan.io/address/0xaea4fa9451f527d5f36e65f833d88dbb56a0c264#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7077d7f5ca0acea544c25f9bf9836817f4eae416'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 126
impact: liveness
action: Transfer ownership to a key without real code before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: wlsel
  selector: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  fn: wl_mint(uint256,bytes)
  says: the code has a whitelist mint function
  for:
  - what
- id: white
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b60405164776869746560d81b60'
  says: the whitelist mint compares the stored phase with "white"
  for:
  - what
- id: pubphase
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x604051657075626c696360d01b60'
  says: the unsigned public mint compares the stored phase with "public"
  for:
  - what
- id: ownercmp
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b6000546001600160a01b03166108b36108ad33604051'
  says: the whitelist mint loads the owner from slot 0 and compares it with the signer recovered from a hash of
    the caller
  for:
  - evidence-1
  - justification
  - what
- id: wlstr
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x601860248201527f596f7520617265206e6f7420612077686974656c6973742e'
  says: a mismatch reverts with "You are not a whitelist."
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x60019060a0016020604051602081039080840390855afa158015610cfc'
  says: the signature is recovered by a STATICCALL to the precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271shift
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: onlyowner
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b6000546001600160a01b03163314610aa357'
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
  - what
- id: xfer
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b6110516113a7565b6001600160a01b038116'
  says: transferOwnership runs the owner check, then requires a nonzero new owner
  for:
  - action
  - evidence-2
  - justification
- id: phaseset
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b6060610d1b6113a7565b8151610d2e90600c'
  says: the phase setter runs the owner check, then writes the phase string in slot 0xc
  for:
  - evidence-2
  - what
- id: setmax
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b6000610dd76113a7565b50600b8190'
  says: set_max runs the owner check, then writes the cap in slot 0xb
  for:
  - what
- id: owner
  call: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  fn: owner()(address)
  is: '0x7077d7f5ca0acea544c25f9bf9836817f4eae416'
  says: the owner whose signature admits whitelist mints and who can change the phase
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7077d7f5ca0acea544c25f9bf9836817f4eae416'
  is: empty
  says: the owner's account has no code, so its signatures still recover
  for:
  - evidence-2
  - justification
  - what
- id: phase
  call: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  fn: check_phase()(string)
  is: soldout
  says: check_phase() reports "soldout" at the block, as it does whenever the cap does not exceed the supply
  for:
  - what
- id: supply
  call: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  fn: totalSupply()(uint256)
  is: 10000
  says: 10,000 tokens are minted at the block
  for:
  - what
- id: maxslot
  storage: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000002710'
  says: the mint cap at the block is 10,000, already reached
  for:
  - what
- id: soldout
  bytecode: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  has: '0x5b600754600b541161077857'
  says: the whitelist mint first requires the cap (slot 0xb) to exceed the supply (slot 7), else it reverts "Sold
    Out!"
  for:
  - what
- id: phase-slot
  storage: '0xaea4fa9451f527d5f36e65f833d88dbb56a0c264'
  slot: '0xc'
  is: '0x7075626c6963000000000000000000000000000000000000000000000000000c'
  says: the stored phase string in slot 0xc is "public", not "white"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aea4fa94-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to rotate-signer-before-migrating, INFORMATIONAL PQ-17 (candidate,
    bytecode): the whitelist mint accepts only the owner''s ECDSA signature, and the owner can transfer ownership.
    Dormant: all 10,000 minted and the stored phase is "public". The first refuter disagreed on the phase read;
    after its answer (kept as refute-before-edit.json) the card reads slot 0xc; a second refuter agreed; the card
    check accepted.'
- who: "reader-103"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show wl_mint recovering via 0x01 and comparing with the slot-0 owner, no ERC-1271; owner is codeless and can transfer; cap 10,000 = supply and phase \"public\" make it dormant"
  claims: "da0a5d633fcf5a6a0e3009b34a6c4e44aa58b77af8712c5991325e93ed615c22"
related: []
---

## What happens

This NFT lets an address mint in its whitelist phase only with the owner's ECDSA signature. All 10,000 are minted and the stored phase is "public": the mint is dormant until the owner raises the cap and sets "white". An owner with real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xaea4fa9451f527d5f36e65f833d88dbb56a0c264#code) uses ecrecover alone, never ERC-1271, and reverts "You are not a whitelist." unless the owner signed.
- The [owner](https://etherscan.io/address/0x7077d7f5ca0acea544c25f9bf9836817f4eae416), an account with no code, can transfer ownership and set the mint phase.

## Reviewer notes

### Mechanism

wl_mint(uint256,bytes) requires the supply counter (slot 7) below the cap (slot 0xb), the phase string (slot 0xc) equal to "white", fewer than 2 tokens held by the caller and a per-caller counter (slot 0xa mapping) below 2. It then recovers the signer of keccak256 of the caller's address with the precompile at 0x01, all gas forwarded, and requires it to equal the owner in slot 0; otherwise it reverts "You are not a whitelist.". It then counts the call and mints the next token to the caller. pub_mint requires the phase "public" and no signature. Owner-only functions (modifier comparing the caller with slot 0): transferOwnership, renounceOwnership, the phase setter (selector 0x9afbb8f8, writes slot 0xc), set_max (writes slot 0xb), add_wl (sets a caller's counter to 2, which blocks its signed mint) and airdrop (mints to any address in any phase, within the cap). At the block the cap and the supply are both 10,000 and the stored phase is "public" (check_phase() reports "soldout" because the cap is reached), so wl_mint reverts at its first guard; the owner, an account without code, can reopen it with set_max and the phase setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime holds neither 0x1626ba7e, nor 0x0b135d3f (its shifted form), nor 0x20c13b0b; the only external calls are the one STATICCALL to 0x01 and the onERC721Received call to the receiver.
- Ruled out: a direct twin for a whitelisted address: pub_mint opens only in the "public" phase, a different phase; the owner's airdrop is the owner's act, not the minter's, so the signed path is a trusted-signer path rather than a signed shortcut.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas.
- Ruled out: a proxy or an unused implementation: the address has no delegatecall and keeps its own owner, phase and supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
