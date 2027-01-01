---
id: contract-b8448343-rotate-signer-before-migrating
format: 2
title: Collection mints stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Users cannot mint once the fixed signer takes real code; no function or upgrade can replace the key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8448343af3eac86f8ab7dc64a8353063906cbf0#code
  copies: 2
  family: '0x498d0fca5e6c061f388e55123932241c218350724002d2d3b0f9f5b2fa48891b'
  upgradeable: 'no'
  admin: '0x1db14c0e0f4479e595f71bf4937a9b6f46ef325b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new collection with a replaceable signer, or keep the signer account an EOA, before it takes real
  code.
evidence_level: bytecode
checks:
- id: mint
  selector: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: mint(bytes)
  says: the contract exposes mint(bytes), the signed mint entry point
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  slot: '0x13'
  is: '0x0000000000000000000000001db14c0e0f4479e595f71bf4937a9b6f46ef325b'
  says: storage slot 19 holds the signer address 0x1db14c0e…325b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-slot
  storage: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  slot: '0x8'
  is: '0x0000000000000000000000001db14c0e0f4479e595f71bf4937a9b6f46ef325b'
  says: storage slot 8 holds the owner, the same address at the block
  for:
  - evidence-2
  - what
- id: sig-ok
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x7ba0e2e7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000419b68f6491f150d7d5b9be2f6290773998ef39f4de8f285e54add6efd2df72d1b70919a552539f995901b46c998e8730460cf687342ce0049fd8c7ec8a97cbd361b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb8448343af3eac86f8ab7dc64a8353063906cbf0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: with slot 19 set to the signing key, mint(bytes) succeeds from the minter's address
  for:
  - evidence-2
  - justification
  - what
- id: sig-owner-fail
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x7ba0e2e7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000419b68f6491f150d7d5b9be2f6290773998ef39f4de8f285e54add6efd2df72d1b70919a552539f995901b46c998e8730460cf687342ce0049fd8c7ec8a97cbd361b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xb8448343af3eac86f8ab7dc64a8353063906cbf0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000008': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: Invalid signature
  says: setting the owner slot to the signing key instead does not make the signature pass
  for:
  - evidence-2
  - what
- id: sig-stored-fail
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x7ba0e2e7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000419b68f6491f150d7d5b9be2f6290773998ef39f4de8f285e54add6efd2df72d1b70919a552539f995901b46c998e8730460cf687342ce0049fd8c7ec8a97cbd361b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: against the stored key the test signature fails with Invalid signature
  for:
  - evidence-2
- id: owner-fn
  selector: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: transferOwnership(address)
  says: the contract has transferOwnership(address)
  for:
  - what
- id: owner-only
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: transferOwnership(address)
  args:
  - '0x000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: transferOwnership is restricted to the current owner
  for:
  - what
- id: owner
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: owner()(address)
  is: '0x1db14c0e0f4479e595f71bf4937a9b6f46ef325b'
  says: owner() returns the address stored in slot 8
  for:
  - what
- id: slot8-write
  bytecode: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  has: '0x600860006101000a8154'
  says: the packed-address write pattern for slot 8 appears in the code
  for:
  - what
- id: slot19-read
  bytecode: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  has: '0x60136000905490610100'
  says: the code reads slot 19 in the signature check
  for:
  - evidence-1
- id: slot19-no-write
  bytecode: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  has: '0x601360006101000a8154'
  absent: true
  says: the code has no packed-address write to slot 19
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa
  bytecode: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  has: '0x600060018787878760405160008152602001604052'
  says: the signature check sets up the ecrecover precompile call
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - what
- id: to-caller
  bytecode: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  has: '0x61199433600b546127ee56'
  says: mint(bytes) mints the next token id to the caller
  for:
  - what
- id: no-proxy
  storage: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-3
- id: no-upgrade
  selector: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-upgrade2
  selector: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - notes
- id: erc721
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: supportsInterface(bytes4)(bool)
  args:
  - '0x80ac58cd'
  is: true
  says: the contract implements ERC-721
  for:
  - what
- id: total-minted
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: totalMinted()(uint256)
  is: 11
  says: 11 tokens are minted at the block
  for:
  - notes
