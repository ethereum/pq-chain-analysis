---
id: inftspaces-b11288c7-rotate-signer-before-migrating
format: 2
title: Inftspaces free-mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the signing account takes real code; the owner can set a fresh key, so it is a migration
  notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  name: Inftspaces
  project: inftspaces
  code: verified
  code_url: https://etherscan.io/address/0xb11288c7237765db4782dfddcc49e31bb80132b8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x602e5432614c0ff0be61a7e8c30b27fd159ffe4f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Set a fresh signer address with setMintLiveEventSigner before moving the mint-signing account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  file: contracts/inftspaces.sol
  lines:
  - 325
  - 331
  has: mintLiveEventSigner == ecrecover(
  says: the whitelist check compares the signature's recovered address with the stored signer address
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  file: contracts/inftspaces.sol
  lines:
  - 130
  - 138
  has: function mintLiveEvent(uint8 _v, bytes32 _r, bytes32 _s) onlyValidAccess(_v,_r,_s) public
  says: the free mint takes the signature and mints one token to the caller
  for:
  - what
- id: setter
  source: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  file: contracts/inftspaces.sol
  lines:
  - 189
  - 191
  has: function setMintLiveEventSigner(address adr) public onlyOwner {
  says: the owner writes the stored signer address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: resume
  source: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  file: contracts/inftspaces.sol
  lines:
  - 211
  - 214
  has: function setLiveMintingActive(bool active) public onlyOwner {
  says: the owner turns the free mint on and off
  for:
  - what
- id: cap
  source: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  file: contracts/inftspaces.sol
  line: 66
  has: uint256 public constant MAX_TOKENS = 8788;
  says: the free-mint supply cap is 8,788 and is fixed in the code
  for:
  - what
- id: team
  source: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  file: contracts/inftspaces.sol
  line: 2
  has: Copyright 2021 Inftspaces
  says: the verified source names Inftspaces as the code's copyright holder
  for:
  - project
- id: signer-zero
  call: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  fn: mintLiveEventSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the stored signer address is zero at the block: no key is set'
  for:
  - justification
  - what
- id: mint-off
  call: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  fn: isLiveMintingActive()(bool)
  is: false
  says: the free mint is switched off at the block
  for:
  - what
- id: owner-id
  call: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  fn: owner()(address)
  is: '0x602e5432614c0ff0be61a7e8c30b27fd159ffe4f'
  says: the owner that can set the signer and restart the mint
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x602e5432614c0ff0be61a7e8c30b27fd159ffe4f'
  is: empty
  says: the owner is an externally owned account, able to call the owner-only setters
  for:
  - action
  - what
- id: owner-acted
  nonce: '0x602e5432614c0ff0be61a7e8c30b27fd159ffe4f'
  min: 1
  says: the owner has sent transactions, so it is an active key
  for:
  - what
- id: counter
  storage: '0xb11288c7237765db4782dfddcc49e31bb80132b8'
  slot: '0x16'
  is: 500
  says: the mint's private supply counter stands at 500 of the 8,788 cap, so supply remains for a restarted mint
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b11288c7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFTspaces free whitelist mint (verified source): isValidAccessMessage compares the EIP-191-signed
    message''s ecrecover recovery with the stored mintLiveEventSigner (lines 318-335), replaceable only by the owner''s
    setMintLiveEventSigner; no ERC-1271 selector in the runtime code; the single precompile STATICCALL takes its
    gas from the GAS operand (no fixed-gas break). Re-rated LOW to INFORMATIONAL: PQ-17 migration notice, dormant
    — at the block the stored signer is the zero address and isLiveMintingActive is false (nothing is trusted and
    nothing mints), but the path is not closed for good: the live owner EOA (394 transactions) can set a signer
    and restart the mint into the remaining supply (private counter 500 of the fixed 8,788 cap; the refuter proved
    the counter slot). Once restarted with a signer set, the notice applies as usual; an EIP-7702 delegation keeps
    working. Author and refuter agree; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settle: line 326 compares ecrecover to the owner-replaceable stored signer; node reads confirm the dormant state and live EOA owner; runtime code recompiled byte-exact shows one ecrecover staticcall with GAS operand."
  claims: "0f66be05a214acc57849501c65ff8d81f2a20a8c301a905f998f81a70ceea76e"
related: []
---

## What happens

A caller mints a free token with a signature that recovers to a stored signer address. At the block that address is zero and the mint is off; the owner can set a signer and turn the mint back on. Once the signer's account takes real code, its signatures stop verifying until a new address is set.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xb11288c7237765db4782dfddcc49e31bb80132b8#code) recovers each signature with ecrecover and compares the result with the stored signer address.
- [setMintLiveEventSigner](https://etherscan.io/address/0xb11288c7237765db4782dfddcc49e31bb80132b8#code) writes that stored address, and only the contract's owner can call it.

## Reviewer notes

### Mechanism

mintLiveEvent(v,r,s) (lines 130-141) mints one free token to the caller, once per address, for visitors of the project's live events. Its onlyValidAccess modifier (lines 303-307) requires isValidAccessMessage(msg.sender, v, r, s) (lines 318-332): it hashes keccak256(this, msg.sender), wraps the hash in the Ethereum signed-message prefix, recovers an address with ecrecover and requires it to equal the stored mintLiveEventSigner (line 326). setMintLiveEventSigner(address) (lines 189-191) writes that slot, guarded only by Ownable's onlyOwner. The runtime code calls the ecrecover precompile once, a 128-byte staticcall whose gas operand is the GAS opcode, so the recovery forwards all remaining gas and pays the higher price under the change. State at block 26,438,999: mintLiveEventSigner() is 0x0 and isLiveMintingActive() is false, so every mintLiveEvent call reverts on the live-minting require (line 131); with the stored value zero, only a signature that fails to recover passes the whitelist. The owner 0x602e5432... (slot 11, an externally owned account with 394 transactions sent) can set a signer and call setLiveMintingActive(true) (lines 211-214); the mint's private supply counter (slot 22, after the signer slot, pinned by the owner, price, flag and string getters at slots 11-21) stands at 500 of the 8,788 cap (line 66). The unsigned mint paths are owner-only (mintLiveForAddress, mintCustomForAddress); the paid mintInftspaces is closed by saleIsActive false and maxForSale 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the precompile call: the runtime code's single ecrecover staticcall takes its gas from the GAS operand (all remaining gas), so nothing fails on activation day and no rated gas finding applies.
- Ruled out: the path closed for good: the mint is off and the signer unset, but a live owner (an externally owned account with 394 transactions sent) can set a signer and turn the mint back on, and 500 of the 8,788 tokens are minted.
- Ruled out: an ERC-1271 or code-size path for a signer that has code: none - the check is a bare ecrecover comparison (lines 318-332), and the owner's mint functions take no signature.
- Ruled out: a rated voucher finding: a whitelist voucher is re-issuable under a fresh key at any time, so no signature another party holds becomes void by the signer's move alone; the stored-key notice applies.
- Ruled out: wrong code: the state read through the getters matches the verified source's storage layout slot for slot (owner, price, the three flags, maxForSale, the two strings, the signer), so the code that runs is this source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
