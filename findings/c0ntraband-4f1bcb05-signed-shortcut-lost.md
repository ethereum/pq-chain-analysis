---
id: c0ntraband-4f1bcb05-signed-shortcut-lost
format: 2
title: c0ntraband buyers whose accounts take real code lose the signed presale mint
status: confirmed
severity: INFORMATIONAL
justification: A buyer whose account takes real code loses the signed presale mint, but the public mint stays open
  at the same price.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  name: c0ntraband
  code: verified
  code_url: https://etherscan.io/address/0x4f1bcb051b641c79ff9ac6455510d37b35561ecb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf63e77a67bd390678cc630c0d25b1f524b11f786'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell buyers whose accounts take real code to use mintPublic while it is open, or keep the EIP-7702 delegation,
  which still recovers.
evidence_level: source
checks:
- id: name
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: name()(string)
  is: c0ntraband
  says: the collection names itself c0ntraband
  for:
  - what
- id: nft
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  line: 10
  has: contract c0ntraband is ERC721A, EIP712, Payment, Ownable {
  says: the contract is an ERC721A sale contract
  for:
  - what
- id: compare
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  line: 57
  has: require(check(name, signature) == msg.sender, "Signature Invalid");
  says: mintPresale requires the recovered signer to equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  lines:
  - 146
  - 149
  has: return ECDSA.recover(digest, signature);
  says: the check recovers the signer from the name and signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: ECDSA.sol
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-1
  - what
- id: throw
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: ECDSA.sol
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts when the recovery returns nothing
  for:
  - evidence-1
  - what
- id: mint-public
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  lines:
  - 84
  - 93
  has: function mintPublic(uint256 _tokenAmount) public payable {
  says: mintPublic mints to the caller with no signature parameter
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-public-mint
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  lines:
  - 84
  - 93
  has: _safeMint(msg.sender, _tokenAmount);
  says: mintPublic mints the tokens to the caller
  for:
  - notes
- id: price-public
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  line: 90
  has: require(msg.value >= price * _tokenAmount, "ETH input is wrong");
  says: mintPublic charges the shared price
  for:
  - evidence-2
  - what
- id: price-presale
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  line: 62
  has: require(msg.value >= price * _tokenAmount, "ETH input is wrong");
  says: mintPresale charges the same shared price
  for:
  - evidence-2
  - what
- id: txorigin
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  line: 91
  has: require(tx.origin == msg.sender);
  says: mintPublic requires the caller to be the transaction origin
  for:
  - notes
- id: set-presale
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  lines:
  - 116
  - 118
  has: function setPresale(bool _status) public onlyOwner {
  says: the owner can open or close the presale
  for:
  - notes
- id: set-public
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  lines:
  - 119
  - 121
  has: function setPublic(bool _status) public onlyOwner {
  says: the owner can open or close the public sale
  for:
  - notes
- id: public-status
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: publicStatus()(bool)
  is: true
  says: the public sale is open at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presale-status
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: presaleStatus()(bool)
  is: true
  says: the presale is open at the block
  for:
  - notes
- id: supply
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: totalSupply()(uint256)
  is: 157
  says: 157 tokens are minted at the block
  for:
  - evidence-2
  - what
- id: max-supply
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: maxSupply()(uint256)
  is: 4207
  says: the supply cap is 4,207
  for:
  - evidence-2
  - what
- id: check-sig
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: check(string,bytes)(address)
  args:
  - hello
  - '0xae57c480d69d766ad9d6f1f651024387fc83857507ffe0353b657f29cecac18540394c9906abae021f66b3e8d46b415b994194f6ee6f3095d2eda2bf2e530c1c1b'
  is: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  says: a valid signature over hello by 0xf39fd6e5 recovers to its signer
  for:
  - evidence-3
  - what
- id: presale-signer
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: mintPresale(uint256,string,bytes)
  args:
  - 1
  - hello
  - '0xae57c480d69d766ad9d6f1f651024387fc83857507ffe0353b657f29cecac18540394c9906abae021f66b3e8d46b415b994194f6ee6f3095d2eda2bf2e530c1c1b'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: ETH input is wrong
  says: with the signer's own signature the call passes the signature check and stops at the payment check
  for:
  - evidence-3
- id: presale-other
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: mintPresale(uint256,string,bytes)
  args:
  - 1
  - hello
  - '0xae57c480d69d766ad9d6f1f651024387fc83857507ffe0353b657f29cecac18540394c9906abae021f66b3e8d46b415b994194f6ee6f3095d2eda2bf2e530c1c1b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Signature Invalid
  says: the same signature from another caller fails the signature check
  for:
  - evidence-3
  - what
- id: public-call
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: mintPublic(uint256)
  args:
  - 1
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  reverts_with: ETH input is wrong
  says: 'mintPublic needs no signature: with no payment it passes the sale checks and stops at the price check'
  for:
  - evidence-2
  - what
- id: no-erc1271
  selector: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: owner
  call: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  fn: owner()(address)
  is: '0xf63E77a67bd390678cC630C0D25b1f524b11F786'
  says: the owner is 0xf63e77a67bd390678cc630c0d25b1f524b11f786
  for:
  - notes
- id: owner-code
  code: '0xf63e77a67bd390678cc630c0d25b1f524b11f786'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xf63e77a67bd390678cc630c0d25b1f524b11f786'
  is: 109
  says: the owner key has sent 109 transactions
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: withdraw
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: c0ntraband.sol
  lines:
  - 169
  - 172
  has: function withdraw() public payable onlyOwner {
  says: the owner can withdraw the contract's ETH without a signature
  for:
  - notes
- id: release
  source: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  file: Payment.sol
  lines:
  - 102
  - 115
  has: function release(address payable account) public virtual {
  says: the payment splitter pays each payee its share without a signature
  for:
  - notes
- id: addr-code
  code: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  is: contract
  bytes: 16364
  says: '16,364 bytes of code: a contract, not an EIP-7702 delegation'
  for:
  - notes
- id: no-proxy
  storage: '0x4f1bcb051b641c79ff9ac6455510d37b35561ecb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: reader-166, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Re-rated from LOW PQ-20 to INFORMATIONAL PQ-19 (candidate): 0x4f1bcb05 is c0ntraband, a verified
    ERC721A NFT sale contract, not account logic. mintPresale requires check(name, signature) == msg.sender (the
    caller), while mintPublic mints directly at the same price and is open at the block, so a buyer whose account
    takes real code loses the signed presale mint and keeps the direct public mint; an EIP-7702 delegation keeps
    working. Under the amended text the buyer sends the transaction and its own account can vouch, so no unfixed.
    Card c0ntraband-4f1bcb05-signed-shortcut-lost; refuter agreed.'
- who: "reader-166"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's pattern, signature path, open public mint at the same price, ownership, balances and amended-text coverage hold on the re-run checks."
  claims: "910ad95a3929630a2448e7a387ea4fa04cd437bfa7ba72210ec0ba7bfdd2f419"
- who: "reader-166, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's pattern, signature path, open public mint at the same price, ownership, balances and amended-text coverage hold on the re-run checks."
  claims: "910ad95a3929630a2448e7a387ea4fa04cd437bfa7ba72210ec0ba7bfdd2f419"
related: []
---

## What happens

c0ntraband sells NFTs; its presale mint needs a signature recovering to the caller's own address. A buyer whose account takes real code loses that mint, while an EIP-7702 delegation keeps working. The public mint is open and needs no signature, so a direct call stays open at the same price.

## Evidence

- [mintPresale](https://etherscan.io/address/0x4f1bcb051b641c79ff9ac6455510d37b35561ecb#code) recovers the signature with ECDSA and requires it to equal the caller; an empty recovery reverts.
- [mintPublic](https://etherscan.io/address/0x4f1bcb051b641c79ff9ac6455510d37b35561ecb#code) mints to the caller at the same price with no signature; the public sale is open and 157 of 4,207 tokens are minted.
- [mintPresale](https://etherscan.io/address/0x4f1bcb051b641c79ff9ac6455510d37b35561ecb#code) rejects the same signature from another caller and accepts the signer's own, stopping at the payment check.

## Reviewer notes

### Mechanism

c0ntraband is an ERC721A sale contract. mintPresale (c0ntraband.sol 55-67) requires check(name, signature) == msg.sender at line 57. check (142-144) calls _verify (146-149), which hashes Web3Struct(string name) under the EIP-712 domain BCE/1 and calls ECDSA.recover (ECDSA.sol 102-106). That splits the signature and calls ecrecover (ECDSA.sol 169); a zero answer returns InvalidSignature (170-172) and _throwError reverts with ECDSA: invalid signature (26-27). Under EIP-8151 ecrecover returns nothing when the recovered address has real code, so a caller with real code fails; an EIP-7702 delegation still recovers. mintPublic (84-93) has no signature parameter and mints to msg.sender for the same price variable (line 90); publicStatus and presaleStatus are true at the block, 157 of 4,207 tokens are minted, and a call with no value passes the sale checks and reverts at the price check. mintPublic also requires tx.origin == msg.sender (line 91); under EIP-8141 a sender account with code is tx.origin, so the direct path stays open, while a relayed call fails it. No isValidSignature selector exists. The owner 0xf63e77a67bd390678cc630c0d25b1f524b11f786 is a live EOA (nonce 109) with setPresale and setPublic (116-121). Under the amended text the buyer sends the transaction and its own account is the signer, so its code can vouch; covered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: old root issue: this is an ERC721A sale, not account logic; the recovered address is compared with msg.sender, not address(this); a direct mint stays open, so PQ-19 signed-shortcut-lost fits.
- Ruled out: stored signer or constant: check recovers the signer of a caller-chosen name and compares it with msg.sender.
- Ruled out: ERC-1271: no isValidSignature selector; _verify calls ECDSA.recover directly.
- Ruled out: fixed gas: ecrecover forwards the remaining gas; no cap; no replays in the dossier.
- Ruled out: closed sale: presaleStatus and publicStatus are true; 157 of 4,207 minted; owner is a live EOA (nonce 109) with setPresale and setPublic.
- Ruled out: no direct path: mintPublic is open, needs no signature and charges the same price; a no-value call reverts at the price check.
- Ruled out: tx.origin gate: blocks a relayed call, but under EIP-8141 a sender account with code is tx.origin, so the direct path stays open.
- Ruled out: amended text: the buyer sends the transaction and its own account is the signer, so its code can vouch; not unfixed; impact liveness, covered and goes to fixed/ by the sweep.
- Ruled out: value: 0 ETH at the block; unpriced tokens not scanned; withdraw() (onlyOwner) and release() pay proceeds without a signature.
- Ruled out: this address alone: 16,364 bytes of code, no EIP-1967 slot, not a delegation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
