---
id: superglyphs-75fece33-fixed-signer
format: 2
title: Superglyphs claims stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claiming needs the fixed signer's voucher; if that account takes real code, ECDSA recovery fails
  and claim reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75fece331197d646aa8aa7094f605083225f87f6'
  name: Superglyphs
  code: verified
  code_url: https://etherscan.io/address/0x75fece331197d646aa8aa7094f605083225f87f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ccd4c7759dd41a7366c1896791a7b5aa8616221'
value:
  usd: 43
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a new collection with a new signer, before the signer
  migrates.
evidence_level: source
checks:
- id: claim-fn
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  lines:
  - 312
  - 316
  has: function claim(
  says: claim takes a recipient, an allocation and a signature
  for:
  - evidence-1
  - what
- id: claim-public
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  line: 316
  has: ) public {
  says: claim is public, so the voucher's holder sends the checking call
  for:
  - justification
  - what
- id: allocation
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  lines:
  - 317
  - 319
  has: allocation > 2
  says: claim accepts only allocation 1 or 2
  for:
  - what
- id: claim-allowance
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  line: 321
  has: _useAllowance(recipient, allocation, signature);
  says: claim verifies the signer's allowance before minting
  for:
  - evidence-1
  - what
- id: claim-mint
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  line: 323
  has: _mint(recipient, allocation);
  says: claim mints the allocation to the recipient
  for:
  - what
- id: mint-nft
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  line: 518
  has: INiftyForge721(nftContract_).mint(
  says: the mint is made on the attached NFT contract
  for:
  - what
- id: signer-getter
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: '@dievardump-web3/signed-allowances/contracts/SignedAllowance.sol'
  line: 66
  has: _validateSignature(account, nonce, signature, allowancesSigner());
  says: the signer checked is allowancesSigner()
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: '@dievardump-web3/signed-allowances/contracts/SignedAllowance.sol'
  line: 86
  has: require(message.recover(signature) == signer, '!INVALID_SIGNATURE!');
  says: the recovered address must equal the signer or claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ECDSA precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-empty
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 173
  - 176
  has: if (signer == address(0)) {
  says: an empty recovery is read as address zero and rejected
  for:
  - justification
  - what
- id: ecdsa-revert
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'an invalid recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: ecdsa-invalid
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: claim(address,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers nothing makes claim revert
  for:
  - justification
  - what
- id: bad-sig
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: claim(address,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '0xa543699d54729e25d6dfe5212c4eed96c26936c312cb3c3ec046af28d51292ed455a06578b97a0daf7597704be1887e3e50cc29d6a0be75066a9c711ddc8f16c1b'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '!INVALID_SIGNATURE!'
  says: a signature from any other key is refused at the block
  for:
  - evidence-3
- id: claim-ok
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: claim(address,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - '0xa543699d54729e25d6dfe5212c4eed96c26936c312cb3c3ec046af28d51292ed455a06578b97a0daf7597704be1887e3e50cc29d6a0be75066a9c711ddc8f16c1b'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x75fece331197d646aa8aa7094f605083225f87f6':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: with the signer slot set to a test key, a matching signature lets claim succeed
  for:
  - action
  - evidence-3
- id: signer-state
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: allowancesSigner()(address)
  is: '0x96af0cc9beb4391f4549768ce39eb59b1e9fd5a8'
  says: allowancesSigner() at the block is 0x96af0cc9beb4391f4549768ce39eb59b1e9fd5a8
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x75fece331197d646aa8aa7094f605083225f87f6'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x00000000000000000000000096af0cc9beb4391f4549768ce39eb59b1e9fd5a8'
  says: storage slot 5 holds the signer address
  for:
  - evidence-2
- id: signer-code
  code: '0x96af0cc9beb4391f4549768ce39eb59b1e9fd5a8'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x96af0cc9beb4391f4549768ce39eb59b1e9fd5a8'
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - evidence-2
- id: set-once
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  line: 85
  has: _setAllowancesSigner(signer);
  says: the constructor sets the signer once
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-internal
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: '@dievardump-web3/signed-allowances/contracts/SignedAllowance.sol'
  line: 110
  has: function _setAllowancesSigner(address newSigner) internal {
  says: the only setter is internal
  for:
  - action
  - justification
  - what
- id: no-setter
  selector: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: setAllowancesSigner(address)
  absent: true
  says: the deployed code has no public signer setter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-upgrade
  selector: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - what
- id: no-proxy
  storage: '0x75fece331197d646aa8aa7094f605083225f87f6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - action
  - what
- id: no-1271
  selector: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 check
  for:
  - notes
- id: nft-contract
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: nftContract()(address)
  is: '0x4d15d2aaa891bfae0824f227f1ef1489cb4191ff'
  says: the module is attached to the collection 0x4d15d2aaa891bfae0824f227f1ef1489cb4191ff
  for:
  - evidence-3
- id: is-minter
  call: '0x4d15d2aaa891bfae0824f227f1ef1489cb4191ff'
  fn: isMinter(address)(bool)
  args:
  - '0x75fece331197d646aa8aa7094f605083225f87f6'
  is: true
  says: the collection counts this contract as a minter
  for:
  - evidence-3
- id: supply
  call: '0x4d15d2aaa891bfae0824f227f1ef1489cb4191ff'
  fn: totalSupply()(uint256)
  is: 198
  says: the collection has 198 tokens at the block
  for:
  - evidence-3
- id: owner
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: owner()(address)
  is: '0x1ccd4c7759dd41a7366c1896791a7b5aa8616221'
  says: owner() at the block is 0x1ccd4c7759dd41a7366c1896791a7b5aa8616221
  for:
  - whose
- id: owner-code
  code: '0x1ccd4c7759dd41a7366c1896791a7b5aa8616221'
  is: empty
  says: the owner account has no code at the block
  for:
  - whose
- id: owner-nonce
  nonce: '0x1ccd4c7759dd41a7366c1896791a7b5aa8616221'
  is: 306
  says: the owner account has sent 306 transactions
  for:
  - whose
- id: withdraw-owner
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  line: 458
  has: function withdraw() external onlyOwner
  says: only the owner can withdraw the contract's ETH
  for:
  - whose
- id: withdraw-to
  source: '0x75fece331197d646aa8aa7094f605083225f87f6'
  file: contracts/Superglyphs.sol
  lines:
  - 459
  - 461
  has: 'owner_.call{value: address(this).balance}'
  says: withdraw sends the whole ETH balance to the owner
  for:
  - whose
- id: royalty
  call: '0x75fece331197d646aa8aa7094f605083225f87f6'
  fn: royaltyInfo(address,uint256)(address,uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  is:
  - '0x75fece331197d646aa8aa7094f605083225f87f6'
  - 800
  says: royalties for a non-frozen token go to this contract at 8%
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75fece331197d646aa8aa7094f605083225f87f6'
  is: '24005600000000000'
  says: the contract holds 0.0240056 ETH at the block
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75fece331197d646aa8aa7094f605083225f87f6'
  is: '2000000000000'
  says: the contract also holds 0.000002 WETH, dust beside the ETH
  for:
  - notes
- id: eip7702
  ref: https://github.com/ethereum/pq-chain-analysis/blob/2d09986d1e6e38596bad7e4dfe0d0d748d739c3c/studies/eip-8151-impact/README.md
  says: the study's pinned text keeps an EIP-7702 delegation recovering
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75fece33, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-195, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Superglyphs''s claim checks an ECDSA signature recovered with ECDSA.recover against allowancesSigner()
    fixed in the constructor (no setter, proxy or upgrade, no ERC-1271); the collection counts this contract as
    a minter. PQ-17 INFORMATIONAL liveness notice, unfixed third-party: the claimant sends claim and cannot make
    the signer vouch; the signer loses nothing. Refuter agreed; no corrections.'
- who: "reader-195"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: claim recovers with OpenZeppelin ECDSA.recover against allowancesSigner fixed in the constructor, no setter, proxy or upgrade; the collection counts the contract as a minter and mints on a matching signature; the claimant sends claim and cannot make the signer vouch; unfixed third-party; $0 priced held (0.024 ETH dust)."
  claims: "8002e2a8c92c888b00c713ebef98a49d93447c41bc3fcda57fa3c0a6217dd045"
related: []
---

## What happens

Superglyphs mints one or two NFTs when a claimant submits its fixed signer's ECDSA signature; no function replaces it. If the signer takes real code, recovery fails and claim reverts; claimants cannot make that account vouch. An EIP-7702 delegation still works. The signer has no code at the block.

## Evidence

- [Superglyphs.sol](https://etherscan.io/address/0x75fece331197d646aa8aa7094f605083225f87f6#code) sets the signer once in its constructor and checks each claim's signature with ECDSA.recover against allowancesSigner().
- [The deployed code](https://etherscan.io/address/0x75fece331197d646aa8aa7094f605083225f87f6#code) has no signer setter, no upgrade function and no ERC-1271 path; the signer 0x96AF0Cc9beB4391F4549768ce39Eb59b1E9fD5a8 has no code and has sent no transaction.
- [The collection](https://etherscan.io/address/0x4D15D2aaa891bfAE0824f227f1ef1489CB4191FF#code) counts this contract as a minter and has 198 tokens; with a test key in the signer slot, a matching signature mints, while a wrong one reverts.

## Reviewer notes

### Mechanism

claim(recipient, allocation, signature) (Superglyphs.sol lines 312-324) takes allocation 1 or 2, calls _useAllowance, then _mint(recipient, allocation) on nftContract. _useAllowance calls validateSignature, which passes allowancesSigner() to _validateSignature; there keccak256(abi.encode(account, nonce, address(this))) with the EIP-191 prefix must satisfy message.recover(signature) == signer. ECDSA.recover calls ecrecover (ECDSA.sol line 173); an empty answer reads as address(0) and reverts 'ECDSA: invalid signature'. The signer is written once in the constructor (Superglyphs.sol line 85) via the internal _setAllowancesSigner; no function or upgrade replaces it. Under EIP-8151 an account with real code makes ecrecover return nothing, so claim reverts. Claimants submit the voucher and cannot make the signer's account vouch; the signer loses nothing. At the block the signer 0x96af0cc9beb4391f4549768ce39eb59b1e9fd5a8 has no code and nonce 0; the contract is attached to the collection 0x4d15d2aaa891bfae0824f227f1ef1489cb4191ff and is a minter; a matching signature lets claim succeed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the source calls ECDSA.recover directly and the code has neither isValidSignature selector (no-1271, no-1271-legacy).
- Ruled out: A signer setter or upgrade: the only setter is internal and called once in the constructor; the code has no setAllowancesSigner or upgradeTo selector and no EIP-1967 implementation slot (setter-internal, no-setter, no-upgrade, no-proxy).
- Ruled out: Key state: allowancesSigner() and slot 5 both hold 0x96af…d5a8, an account with no code and nonce 0 (signer-state, signer-slot, signer-code, signer-nonce).
- Ruled out: Closed path: the collection counts this contract as a minter and has 198 tokens; with the signer slot set to a test key claim succeeds on a matching signature and reverts !INVALID_SIGNATURE! on a wrong one (nft-contract, is-minter, supply, claim-ok, bad-sig).
- Ruled out: Direct path: claim always calls _useAllowance before _mint, and no other function calls _mint (claim-allowance, claim-mint, mint-nft).
- Ruled out: Fixed gas: the recovery is a plain ecrecover call forwarding all gas; the dossier has no replay, and nothing fails under EIP-8151 with nobody migrating (ecdsa).
- Ruled out: PQ-15 not used: the voucher is checked in the same call that uses it, and the signer can withhold it without migrating; the signer loses nothing, so unfixed is third-party.
- Ruled out: Value: the counted value is the 0.0240056 ETH that only owner() 0x1ccd…6221 can withdraw to itself (EOA, nonce 306); it also holds 0.000002 WETH dust (eth, withdraw-owner, withdraw-to, owner, owner-code, owner-nonce, royalty, weth).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
