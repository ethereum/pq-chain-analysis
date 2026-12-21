---
id: divinefeminineaccesspassbythewomencollective-b432c6f8-rotate-signer-before-migrating
format: 2
title: Presale mints stop if the pass's signer key moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  name: DivineFeminineAccessPassByTheWomenCollective
  code: verified
  code_url: https://etherscan.io/address/0xb432c6f89dbe51f0c2ddcd134976b70172443db7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d1831fd1db64e63a8fcb5c51ff653943e643ef0'
value:
  usd: 27
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new presale signer with setPresaleSignerAddress before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: DivineFeminineAccessPassByTheWomenCollective.sol
  line: 483
  has: _messageHash.toEthSignedMessageHash().recover(_signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: DivineFeminineAccessPassByTheWomenCollective.sol
  lines:
  - 481
  - 483
  has: presaleSignerAddress ==
  says: the recovered address must equal the stored presale signer
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: DivineFeminineAccessPassByTheWomenCollective.sol
  lines:
  - 532
  - 535
  has: verifySignerAddress(_messageHash, _signature),
  says: presaleMint reverts unless the signature check passes
  for:
  - evidence-1
  - what
- id: ozver
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: last updated v4.7.3
  says: the ECDSA library is OpenZeppelin 4.7.3, which has no ERC-1271 path
  for:
  - notes
- id: slot
  storage: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  slot: 8
  is: '0x0000000000000000000000003ec84430385c97b7006237e9f97394bb3d66f7a2'
  says: the stored presale signer is 0x3ec8...f7a2
  for:
  - what
- id: signer-code
  code: '0x3ec84430385c97b7006237e9f97394bb3d66f7a2'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: DivineFeminineAccessPassByTheWomenCollective.sol
  lines:
  - 380
  - 386
  has: presaleSignerAddress = _presaleSignerAddress;
  says: setPresaleSignerAddress, onlyOwner, replaces the presale signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  fn: owner()(address)
  is: '0x6d1831fd1db64e63a8fcb5c51ff653943e643ef0'
  says: the owner who can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  nonce: '0x6d1831fd1db64e63a8fcb5c51ff653943e643ef0'
  is: 207
  says: the owner account has sent 207 transactions
  for:
  - evidence-2
- id: closed
  call: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: the presale for token 1 is closed at the block
  for:
  - what
- id: reopen
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: DivineFeminineAccessPassByTheWomenCollective.sol
  lines:
  - 391
  - 400
  has: tokenPresaleSaleActive[_tokenId] = _saleActiveState;
  says: the owner can open the presale for any token id
  for:
  - what
- id: withdraw
  source: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  file: DivineFeminineAccessPassByTheWomenCollective.sol
  lines:
  - 580
  - 587
  has: payable(payoutAddresses[i]).transfer(
  says: the ETH held is sale proceeds the owner withdraws to the payout addresses
  for:
  - whose
- id: payout
  call: '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  fn: payoutAddresses(uint256)(address)
  args:
  - 0
  is: '0x6d1831fd1db64e63a8fcb5c51ff653943e643ef0'
  says: the payout address is the owner
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb432c6f89dbe51f0c2ddcd134976b70172443db7'
  is: 15000000000000000
  says: the contract holds 0.015 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b432c6f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HeyMint access pass: presale mints require OpenZeppelin ECDSA 4.7.3 recovery of the slot-8 signer,
    no ERC-1271; the owner, a live plain account, replaces it with setPresaleSignerAddress and can reopen the closed
    presale. LOW to INFORMATIONAL migration notice (PQ-17). Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presale mint requires the recovered address to equal the slot-8 signer (recover, compare, slot); only the owner replaces it (setter, owner); closed but reopenable (closed, reopen)"
  claims: "4fc76544d4a85559ff7611871dfb36502dd89afc903b61dd9b0bf9177dc2ce66"
related: []
---

## What happens

This NFT pass accepts presale mints only with an ECDSA signature from one stored signer key, which the owner can replace. If that key's account takes real code, presale mints fail; an EIP-7702 delegation keeps working. The presale is closed at this block; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0xb432c6f89dbe51f0c2ddcd134976b70172443db7#code) requires the recovered address to equal the stored presale signer before a presale mint.
- Only the [owner](https://etherscan.io/address/0x6d1831fd1db64e63a8fcb5c51ff653943e643ef0) can replace the signer, through [setPresaleSignerAddress](https://etherscan.io/address/0xb432c6f89dbe51f0c2ddcd134976b70172443db7#code).

## Reviewer notes

### Mechanism

presaleMint (lines 489-546) checks the sale flag, times, caps and price, requires the message hash to be keccak256(msg.sender, maximumAllowedMints, tokenId), then verifySignerAddress (lines 477-484) recovers the eth-signed hash with OpenZeppelin ECDSA 4.7.3 (recover only, no ERC-1271 and no SignatureChecker) and requires it to equal presaleSignerAddress (storage slot 8, 0x3ec8...f7a2, no code, nonce 0). setPresaleSignerAddress (lines 380-386, onlyOwner, nonzero) replaces it. Owner 0x6d18...3ef0 is an EOA with nonce 207. At the block tokenPresaleSaleActive is false for token ids 0, 1 and 2; setTokenPresaleState (onlyOwner) reopens it. Token 1 has 228 of 500 minted. Contract not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySignerAddress uses OpenZeppelin ECDSA 4.7.3 recover only (lines 481-483), no SignatureChecker.
- Ruled out: path closed for good: the presale flag is false at the block, but setTokenPresaleState (onlyOwner, lines 391-400) reopens it and the owner is an EOA that has sent 207 transactions.
- Ruled out: a direct path for the same act (PQ-19, step 3): the signer key cannot mint for a buyer without signing; giftTokens is an owner-only free mint and mintToken a public sale, not the allowlist mint the signature authorises.
- Ruled out: a failure with nobody migrating: no fixed gas amount; recover goes through Solidity's ecrecover with all gas; the dossier lists no replays and no calls in 90 days.
- Ruled out: the msg.sender == tx.origin gate on presaleMint is not filed on its own.
- Ruled out: key already with code: the signer 0x3ec8...f7a2 has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
