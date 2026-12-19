---
id: clonexai-460c9817-fixed-signer
format: 2
title: CloneXAI signed mints stop if its fixed signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the free-mint key moves to real code that does not answer ERC-1271; no function can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  name: CloneXAI
  code: verified
  code_url: https://etherscan.io/address/0x460c98172d107e104b7d63f4dd935d025407cf04#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf6c0872e060bd54b26fef0315aa728d996a5b88b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 106
impact: liveness
action: Make the free-mint key's new code answer ERC-1271, or keep its delegation, before that account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  is: contract
  bytes: 9704
  says: the address runs 9,704 bytes of contract code at the block, not a proxy
  for:
  - notes
- id: teamintsel
  selector: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: TeamMint(bytes,uint256,uint256)
  says: the team mint's selector is in the runtime code at the address
  for:
  - evidence-1
  - what
- id: teamint
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  lines:
  - 61
  - 66
  has: function TeamMint(bytes calldata _signature, uint256 _nftIndex, uint256 _quantity) external payable
  says: 'guard: TeamMint carries no sale, supply or tx.origin modifier'
  for:
  - evidence-1
  - what
- id: teamintbody
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  lines:
  - 62
  - 63
  has: 'require(_verify(_hash(msg.sender, _nftIndex, _quantity), _signature, false), "Team NFT: Invalid Claiming!");'
  says: the team mint needs a signature over the caller, the index and the quantity
  for:
  - evidence-1
  - what
- id: verify
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  lines:
  - 147
  - 155
  has: return SignatureChecker.isValidSignatureNow(FREE_MINT_SIGNER, digest, signature);
  says: the team mint checks the signature against FREE_MINT_SIGNER through SignatureChecker
  for:
  - action
  - evidence-2
  - what
- id: ecdsafirst
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 33
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: ECDSA is tried first, so a plain ECDSA signature counts for an account with no code
  for:
  - justification
  - what
