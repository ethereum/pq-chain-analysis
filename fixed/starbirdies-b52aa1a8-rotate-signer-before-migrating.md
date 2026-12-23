---
id: starbirdies-b52aa1a8-rotate-signer-before-migrating
format: 2
title: StarBirdies buyers lose private mints if the signing account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing account takes real code, and the owner can install a fresh key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  name: StarBirdies
  code: verified
  code_url: https://etherscan.io/address/0xb52aa1a8588c0938a4ae20aafa13207007ad29f5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff543c8385ae84209d064c08f533cf46268997ff'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new signing key with setWhitelistSigningAddress before that account takes real code; keep the key
  a plain externally owned account.
evidence_level: source
checks:
- id: entry
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/StarBirdies.sol
  line: 82
  has: requiresWhitelist(signature)
  says: the private mint is the function that takes a whitelist signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/EIP712Whitelisting.sol
  line: 67
  has: address recoveredAddress = digest.recover(signature);
  says: the whitelist modifier recovers the signature with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/EIP712Whitelisting.sol
  line: 68
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: a mint passes only when the recovered address equals the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: enabled
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/EIP712Whitelisting.sol
  line: 52
  has: require(whitelistSigningKey != address(0), "whitelist not enabled");
  says: the whitelist is off while the signing key is unset
  for:
  - evidence-2
  - what
- id: setter
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/EIP712Whitelisting.sol
  lines:
  - 47
  - 48
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner can install a new signing key at any time
  for:
  - action
  - evidence-2
  - justification
