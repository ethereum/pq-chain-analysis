---
id: cryptodziki-8923ed45-fixed-signer
format: 2
title: Minters' vouchers fail if this collection's fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer account takes real code; minters' vouchers then fail and the signer
  cannot be replaced.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  name: CryptoDziki
  code: verified
  code_url: https://etherscan.io/address/0x8923ed452eab41dacfb9dd5940f565833422d8df#code
  copies: 1
  upgradeable: 'no'
  admin: '0x806e3e6ca5c952ee6f8e0a5c06fcc08b032103ee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new collection with a new signer before moving the signer account to real code, or keep it as an
  EOA or EIP-7702 delegation.
evidence_level: source
checks:
- id: signer-fixed
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 762
  has: address private signerAddress = 0x806e3e6CA5C952EE6F8e0A5C06fcC08b032103EE;
  says: the trusted signer address is set in the contract's code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  slot: '0x9'
  is: '0x0000000000000000000101f4806e3e6ca5c952ee6f8e0a5c06fcc08b032103ee'
  says: slot 9 low 160 bits is the signer address 0x806e…, packed with current supply 500 and max mint 1
  for:
  - evidence-1
  - evidence-2
  - what
- id: verify-msg
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 770
  has: bytes32 messageHash = keccak256(abi.encodePacked(msg.sender));
  says: the signed message is the caller's own address
  for:
  - evidence-1
  - what