- id: total-supply
  call: '0xb8448343af3eac86f8ab7dc64a8353063906cbf0'
  fn: TOTAL_SUPPLY()(uint256)
  is: 5555
  says: the collection's total supply is 5,555 tokens
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8448343, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: the collection mints an NFT
    on an ECDSA signature compared with slot 19; no function writes slot 19 and there is no proxy or upgrade, so
    the fixed signer cannot be replaced; users send mint and cannot make the signer vouch, and warming only saves
    gas. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: mint recovers an ECDSA signature and compares it with slot 19, a stub at slot 19 makes the signature pass while the owner slot does not, and no function or upgrade writes slot 19, so the signer cannot be replaced; users mint and the signer's own account is checked, so unfixed third-party fits; no other card covers this contract."
  claims: "f7e14a42ef3d2b3c60c7d5413273d570ceff32e284ab0a570a1e0d68e147eb36"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a key planted in slot 19 mints and one planted in the owner's slot doesn't; no function writes slot 19 and there is no proxy; minting isn't sold out."
  claims: "b50d2083ccbef75c7cea718a23838ddd9ce72a0e1341fd3d495e04708e725fe2"
related: []
---

## What happens

The collection mints an NFT to a caller presenting its signer's ECDSA signature. The signer is the address in slot 19; the owner's transfer function writes slot 8 instead. If the signer takes real code, mints fail; warming only saves gas and users cannot make it vouch. EIP-7702 delegations work.

## Evidence

- The [contract's code](https://etherscan.io/address/0xb8448343af3eac86f8ab7dc64a8353063906cbf0#code) has mint(bytes) recover an ECDSA signature and compare it with the address in slot 19.
- With slot 19 replaced by the signing key, a call from the minter's address succeeds; replacing the owner slot instead leaves the signature failing ([contract](https://etherscan.io/address/0xb8448343af3eac86f8ab7dc64a8353063906cbf0#code)).
- No function writes slot 19 and the [contract](https://etherscan.io/address/0xb8448343af3eac86f8ab7dc64a8353063906cbf0#code) has no upgrade function, so its signer cannot be replaced.

## Reviewer notes

### Mechanism

mint(bytes) (selector 0x7ba0e2e7, body at bytecode offset 0x175c) requires totalMinted + 1 <= TOTAL_SUPPLY and block.timestamp >= the timestamp in slot 18. It hashes abi.encodePacked(msg.sender, mintedInPhase[slot14][msg.sender]) (the nested mapping is at slot 20, keyed by the phase in slot 14), applies the Ethereum signed message prefix, recovers the signer through the ECDSA helper (STATICCALL to the ecrecover precompile at offset 0x3b31) and compares the recovered address with the address read from storage slot 19 (offset 0x1804). On a match, when the time check holds, it requires the caller's count in the phase to be zero, increments that count and totalMinted, and mints the next token id (slot 11) to msg.sender. Slot 19 is read nowhere else and no SSTORE writes it; the owner slot 8 is written by transferOwnership (offset 0x2c0a). The contract has no proxy and no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code never calls isValidSignature on the signer (no 0x1626ba7e or 0x20c13b0b constant in the code); the mint path only calls the ecrecover precompile.
- Ruled out: A rotatable key: transferOwnership writes only slot 8; overriding slot 8 to the signing key does not make the signature pass, while overriding slot 19 does. All 19 SSTORE sites write slots 8, 9, 11, 12, 14, 16, 17 and mappings at slots 2, 3, 4, 5, 10, 20; none writes slot 19, and the only PUSH1 0x13 in the code is the slot-19 read in mint(bytes).
- Ruled out: Upgrade path: no DELEGATECALL opcode, the EIP-1967 implementation slot is empty, and upgradeTo/upgradeToAndCall selectors are absent.
- Ruled out: The signer is a live EOA at the block (no code, nonce 86), the same address as the owner; the contract's tool-read value is 0 USD (0 ETH, 0 priced tokens).
- Ruled out: Other entry points: the owner-only mint functions and the external module in slot 9 do not read slot 19; only mint(bytes) reads it.
- Ruled out: Fixed gas: mint(bytes) forwards all gas to the ecrecover call (GAS before STATICCALL at offset 0x3b31), so no fixed-gas finding.
- Ruled out: No real failing transaction or replay is cited; the dossier has none for this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
