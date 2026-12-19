---
id: lbpnft-55fd7945-rotate-signer-before-migrating
format: 2
title: 'LBPNFT: replace a sale signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed. If the owner reopens it, a signer with real code breaks signed purchases until
  it is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  name: LBPNFT
  code: verified
  code_url: https://etherscan.io/address/0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa3b86bbde7fd1e120435edc33f00a9d7089a0bd3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace a signer with setSignerAddress or setPrivateSignerAddress before moving that signer's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 49
  has: 'return (isPrivate ? _privateSignerAddress : _signerAddress) == hash.recover(signature);'
  says: matchAddresSigner compares the ECDSA-recovered address with one of the two stored signers
  for:
  - evidence-1
  - justification
  - what
- id: buy-sig
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 54
  has: require(matchAddresSigner(hash, signature, false), "DIRECT_MINT_DISALLOWED");
  says: buy reverts unless the stored public signer signed the hash
  for:
  - evidence-1
  - what
- id: private-sig
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 72
  has: require(matchAddresSigner(hash, signature, true), "DIRECT_MINT_DISALLOWED");
  says: privateBuy reverts unless the stored private signer signed the hash
  for:
  - evidence-1
  - what
- id: bound
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 56
  has: require(hashTransaction(msg.sender, tokenQuantity, nonce) == hash, "HASH_FAIL");
  says: the signed hash binds the caller, the quantity and a nonce
  for:
  - notes
- id: ecrecover
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and asks no contract
  for:
  - evidence-1
  - justification
  - what
- id: zero-reverts
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 171
  - 173
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a recovery that returns no address is an invalid signature, which recover turns into a revert
  for:
  - what
- id: no-1271
  bytecode: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no ERC-1271 selector in its one-bit-shifted form either
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: guard
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 53
  has: require(saleLive, "SALE_CLOSED");
  says: 'guard: buy reverts at its first line unless saleLive is true'
  for:
  - evidence-2
  - justification
  - what
- id: guard-private
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 71
  has: require(saleLive, "SALE_CLOSED");
  says: 'guard: privateBuy reverts at its first line unless saleLive is true'
  for:
  - evidence-2
  - what
- id: sale-live
  call: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  fn: saleLive()(bool)
  is: false
  says: 'guard: at the block saleLive() is false, so both signed functions revert'
  for:
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 106
  - 108
  has: function toggleSaleStatus() external onlyOwner { saleLive = !saleLive; }
  says: toggleSaleStatus, for the owner, flips saleLive and so reopens the sale
  for:
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner lets only owner() call
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  fn: owner()(address)
  is: '0xa3b86bbde7fd1e120435edc33f00a9d7089a0bd3'
  says: the owner at the block is a set address, which can reopen the sale and replace the signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap-public
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 58
  has: require(publicAmountMinted + tokenQuantity <= LBP_PUBLIC, "EXCEED_PUBLIC");
  says: 'guard: buy stops once publicAmountMinted reaches LBP_PUBLIC (privateBuy has the same line, 76)'
  for:
  - evidence-2
  - what
- id: public-cap
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 14
  has: uint256 public constant LBP_PUBLIC = 9499;
  says: the sale cap is the constant 9,499
  for:
  - evidence-2
- id: minted
  call: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  fn: publicAmountMinted()(uint256)
  is: 4850
  says: 'guard: 4,850 tokens are sold at the block, below the sale cap of 9,499'
  for:
  - evidence-2
  - what
- id: cap-total
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  line: 57
  has: require(totalSupply() < LBP_MAX, "OUT_OF_STOCK");
  says: 'guard: buy stops once totalSupply reaches LBP_MAX (privateBuy has the same line, 75)'
  for:
  - evidence-2
  - what
- id: max-cap
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 13
  - 15
  has: uint256 public constant LBP_MAX = LBP_PUBLIC + LBP_GIFT;
  says: the total cap is the constant 9,499 plus 500, 9,999
  for:
  - evidence-2
- id: supply
  call: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  fn: totalSupply()(uint256)
  is: 4850
  says: 'guard: the supply at the block is 4,850, above zero and below the total cap of 9,999'
  for:
  - evidence-2
  - what
- id: setter
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 110
  - 112
  has: function setSignerAddress(address addr) external onlyOwner { _signerAddress = addr; }
  says: setSignerAddress, for the owner, replaces the public signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-private
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 114
  - 116
  has: function setPrivateSignerAddress(address addr) external onlyOwner { _privateSignerAddress = addr; }
  says: setPrivateSignerAddress, for the owner, replaces the private signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signers-init
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 24
  - 25
  has: address private _signerAddress = 0xFDA548926C2c3161B9409A3027FFcce9E7d6Ef25; address private _privateSignerAddress
    = 0xa5b69c2E15BdC33B32df777dC7c659e40176b259;
  says: the two signers are storage variables, set at deployment to 0xfda5…ef25 and 0xa5b6…b259
  for:
  - what
- id: signer-slot
  storage: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  slot: '0xe'
  is: '0x000000000000000000000000fda548926c2c3161b9409a3027ffcce9e7d6ef25'
  says: slot 14, _signerAddress, holds 0xfda5…ef25 at the block
  for:
  - evidence-3
- id: private-signer-slot
  storage: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  slot: '0xf'
  is: '0x000000000000000000000000a5b69c2e15bdc33b32df777dc7c659e40176b259'
  says: slot 15, _privateSignerAddress, holds 0xa5b6…b259 at the block
  for:
  - evidence-3