- id: release
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/simple_splitter.sol
  lines:
  - 34
  - 35
  has: function release() external onlyOwner {
  says: the contract's balance is paid out only to the payees fixed at deployment
  for:
  - whose
- id: keyslot
  storage: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  slot: '9'
  is: '0x000000000000000000000000d791584484335d7aa100aa61f216dbbcb7ee9d3d'
  says: the whitelist signing key is set at storage slot 9
  for:
  - evidence-2
  - what
- id: keycode
  code: '0xd791584484335d7aa100aa61f216dbbcb7ee9d3d'
  is: empty
  says: the signing account holds no code and no delegation at the block
  for:
  - evidence-3
- id: owner
  call: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: owner()(address)
  is: '0xff543c8385ae84209d064c08f533cf46268997ff'
  says: the owner that can call setWhitelistSigningAddress
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xff543c8385ae84209d064c08f533cf46268997ff'
  min: 1
  says: the owner is an account that has acted on chain
  for:
  - action
  - justification
- id: price
  call: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: privatePrice()(uint256)
  is: '39000000000000000'
  says: the private sale has begun (price above zero)
  for:
  - what
- id: minted
  call: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: totalSupply()(uint256)
  is: '678'
  says: 678 tokens are minted
  for:
  - evidence-2
  - evidence-3
  - what
- id: cap
  call: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: collectionSize()(uint256)
  is: '3333'
  says: the collection size is 3,333
  for:
  - evidence-2
  - evidence-3
  - what
- id: airdropped
  call: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: airdropped()(uint256)
  is: '9'
  says: 9 airdrop places have been used
  for:
  - evidence-2
  - evidence-3
  - what
- id: reserved
  call: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: reservedAirdrops()(uint256)
  is: '1200'
  says: 1,200 airdrop places are reserved, so 1,191 still hold mint room back
  for:
  - evidence-2
  - evidence-3
  - what
- id: erc1271
  selector: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - notes
- id: decl
  source: '0xb52aa1a8588c0938a4ae20aafa13207007ad29f5'
  file: contracts/EIP712Whitelisting.sol
  line: 13
  has: address whitelistSigningKey = address(0);
  says: the signing key is a plain storage variable, declared before the domain separator that the getter pins at
    slot 10
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b52aa1a8, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept, confirmed INFORMATIONAL PQ-17. The refuter agreed after 22 checks of its own. Mechanism, read
    on verified source: privateMint (StarBirdies.sol lines 78-92) is the only signature-taking function; requiresWhitelist
    (EIP712Whitelisting.sol lines 51-70) requires the stored key to be set, digests the EIP-712 Minter structure,
    recovers through OpenZeppelin ECDSA 4.7.3''s ecrecover built-in (no fixed gas), and requires the recovered address
    to equal whitelistSigningKey (storage slot 9, holds 0xd7915844..., pinned by the source-order check decl since
    the key is declared before the domain separator at slot 10). The rotation path is open: setWhitelistSigningAddress
    (lines 47-49) is onlyOwner, and the owner (0xff543c83..., nonce 14) is a live codeless account, so a fresh plain-EOA
    key can be installed any time; the contract is not upgradeable. Migration-notice condition stated through guards
    at the block: the signing account holds no code and no delegation, the private sale is live (price 0.039 ETH,
    678 of 3,333 minted, 9 of 1,200 airdrop places used, 1,464 tokens of mint room), no ERC-1271 path exists, so
    nothing breaks until the signing account takes real code - then every private mint fails and an EIP-7702 delegation
    still recovers. whose is empty with the release check backing it: the contract''s balance pays out only to payees
    fixed at deployment. verify_card accepted the card.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran ok at the block, on verified source. The mechanism holds: privateMint takes a signature only through requiresWhitelist (entry), which digests the EIP-712 Minter structure, recovers through OpenZeppelin ECDSA's ecrecover built-in (recover, decl pins the storage layout) and requires the recovered address to equal the stored key (compare); the whitelist is off while the key is unset (enabled) and the key is set at slot 9 (keyslot). The rotation path is open: setWhitelistSigningAddress is onlyOwner and installs any key (setter), the owner is a live codeless account (owner, ownernonce 14). The migration-notice condition (step 6) is stated through guards at the block: the signing account holds no code and no delegation (keycode), the sale is live with room (price, minted, cap, airdropped, reserved leave 1,464 tokens of mint room), no ERC-1271 path exists (erc1271), so nothing breaks until the signing account takes real code; a delegation still recovers. whose is empty with the release check backing it: the contract's balance pays out only to payees fixed at deployment."
  claims: "6a1f4c752b58d7ad18d1d21d99510229e0b89161c1daf252dd2a675f20351674"
related: []
---

## What happens

Private mints need an EIP-712 signature from a signing key the contract stores. The key is set, the private price is above zero and the sale has room, so these mints work today. If the key's account takes real code, its signatures stop verifying and mints fail; an EIP-7702 delegation still works.

## Evidence

- [privateMint](https://etherscan.io/address/0xb52aa1a8588c0938a4ae20aafa13207007ad29f5#code) passes only with an EIP-712 signature recovering to the stored whitelist signing key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0xb52aa1a8588c0938a4ae20aafa13207007ad29f5#code) lets the owner install a new signing key; the key is set and the sale has room left.
- [The signing account](https://etherscan.io/address/0xd791584484335d7aa100aa61f216dbbcb7ee9d3d) holds no code today, and the 3,333-token sale has 1,464 tokens of mint room left.

## Reviewer notes

### Mechanism

privateMint (StarBirdies.sol lines 78-92) is the only function that takes a signature. Its requiresWhitelist modifier (EIP712Whitelisting.sol lines 51-70) first requires the stored key to be set (line 52), digests the EIP-712 Minter(wallet) structure over this contract and chain (lines 56-62), recovers the signature through OpenZeppelin ECDSA 4.7.3, whose tryRecover calls the ecrecover precompile through the Solidity built-in (line 154 of ECDSA.sol; no fixed gas), and then requires the recovered address to equal whitelistSigningKey (line 68). whitelistSigningKey is storage slot 9 and holds 0xd791584484335d7aa100aa61f216dbbcb7ee9d3d at block 26,438,999; that account holds no code and no delegation, so the path is not broken today. setWhitelistSigningAddress (lines 47-49) is onlyOwner and installs any new key; the owner is 0xff543c8385ae84209d064c08f533cf46268997ff, a plain externally owned account (nonce 14), so the key can be replaced. Guards read at the block: privatePrice 0.039 ETH, privateMintPerWallet 2, 678 of 3,333 tokens minted and 1,191 of 1,200 airdrop places unused, leaving 1,464 tokens of mint room. The signed path is live. Under EIP-8151, when the key account takes real code, ecrecover returns nothing, the library reverts 'ECDSA: invalid signature', and every private mint fails until the owner installs a fresh key on an account without real code; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No other signed path: the only recover call in the verified source is the whitelist modifier (every file checked); publicMint, airdrop, the splitter and the ERC-721A code take no signature.
- Ruled out: No ERC-1271 path: the isValidSignature(bytes32,bytes) selector is absent from the runtime code, so a signer holding code is never asked through it.
- Ruled out: The old note also named setAirdropRole as a signer setter: it sets an owner-set airdrop allowance and takes no signature; the signing key is only set by setWhitelistSigningAddress.
- Ruled out: Not a fixed-gas case: the recovery is a plain Solidity built-in precompile call, so the row stays a rotation notice rather than a fixed-gas one.
- Ruled out: The path is not closed for good: the key is set, the sale has room and the owner is a live plain account, so mints can run and the key can be replaced.
- Ruled out: The public mint takes no signature and stays open, but the whitelist path has its own price and per-wallet allowance; losing it is the notice's liveness, not the loss of the only way to mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
