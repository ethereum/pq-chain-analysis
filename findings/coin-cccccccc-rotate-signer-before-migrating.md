---
id: coin-cccccccc-rotate-signer-before-migrating
format: 2
title: Coin's signed mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  name: Coin
  code: verified
  code_url: https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Replace the signer with setSigner before that account takes real code, and reopen the mint only with a signer
  that has no real code.
evidence_level: source
checks:
- id: mint-entry
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  line: 36
  has: function mint(uint256 quantity, uint64 nonce, bytes calldata signature) public {
  says: mint takes a quantity, a nonce and a signature
  for:
  - what
- id: window
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  line: 37
  has: if (block.timestamp > mintEnd) revert MintClosed();
  says: 'guard: mint reverts while the block time is past the stored mint end'
  for:
  - notes
- id: mintend
  call: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  fn: mintEnd()(uint256)
  is: 1707881063
  says: the stored mint end the window compares against
  for:
  - notes
- id: mint-closed
  call: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  fn: mint(uint256,uint64,bytes)
  args:
  - 1
  - 0
  - '0x1234'
  reverts_with: '0x589ed34b'
  says: 'guard: a mint call at this block reverts MintClosed'
  for:
  - evidence-3
  - what
- id: nonce
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  lines:
  - 39
  - 40
  has: if (_mintedSeeds[id]) revert MintedAlready();
  says: 'guard: a per-sender nonce mark rejects only a repeated sender and nonce'
  for:
  - notes
- id: recover
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  lines:
  - 42
  - 43
  has: ECDSA.tryRecoverCalldata(keccak256(abi.encodePacked(quantity, nonce, msg.sender, block.chainid)), signature);
  says: mint recovers the signer from the quantity, nonce, caller and chain id
  for:
  - evidence-1
  - what
- id: signer-eq
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  line: 44
  has: if (recovered != signer) revert InvalidSignature();
  says: mint accepts the signature only when it recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero-on-fail
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 286
  - 289
  has: result := mload(xor(0x60, returndatasize()))
  says: a recovery that returns nothing yields address(0), which never equals a set signer
  for:
  - what
- id: all-gas
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 276
  - 285
  has: gas(), // Amount of gas left for the transaction.
  says: the precompile is given all gas, so no fixed gas amount can fail
  for:
  - notes
- id: setter
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  lines:
  - 87
  - 89
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner replaces the signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setmintend
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  lines:
  - 95
  - 97
  has: function setMintEnd(uint256 _mintEnd) public onlyOwner {
  says: the owner moves the mint window with setMintEnd
  for:
  - action
  - evidence-2
  - evidence-3
  - what
- id: adminmint
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: src/Fundrop/coin/Coin.sol
  lines:
  - 77
  - 80
  has: function adminMint(address to, uint256 quantity, uint64 nonce, bytes calldata signature) public onlyOwner
    {
  says: the owner mints without checking a signature
  for:
  - what
- id: adminmint-open
  call: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  fn: adminMintRevoked()(bool)
  is: false
  says: the owner's signature-free mint is not revoked
  for:
  - notes
- id: owner
  call: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  fn: owner()(address)
  is: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  says: the owner at this block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  is: 186
  says: the owner has sent 186 transactions
  for:
  - evidence-2
- id: signer
  call: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  fn: signer()(address)
  is: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  says: 'guard: the stored signer is set to this account'
  for:
  - what
- id: signer-code
  code: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  is: empty
  says: 'guard: the signer account has no code today, so a valid signature meets the check'
  for:
  - what
- id: signer-nonce
  nonce: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: no-1271
  bytecode: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
- id: no-1271-old
  bytecode: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: cap
  source: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  file: lib/ERC721A/contracts/ERC721A.sol
  lines:
  - 733
  - 799
  has: if (toMasked == 0) revert MintToZeroAddress();
  says: 'guard: _mint''s guards are a zero quantity and a zero recipient; no supply cap'
  for:
  - notes
- id: supply
  call: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  fn: totalSupply()(uint256)
  is: 2891
  says: 2,891 tokens have been minted
  for:
  - notes
- id: tx-mint
  tx: '0xd231c69869904bcc2bcb9619023442d82b5beadec9e3829bbd4c2bf0b8b890bc'
  to: '0xccccccccc9507ce17987409cc8c598733ba9b670'
  ok: true
  says: a 2024 transaction to this contract succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cccccccc, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coin''s signature-gated mint compares a recovery with one stored signer, which setSigner (onlyOwner,
    owner a live EOA with nonce 186) replaces, so the key holder rotates before its account takes real code. Re-rated
    LOW to INFORMATIONAL (migration notice, PQ-17). Dormant, not closed: mintEnd passed and a mint reverts MintClosed,
    but setMintEnd is onlyOwner; the owner''s unsigned adminMint stays open, which the card says. Refuter agreed;
    no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setSigner onlyOwner (owner live, nonce 186) writes the key the mint recovers to; mint dormant (mintEnd 2024, setMintEnd onlyOwner); adminMint unsigned is stated; no 1271"
  claims: "2f7924025612c4c480d1f4163c15d982bd51d48edfdc1ad1baadd63ed52bdcc4"
related: []
---

## What happens

Coin mints to a caller with a signature from its stored signer key. If that account takes real code, every mint fails the signature check until the owner sets a new key; an EIP-7702 delegation still works. The owner can replace the key, reopen the closed window, and mint without a signature check.

## Evidence

- [mint](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) recovers the signature with ECDSA and accepts it only when the recovered address equals the stored signer.
- [setSigner](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) and setMintEnd are owner-only; the [owner](https://etherscan.io/address/0x56d7303fb0d0781c2fbef962d7f9461bf416916f) is an account with no code that has sent 186 transactions.
- The [contract](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) rejects every mint with MintClosed at this block, and the owner can reopen the window with setMintEnd.

## Reviewer notes

### Mechanism

mint (Coin.sol, lines 36-48) is the only function that recovers a signature: it reverts while block.timestamp > mintEnd, rejects a repeated (sender, nonce) in _mintedSeeds, recovers keccak256(abi.encodePacked(quantity, nonce, msg.sender, block.chainid)) with ECDSA.tryRecoverCalldata, and reverts InvalidSignature unless the result equals the stored signer; then it sets _mintedSeeds and mints through ERC721A _mint, which rejects a zero quantity or a zero recipient and has no supply cap. tryRecoverCalldata leaves address(0) when ecrecover returns nothing (ECDSA.sol, lines 286-289), so under EIP-8151 a signer account with real code fails the comparison on every mint. setSigner and setMintEnd are onlyOwner; adminMint is onlyOwner and checks no signature. At the block mintEnd is 1707881063 and a mint call reverts MintClosed, so the signed path is dormant; the owner 0x56d7303fb0d0781c2fbef962d7f9461bf416916f is an account with no code (nonce 186, unchanged since block 20,000,000) that can reopen the window with setMintEnd and replace the signer with setSigner. No ERC-1271 selector is in the code. 2,891 tokens have been minted. A 2024 mint (tx 0xd231c69869904bcc2bcb9619023442d82b5beadec9e3829bbd4c2bf0b8b890bc) carries a 65-byte signature over (3, 0x6cae02b2c1fccf37, 0xF3A45Ee798fc560CE080d143D12312185f84aa72, 1) that recovers to the stored signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: neither isValidSignature selector is in the runtime code, and mint has no such branch.
- Ruled out: a fixed gas amount to the precompile: tryRecoverCalldata passes all gas (staticcall(gas(), 0x01, ...), ECDSA.sol lines 277-284), so no gas limit fails.
- Ruled out: a supply cap or a pause that keeps the path shut: ERC721A _mint has no supply cap (its only guards are a zero quantity and a zero recipient), and no function pauses minting.
- Ruled out: a signer that is unset or already a contract: signer() is 0xf0000e2a7aa452963272e7f934587e47bf2bab27, an account with no code and nonce 0.
- Ruled out: a user path that mints without a signature: adminMint is onlyOwner and no other function mints.
- Ruled out: a signature another party already acted on (a rated re-check): the voucher is checked in the same call that mints, and the owner can rotate the signer or shut the window at any time without migrating.
- Ruled out: closed for good: setMintEnd is onlyOwner and the owner is an account with no code that has sent transactions, so the window can be reopened; the path is dormant, not closed.
- Ruled out: a replay: the study's record lists none for this code, so the EIP-8151 failure rests on the source and not on an executed run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