- id: signer-code
  code: '0xfda548926c2c3161b9409a3027ffcce9e7d6ef25'
  is: empty
  says: the public signer is an account without code at the block
  for:
  - evidence-3
- id: private-signer-code
  code: '0xa5b69c2e15bdc33b32df777dc7c659e40176b259'
  is: empty
  says: the private signer is an account without code at the block
  for:
  - evidence-3
- id: withdraw
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 98
  - 100
  has: function withdraw() external onlyOwner { payable(msg.sender).transfer(address(this).balance); }
  says: the ETH buyers pay stays in the contract until the owner withdraws it to itself
  for:
  - whose
- id: gift
  source: '0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9'
  file: contracts/LBPNFT.sol
  lines:
  - 88
  - 90
  has: function gift(address[] calldata receivers) external onlyOwner {
  says: the one mint without a signature is the owner's gift, capped by LBP_GIFT
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-55fd7945, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LBPNFT is an NFT whose buy and privateBuy accept only an ECDSA signature from one of two stored
    signers (OpenZeppelin 4.3 ECDSA, no ERC-1271 path, no direct twin; gift is the owner''s own mint). PQ-17, INFORMATIONAL
    (was LOW): the signed sale stops only if a signer''s account takes real code, and the owner replaces the keys
    with three setters. Dormant at the block: saleLive is false with 4,850 minted against caps of 9,499 and 9,999;
    the owner, a non-zero account without code, can reopen the sale. Both signers are accounts without code. whose
    is operator on the owner-only withdraw lines. No team is named. No correction by the reader; the refuter agreed.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy and privateBuy require saleLive and a stored signer == hash.recover (LBPNFT.sol 49, 53-54, 71-72); saleLive() false, 4,850 of 9,499 sold, owner set with toggleSaleStatus and the setters: dormant."
  claims: "6afd9d669a78596f32ec64b94b5dd179a2d6310725e89123cae730dc36b7abf2"
related: []
---

## What happens

LBPNFT sells its tokens to buyers who bring an ECDSA signature from one of two signers it stores. The sale is closed at the block; the owner can reopen it. A signer that has moved to real code is then refused until the owner sets a new one; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x55fd7945c833ad75ca6d267b06e4b2186c9a0fb9#code) recovers the signature with ECDSA and compares it with a stored signer; buy and privateBuy require the match. The signer's account is never asked.
- The sale is closed at the block with its caps not reached. The [owner](https://etherscan.io/address/0xa3b86bbde7fd1e120435edc33f00a9d7089a0bd3) can reopen it with toggleSaleStatus and replace each signer.
- The stored signers, [0xfda5…ef25](https://etherscan.io/address/0xfda548926c2c3161b9409a3027ffcce9e7d6ef25) and [0xa5b6…b259](https://etherscan.io/address/0xa5b69c2e15bdc33b32df777dc7c659e40176b259), are accounts without code at the block.

## Reviewer notes

### Mechanism

buy and privateBuy (contracts/LBPNFT.sol, lines 52-86) are the two functions that sell. Each requires saleLive (lines 53, 71), then matchAddresSigner (lines 48-50), which recovers the signature over the hash with OpenZeppelin's ECDSA.recover and compares the result with _signerAddress (buy) or _privateSignerAddress (privateBuy). The hash must equal the hash of the caller, the quantity and a nonce (lines 56, 74), and the nonce is spent. The caps are constants: totalSupply below 9,999 (lines 57, 75), publicAmountMinted plus the quantity at most 9,499 (lines 58, 76), at most 5 per call. ECDSA.recover (ECDSA.sol, lines 170-173) calls ecrecover and reverts when it returns the zero address, so under EIP-8151 a signer whose account holds real code makes both functions revert; a delegated account still recovers. The two signers sit in storage slots 14 and 15; the owner replaces them with setSignerAddress, setPrivateSignerAddress or setBothSignerAddresses (lines 110-121) and opens or closes the sale with toggleSaleStatus (lines 106-108). At the block saleLive is false, so both functions revert at their first line: the signed path is dormant, not closed for good, because the caps are not reached and the owner is set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the contract imports only OpenZeppelin's ECDSA library (the 4.3 line: tryRecover is marked 'Available since v4.3'), no SignatureChecker; ECDSA.sol calls ecrecover and nothing else, and the runtime code holds neither isValidSignature selector (0x1626ba7e, its one-bit-shifted form 0x0b135d3f, legacy 0x20c13b0b).
- Ruled out: a direct twin of the signed act: buy and privateBuy are the only functions that sell, and both need the signature. gift (line 88) is the owner's own mint of up to 500 tokens to receivers it picks: another party and another act, so this is not a signed shortcut.
- Ruled out: the path closed for good: the caps are constants and no function burns, but publicAmountMinted is 4,850 of 9,499 and totalSupply 4,850 of 9,999 at the block, and owner() is a set address that can call toggleSaleStatus. The path is dormant.
- Ruled out: an unset signer or a signer that already holds real code: slots 14 and 15 hold the two addresses the source sets at deployment, and both have no code at the block.
- Ruled out: an implementation not used at its own address: this is not a proxy, the dossier lists no copy and no proxy that points here, and the tokens are minted at this address (totalSupply is 4,850).
- Ruled out: a rated issue beside the notice: the recovery is Solidity's ecrecover call, which fixes no gas amount, and the dossier holds no replay of this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
