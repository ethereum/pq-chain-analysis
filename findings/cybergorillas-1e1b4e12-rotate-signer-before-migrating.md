---
id: cybergorillas-1e1b4e12-rotate-signer-before-migrating
format: 2
title: Cyber Gorillas presale signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the presale signer moves to real code; the owner can replace it, and the presale
  is dormant.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  name: CyberGorillas
  code: verified
  code_url: https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code
  copies: 1
  upgradeable: 'no'
  admin: '0x920c45c8b55ef02ecccd7e321e45077d858aec31'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Replace the presale signer with setPasswordSigner before its account takes real code, and before reopening
  the presale.
evidence_level: source
checks:
- id: name
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  line: 26
  has: contract CyberGorillas is ERC721, Ownable {
  says: the verified contract is named CyberGorillas
  for:
  - name
- id: presale
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  line: 84
  has: if(!isWhitelisted(msg.sender, signature)) revert NotWhitelisted();
  says: presale mints only when the buyer's address carries a valid whitelist signature
  for:
  - what
- id: presale-closed
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  line: 82
  has: if(publicSaleActive) revert SaleClosed();
  says: presale reverts while the public sale is on
  for:
  - what
- id: compare
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  line: 105
  has: return recoverSigner(ethSignedMessageHash, signature) == passwordSigner;
  says: the recovered address must equal the stored passwordSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  lines:
  - 119
  - 122
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: recoverSigner recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  slot: 10
  is: '0x7d262e9df38c0d98f7f9d2968f580f484fccf76a'
  says: the stored passwordSigner is 0x7d26...f76a
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  line: 62
  has: function setPasswordSigner(address signer) public onlyOwner {
  says: the owner can replace the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsale
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  lines:
  - 66
  - 68
  has: publicSaleActive = publicSale;
  says: the owner can turn the public sale off, which reopens the presale
  for:
  - action
  - evidence-2
  - what
- id: airdrop
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  lines:
  - 48
  - 51
  has: function airdrop(address[] calldata airdropAddresses) public onlyOwner {
  says: the owner can mint to any address without a signature
  for:
  - what
- id: setburner
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  lines:
  - 54
  - 56
  has: gorillaBurner = newGorillaBurner;
  says: the owner can set the address allowed to burn
  for:
  - what
- id: burn
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  lines:
  - 153
  - 156
  has: if(msg.sender != gorillaBurner) revert NotAuthorized();
  says: the burner can burn any token
  for:
  - what
- id: burn-supply
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  line: 297
  has: totalSupply--;
  says: a burn lowers totalSupply, which picks the next token id
  for:
  - evidence-3
  - what
- id: mint-guard
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/ERC721.sol
  line: 273
  has: require(ownerOf[tokenId] == address(0), "ALREADY_MINTED");
  says: a mint reverts when the token id already has an owner
  for:
  - evidence-3
  - what
- id: sale
  storage: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  slot: 11
  is: '0x00000000000000000000000179cd7fbf5be7760a73e8d6bf7589f061a12e4a1c'
  says: publicSaleActive (byte 20 of slot 11, beside gorillaBurner) is true
  for:
  - justification
  - what
- id: supply
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: totalSupply()(uint256)
  is: 2411
  says: the supply, and the next token id, is 2,411
  for:
  - evidence-3
  - what
- id: taken
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: ownerOf(uint256)(address)
  args:
  - 2411
  is: '0xe5049d03d89d89313372897792fc980778711990'
  says: token 2411 already has an owner
  for:
  - evidence-3
  - what
- id: owner
  call: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  fn: owner()(address)
  is: '0x920c45c8b55ef02ecccd7e321e45077d858aec31'
  says: the owner is 0x920c...ec31
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x920c45c8b55ef02ecccd7e321e45077d858aec31'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x920c45c8b55ef02ecccd7e321e45077d858aec31'
  min: 347
  says: the owner has sent transactions
  for:
  - what
- id: withdraw
  source: '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  file: contracts/CyberGorillas.sol
  lines:
  - 93
  - 95
  has: function withdraw(address payable recipient) external onlyOwner {
  says: only the owner withdraws the sale proceeds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e1b4e127a510cafa6d0eaec024a4319a5e18821'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e1b4e12, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CyberGorillas: presale needs the stored passwordSigner; dormant (public sale on, next id taken),
    the owner can reopen and replace the signer. PQ-17 INFORMATIONAL. Holders'' permit added as its own row. Refuter
    agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CyberGorillas: presale needs the stored passwordSigner; dormant (public sale on, next id taken), the owner can reopen and setPasswordSigner. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "47f5643422def9859b4f595799117510f4af1815a65ed60d491f6b4937ecd127"
related: []
---

## What happens

Its presale mints only to buyers whose address the stored signer signed with ECDSA; the owner can replace that signer or mint by airdrop. The presale is dormant: the public sale is on and the next token id is taken, but the owner can reopen it.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) recovers the signature with ecrecover and compares it with the stored passwordSigner.
- [setPasswordSigner](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#code) lets the owner, an account without code, replace the signer; setPublicSale reopens the presale.
- [Token 2411](https://etherscan.io/address/0x1e1b4e127a510cafa6d0eaec024a4319a5e18821#readContract) exists while the supply is 2,411, so a mint fails until a token is burned.

## Reviewer notes

### Mechanism

presale (CyberGorillas.sol 81-91) reverts SaleClosed while publicSaleActive is true, reverts SoldOut above 3,333, and calls isWhitelisted (101-106), which hashes the buyer's address, recovers the signer with ecrecover (119-122) and compares it with passwordSigner (slot 10, 0x7d26...f76a, an account with no code and nonce 0). _mint (ERC721.sol 273) mints token id totalSupply and requires it unminted. At the block publicSaleActive is true (slot 11, byte 20) and totalSupply is 2,411 while token 2411 has an owner (tokens up to 3,332 exist; 922 were burned), so presale, purchase and airdrop all revert. The owner (an EOA, nonce 347) can call setPublicSale(false), setGorilliaBurner to a burner that burns a token so the next id is free (burn 153-156; _burn decrements totalSupply, ERC721.sol 297), and setPasswordSigner (62) to replace the signer. withdraw (93-95) sends the sale proceeds to the owner's chosen recipient.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isWhitelisted has none (lines 101-106, 119-122).
- Ruled out: a closed path: the owner is an account without code that has sent 347 transactions, and can reopen the presale with setPublicSale and free the next token id through setGorilliaBurner and burn.
- Ruled out: the token's own permit and permitAll (ERC721.sol 180-247) recover the token owner's signature; that is a separate signed-shortcut notice on the same contract, not this one.
- Ruled out: a rated issue: ecrecover is the Solidity builtin with all gas forwarded, and the 90-day transactions read in the dossier made no recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