- id: verify-recover
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  lines:
  - 767
  - 774
  has: messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers the signer with ECDSA and compares it with signerAddress
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: mint-public
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 2186
  has: function mint(bytes memory signature) public payable {
  says: mint is public and takes the signature from its caller
  for:
  - evidence-1
  - what
- id: mint-requires
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 2189
  has: DigitalSignatureWhitelistContract.verifyAddressSigner(signature),
  says: mint requires the signature check to pass
  for:
  - evidence-1
  - evidence-3
  - what
- id: mint-to-caller
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 2197
  has: _safeMint(msg.sender, maxCurrentMintAmount);
  says: mint sends the tokens to the caller
  for:
  - evidence-1
  - what
- id: ecdsa-recover
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 573
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-3
  - what
- id: empty-invalid
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  lines:
  - 573
  - 576
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is returned as an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: invalid-revert
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  line: 448
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - evidence-3
  - justification
  - what
- id: whitelist-only
  source: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  file: CryptoDziki.sol
  lines:
  - 755
  - 775
  has: function verifyAddressSigner(
  says: the contract declaring the signer has only the view function verifyAddressSigner
  for:
  - action
  - justification
- id: paused
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: isMintPaused()(bool)
  is: false
  says: the mint is not paused at the block
  for:
  - evidence-2
  - what
- id: total-supply
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: totalSupply()(uint256)
  is: 469
  says: 469 tokens exist at the block
  for:
  - evidence-2
  - what
- id: current-supply
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: currentSupply()(uint16)
  is: 500
  says: the current supply cap is 500
  for:
  - evidence-2
  - what
- id: max-mint
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: maxCurrentMintAmount()(uint16)
  is: 1
  says: each address may mint one token
  for:
  - evidence-2
  - what
- id: price
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: mintPrice()(uint256)
  is: 0
  says: the mint price is 0
  for:
  - evidence-2
  - what
- id: fresh-minter
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: numberMinted(address)(uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  is: 0
  says: an address that has not minted has 0 minted, below the limit
  for:
  - what
- id: mint-call
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: mint(bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'ECDSA: invalid signature'
  says: a call from 0x…00aa reaches the signature check and reverts there
  for:
  - what
- id: owner
  call: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: owner()(address)
  is: '0x806e3e6ca5c952ee6f8e0a5c06fcc08b032103ee'
  says: the signer address is also the contract's owner
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x806e3e6ca5c952ee6f8e0a5c06fcc08b032103ee'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-2
- id: no-proxy
  storage: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the contract is not a proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: no-upgrade2
  selector: '0x8923ed452eab41dacfb9dd5940f565833422d8df'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - action
  - justification
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers; only the signer's
    code can vouch
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8923ed45, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-196, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryptoDziki is a PQ-17 migration notice (INFORMATIONAL, liveness): mint takes a signature from the
    fixed signer address over msg.sender; the mint is open at the block (469 of 500 minted, price 0), and the signer
    is also the owner with no code. No setter; minters submit and cannot make it vouch, so unfixed third-party.
    Refuter agreed; no corrections.'
- who: "reader-196"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint takes a signature from the fixed signer over msg.sender; the mint is open at the block and the signer is also the owner; minters cannot make it vouch, so unfixed third-party; checks pass."
  claims: "1c0831b49b4abbe169781c0a60acb724b6f6a4230426b6cda563b014a91fad33"
related: []
---

## What happens

Mint takes a signature from one fixed signer address over the caller's address; at the block the mint is open, 469 of 500 minted, price 0. If the signer's account takes real code, minters' vouchers fail; they cannot make it vouch, and warming it does not help. An EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x8923ed452eab41dacfb9dd5940f565833422d8df#code) sets one signer address in the code; mint recovers the signer from the caller's address and requires it to match.
- At the block the [contract](https://etherscan.io/address/0x8923ed452eab41dacfb9dd5940f565833422d8df#readContract) is not paused, has 469 of 500 tokens minted at price 0, and its signer address is also its owner.
- The [ECDSA library](https://etherscan.io/address/0x8923ed452eab41dacfb9dd5940f565833422d8df#code) treats an empty recovery as an invalid signature and reverts, so the mint fails.

## Reviewer notes

### Mechanism

mint(signature) (CryptoDziki.sol lines 2186-2197) is public payable: it requires !isMintPaused, verifyAddressSigner(signature), totalSupply() + maxCurrentMintAmount <= TOTAL_SUPPLY and <= currentSupply, numberMinted(msg.sender) < maxCurrentMintAmount and msg.value == mintPrice, then _safeMint(msg.sender, maxCurrentMintAmount). verifyAddressSigner (lines 767-774) hashes msg.sender with keccak256(abi.encodePacked(msg.sender)) and recovers it with ECDSA.recover, requiring signerAddress. signerAddress is private, set inline to 0x806e3e6CA5C952EE6F8e0A5C06fcC08b032103EE (line 762); slot 9's low 160 bits hold it at the block, packed with currentSupply 500 and maxCurrentMintAmount 1. ECDSA.recover calls tryRecover, which calls ecrecover (line 573) and returns InvalidSignature for address(0) (lines 574-575); _throwError reverts "ECDSA: invalid signature" (line 448). Under EIP-8151 ecrecover returns nothing for an account with real code, so once 0x806e… takes real code every mint carrying its voucher reverts. The minter sends the transaction and the contract never calls the signer, so its code cannot vouch in it; the failure is an empty answer, not a gas price. The signer contract has only the view verifyAddressSigner (lines 755-775); signerAddress is private to it, and the contract has no proxy or upgrade function, so a new deployment is the only replacement. At the block owner() is the same 0x806e…; mint is open: not paused, 469 of 500 minted, price 0, max 1 per address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verifyAddressSigner (lines 767-774) only recovers with ECDSA and compares with signerAddress; it never calls the signer account.
- Ruled out: Setter or upgrade: signerAddress is private with an inline initializer (line 762), the declaring contract's only function is the view verifyAddressSigner (lines 755-775), the EIP-1967 slot is empty and no upgrade selector is present.
- Ruled out: Direct mint: mint always calls verifyAddressSigner (lines 2186-2197); adminMint (lines 2200-2205) is onlyOwner and mints to the owner, not a minter.
- Ruled out: Closed path: isMintPaused is false, 469 + 1 <= currentSupply 500, mintPrice 0; the owner is an EOA (nonce 16) that can pause, reopen or raise the supply.
- Ruled out: PQ-14: the source calls ecrecover directly (line 573) with no gas operand; the failure is the empty answer, not gas.
- Ruled out: PQ-15: the minter checks and uses the voucher in the same mint call, with no earlier on-chain step relying on it; the voucher is submitted by the user it pays (mint is public and hashes msg.sender), the third-party case.
- Ruled out: Replay or gas limit: the dossier has no scan or use leads and no replay; the signer has no code at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