- id: erc1271
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 38
  has: signer.staticcall(
  says: after ECDSA, the signer's account is asked for an ERC-1271 answer
  for:
  - action
  - justification
  - what
- id: decl
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  lines:
  - 20
  - 21
  has: address FREE_MINT_SIGNER = 0x48bC580268e23Be79A18DeCFb0716EF803a75946;
  says: the free-mint signer is written where it is declared; the file writes it nowhere else
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signerslot
  storage: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  slot: '0xa'
  is: '0x00000000000000000000000048bc580268e23be79a18decfb0716ef803a75946'
  says: storage slot 10 holds the free-mint signer at the block
  for:
  - evidence-2
  - justification
  - what
- id: wlsigner
  storage: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  slot: '0x9'
  is: '0x000000000000000000000000910bbde1ed26cca5858bcb2358ee4b0411ec61b8'
  says: storage slot 9 holds the whitelist signer, fixed the same way
  for:
  - notes
- id: nosetter
  selector: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: setSigner(address)
  absent: true
  says: no setSigner function is in the runtime code
  for:
  - what
- id: signercode
  code: '0x48bc580268e23be79a18decfb0716ef803a75946'
  is: empty
  says: the free-mint signer is an account with no code at the block
  for:
  - justification
- id: noproxy
  storage: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'guard: the EIP-1967 implementation slot is empty, so no upgrade can change this code'
  for:
  - what
- id: sale
  call: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: saleIsActive()(bool)
  is: false
  says: 'guard: the sale flag is off at the block; the owner can switch it on'
  for:
  - notes
- id: supply
  call: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: totalSupply()(uint256)
  is: 8001
  says: 'guard: supply is 8001 at the block, above the cap'
  for:
  - evidence-3
  - what
- id: cap
  call: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: MAX_SUPPLY()(uint256)
  is: 8000
  says: 'guard: the cap is 8000'
  for:
  - evidence-3
  - what
- id: compliance
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  lines:
  - 54
  - 59
  has: require(totalSupply() < MAX_SUPPLY, "Sold out");
  says: 'guard: both gated mints refuse once supply reaches the cap'
  for:
  - evidence-3
  - what
- id: wl
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  line: 78
  has: function WhitelistMint(bytes calldata _signature, uint256 _nftIndex, uint256 _quantity) external payable  mintCompliance(){
  says: the whitelist mint carries that gate
  for:
  - evidence-3
  - what
- id: noburn
  selector: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: burn(uint256)
  absent: true
  says: 'guard: no public burn exists, so the supply cannot fall back below the cap'
  for:
  - evidence-3
  - what
- id: capdecl
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  line: 33
  has: uint256 public MAX_SUPPLY = 8000;
  says: the cap is set at its declaration and no function writes it
  for:
  - notes
- id: owner
  call: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  fn: owner()(address)
  is: '0xf6c0872e060bd54b26fef0315aa728d996a5b88b'
  says: the owner at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xf6c0872e060bd54b26fef0315aa728d996a5b88b'
  min: 1
  says: the owner key has sent transactions, so it is live
  for:
  - notes
- id: withdraw
  source: '0x460c98172d107e104b7d63f4dd935d025407cf04'
  file: contracts/CloneXai.sol
  lines:
  - 171
  - 178
  has: '(bool os, ) = payable(owner()).call{value: address(this).balance}("");'
  says: any ETH leaves to the artist and the owner, never back to a minter
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x460c98172d107e104b7d63f4dd935d025407cf04'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-460c9817, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: CloneXAI mints on a signature from FREE_MINT_SIGNER, written only at its declaration and read by
    _verify through OpenZeppelin 4.5''s SignatureChecker (ECDSA first, then ERC-1271), so no function replaces the
    key: the old root issue is wrong, it is fixed-signer, PQ-17, INFORMATIONAL (was LOW). TeamMint is open at the
    block; the whitelist mint is closed for good at supply 8,001 against an 8,000 cap with no burn. A signer with
    real code loses the mint only if its code does not answer ERC-1271; a 7702 delegation keeps working. Refuter
    agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FREE_MINT_SIGNER is written only at its declaration and read by _verify through OZ 4.5 SignatureChecker (ECDSA then ERC-1271); TeamMint open, whitelist closed at supply 8001 of 8000, no setter or proxy"
  claims: "7a6360158fc6aa4108748b1aa987ec3908a4308a32b149b9272d7c8bdba756b1"
related: []
---

## What happens

TeamMint is open: it mints NFTs on a signature from a free-mint key that no function can replace. If that account takes real code without an ERC-1271 answer, free mints end for good; an EIP-7702 delegation keeps working. Whitelist minting is closed for good: supply is 8001, over the 8000 cap.

## Evidence

- [TeamMint](https://etherscan.io/address/0x460c98172d107e104b7d63f4dd935d025407cf04#code) mints on a signature over the caller, index and quantity, with no sale or supply gate.
- [_verify](https://etherscan.io/address/0x460c98172d107e104b7d63f4dd935d025407cf04#code) hands the digest to SignatureChecker with FREE_MINT_SIGNER, the key in storage slot 10.
- [WhitelistMint](https://etherscan.io/address/0x460c98172d107e104b7d63f4dd935d025407cf04#code) carries the sold-out gate; supply is 8001 against the 8000 cap, and no public burn exists.

## Reviewer notes

### Mechanism

TeamMint (CloneXai.sol lines 61-66) has no sale or supply modifier: it requires only that the index is unclaimed and that _verify(_hash(msg.sender, _nftIndex, _quantity), _signature, false) passes. _verify (lines 147-155) calls SignatureChecker.isValidSignatureNow with FREE_MINT_SIGNER. SignatureChecker (v4.5.0, lines 25-39) tries ECDSA first and then asks the signer's account for an ERC-1271 answer. FREE_MINT_SIGNER is written where it is declared (line 21) and nowhere else; its only other mentions are the two reads in _verify (lines 151, 153). The contract is not a proxy, runs 9,704 bytes of verified code, and has no upgrade path and no setter for either signer. At the block the free-mint signer (storage slot 10) is 0x48bC580268e23Be79A18DeCFb0716EF803a75946, an account with no code and nonce 0, so its ECDSA signature counts today. The whitelist path is closed for good: WhitelistMint (line 78) and publicMint (line 68) carry mintCompliance (lines 54-59), whose totalSupply() < MAX_SUPPLY guard fails; supply is 8001 against MAX_SUPPLY 8000 (slot 16), the cap has no setter and no public burn exists. The owner 0xf6c0872e060bD54B26FEf0315Aa728d996A5b88b (slot 8, nonce 46) can toggle saleIsActive but cannot raise the cap or replace a signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that keeps a migrated signer working: SignatureChecker does ask the signer's account through isValidSignature after ECDSA fails, so a signer whose new real code answers ERC-1271 keeps counting; the card says so, and its action is that step.
- Ruled out: a setter for either signer: the two names appear only at their declarations (lines 20-21) and in the two reads of _verify (lines 151, 153); the contract is not a proxy and has no upgrade, so only a new deployment replaces a key.
- Ruled out: a live whitelist path: WhitelistMint is closed for good at the block (supply 8001 over the cap 8000, no burn function, no cap setter), so the card speaks only of the free-mint key.
- Ruled out: a fixed gas amount on the way to ecrecover: ECDSA.tryRecover calls the precompile with the gas left, so nothing fails on activation day; the dossier holds no replay of this address, so no sender-gas-limit card.
- Ruled out: funds at stake: the contract holds 0 ETH and no priced tokens at the block, and any ETH it received would leave to the artist and the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
