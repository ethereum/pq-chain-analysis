---
id: echibi-950a5b17-rotate-signer-before-migrating
format: 2
title: eChibi whitelist mints stop if its signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  name: eChibi
  code: verified
  code_url: https://etherscan.io/address/0x950a5b17e9eace24c151e4ce679af01d07c6751b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x021f7a58649db0b715401eb3a8b1353a667097bc'
value:
  usd: 72
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new verification key with setVerificationWallet before the current key's account takes real code.
evidence_level: source
checks:
- id: gate
  source: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  file: contracts/eChibi.sol
  line: 66
  has: require(isValidSignature(signature), "Invalid signature");
  says: mintWhitelist requires a valid signature
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  file: contracts/eChibi.sol
  line: 95
  has: address addr = ECDSA.recover(combined, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  file: contracts/eChibi.sol
  line: 96
  has: return addr == _verificationWallet;
  says: the recovered address must equal the stored verification wallet, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  file: contracts/eChibi.sol
  lines:
  - 132
  - 134
  has: function setVerificationWallet(address addr) external onlyOwner
  says: the owner replaces the verification wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  file: contracts/eChibi.sol
  lines:
  - 72
  - 77
  has: function mint(uint256 numTokens) external payable
  says: the public mint needs no signature
  for:
  - what
- id: withdraw
  source: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  file: contracts/eChibi.sol
  lines:
  - 28
  - 30
  has: function withdraw() external onlyOwner
  says: the owner withdraws the ETH the sale collected
  for:
  - whose
- id: verifier
  storage: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  slot: '0x9'
  is: '0x000000000000000000000000051cbd0ac887d76cc1489d3fff96b69f8f00a5b4'
  says: the verification wallet is set
  for:
  - what
- id: verifiercode
  code: '0x051cbd0ac887d76cc1489d3fff96b69f8f00a5b4'
  is: empty
  says: the verification wallet has no code today
  for:
  - notes
- id: sale
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: SaleIsActive()(bool)
  is: true
  says: the sale is open
  for:
  - what
- id: supply
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: totalSupply()(uint256)
  is: 191
  says: 191 tokens are minted
  for:
  - what
- id: maxtokens
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: MaxTokens()(uint16)
  is: 10000
  says: the cap is 10,000
  for:
  - what
- id: wlprice
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: WhitelistPrice()(uint256)
  is: 20000000000000000
  says: a whitelist mint costs 0.02 ETH
  for:
  - what
- id: price
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: TokenPrice()(uint256)
  is: 40000000000000000
  says: a public mint costs 0.04 ETH
  for:
  - what
- id: owner
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: owner()(address)
  is: '0x021f7a58649db0b715401eb3a8b1353a667097bc'
  says: the owner that can replace the key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x021f7a58649db0b715401eb3a8b1353a667097bc'
  is: empty
  says: the owner is a plain key
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x021f7a58649db0b715401eb3a8b1353a667097bc'
  is: 123
  says: the owner key has sent 123 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  is: 40000000000000000
  says: the contract holds 0.04 ETH
  for:
  - whose
- id: ownnft
  call: '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x950a5b17e9eace24c151e4ce679af01d07c6751b'
  is: 0
  says: the contract holds none of its own tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-950a5b17, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17; whitelist mint live, owner can replace the verification key.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist requires ECDSA.recover == _verificationWallet with no 1271 branch (eChibi.sol:66,95-96); owner key can rotate via setVerificationWallet (132-134); sale open at block"
  claims: "27095baaf3058da898ab31adc50733ddd36aeea8fe64054e8489134b26fd71bf"
related: []
---

## What happens

This NFT sale is open, with 191 of 10,000 minted; whitelist mints at half price need an ECDSA signature from one stored verification key. If that key's account takes real code, they fail until the owner sets a new key; the full-price public mint stays open.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0x950a5b17e9eace24c151e4ce679af01d07c6751b#code) recovers the signature with ECDSA and requires it to match the stored verification wallet.
- The [owner](https://etherscan.io/address/0x021f7a58649db0b715401eb3a8b1353a667097bc), a key with 123 transactions, can replace that wallet with setVerificationWallet.

## Reviewer notes

### Mechanism

mintWhitelist (lines 61-70) passes the botGuard modifier (not locked, caller is tx.origin), needs SaleIsActive, totalSupply below 10,000, msg.value of WhitelistPrice, and a caller that has not claimed. isValidSignature (lines 93-97) hashes the caller's address as an Ethereum signed message, recovers it with OpenZeppelin ECDSA (the ecrecover precompile) and compares it with _verificationWallet (slot 9). There is no ERC-1271 or code-size branch. setVerificationWallet (lines 132-134, onlyOwner) replaces the key. mint (lines 72-78) sells up to 10 per call at TokenPrice with no signature. toggleSaleState (onlyOwner) opens or closes both mints.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verification key with code: isValidSignature has none (lines 93-97).
- Ruled out: a closed path: at the block SaleIsActive is true, the reentrancy flag in slot 8 is clear, and 191 of 10,000 are minted; the owner can close or reopen the sale with toggleSaleState.
- Ruled out: an unset or contract key: slot 9 holds 0x051cbd0ac887d76cc1489d3fff96b69f8f00a5b4, which has no code and a nonce of 20.
- Ruled out: a dead owner: the owner 0x021f…97bc has no code and a nonce of 123.
- Ruled out: other holdings: the contract holds 0.04 ETH, which the owner's withdraw sends out without a signature; it holds none of its own tokens; Etherscan's token, NFT and ERC-1155 transfer lists show nothing sent to it up to the block (a lead only, so the card does not say it holds no tokens).
- Ruled out: a rated issue: no replay or gas constant is listed for this code, and nothing was called in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
