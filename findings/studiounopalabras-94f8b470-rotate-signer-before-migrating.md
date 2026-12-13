---
id: studiounopalabras-94f8b470-rotate-signer-before-migrating
format: 2
title: StudioUno Palabras signed mints stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints break only if the signer's account takes real code without ERC-1271; the owner can set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94f8b470f94218b25731acee65d8f9642447b144'
  name: StudioUnoPalabras
  code: verified
  code_url: https://etherscan.io/address/0x94f8b470f94218b25731acee65d8f9642447b144#code
  copies: 1
  upgradeable: 'no'
  admin: '0xabf220dea50c0c7f8e15c64e720f861930ac01ec'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code that does not answer
  ERC-1271.
evidence_level: source
checks:
- id: public-verify
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: project:/contracts/StudioUnoPalabras.sol
  line: 116
  has: 'require(verifyPublicMintSignature(_word, _roundNumber, _quantityAllowed, _signature), "S1: signature not
    valid");'
  says: publicMint requires a valid signature
  for:
  - what
- id: verify-signer
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: project:/contracts/StudioUnoPalabras.sol
  line: 235
  has: return signer.isValidSignatureNow(hash, _signature);
  says: the signature is checked against the stored signer
  for:
  - evidence-1
  - what
- id: oz-version
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: v4.8.0-rc.2
  says: the library is OpenZeppelin SignatureChecker 4.8
  for:
  - evidence-1
- id: try-ecdsa
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 30
  - 31
  has: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
  says: ECDSA recovery is tried first and accepted when it matches the signer
  for:
  - evidence-1
  - justification
  - what
- id: fallback
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 35
  - 40
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: otherwise the signer is asked through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: project:/contracts/StudioUnoPalabras.sol
  lines:
  - 322
  - 324
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: payment-a
  source: '0x94f8b470f94218b25731acee65d8f9642447b144'
  file: project:/contracts/StudioUnoPalabras.sol
  lines:
  - 297
  - 298
  has: '(bool success, ) = trustedWallet_A.call{value: amount}("");'
  says: mint payments are forwarded to the team's wallets
  for:
  - whose
- id: signer
  call: '0x94f8b470f94218b25731acee65d8f9642447b144'
  fn: signer()(address)
  is: '0x45c270aa1ab991a879eda48d59c19aebc63f4da0'
  says: the stored signer is 0x45c270aa…4da0
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x45c270aa1ab991a879eda48d59c19aebc63f4da0'
  is: empty
  says: the signer's account has no code
  for:
  - evidence-2
- id: owner
  call: '0x94f8b470f94218b25731acee65d8f9642447b144'
  fn: owner()(address)
  is: '0xabf220dea50c0c7f8e15c64e720f861930ac01ec'
  says: the owner is 0xabf220de…01ec
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xabf220dea50c0c7f8e15c64e720f861930ac01ec'
  is: 183
  says: the owner has sent 183 transactions
  for:
  - action
  - evidence-2
- id: setsigner-call
  call: '0x94f8b470f94218b25731acee65d8f9642447b144'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xabf220dea50c0c7f8e15c64e720f861930ac01ec'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x94f8b470f94218b25731acee65d8f9642447b144'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: public-on
  call: '0x94f8b470f94218b25731acee65d8f9642447b144'
  fn: publicMinting()(bool)
  is: true
  says: public minting is on
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94f8b470f94218b25731acee65d8f9642447b144'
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
- who: r-94f8b470, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StudioUnoPalabras NFT: public, premium and claim mints need a signature from one stored signer, checked
    with OpenZeppelin 4.8 SignatureChecker (ECDSA first, ERC-1271 only after a mismatch), so a signer whose new
    real code does not answer ERC-1271 stops those mints until the live owner calls setSigner: PQ-17, INFORMATIONAL,
    rotate first (LESSONS 2026-12-09: 4.x stays a notice). Public minting is open at the block. Refuter agreed;
    it noted the card omits the allow-list mint, also signed but switched off at the block. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: publicMint requires signer.isValidSignatureNow (line 116, 235) with OZ 4.8 SignatureChecker, ECDSA first then ERC-1271 (lines 30-40); owner can call setSigner; public minting on, not paused"
  claims: "aa5923470e74869ce252ab016adba25c09145d207ac47330aa16c9b9a91de526"
related: []
---

## What happens

Public, premium and claim mints of this NFT need a signature from one stored signer key; public minting is open at the block. If that key's account takes real code that does not answer ERC-1271, those mints fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [Each signed mint](https://etherscan.io/address/0x94f8b470f94218b25731acee65d8f9642447b144#code) checks the stored signer with OpenZeppelin 4.8 SignatureChecker: ECDSA first, then ERC-1271.
- The signer [0x45c270aa…4da0](https://etherscan.io/address/0x45c270aa1ab991a879eda48d59c19aebc63f4da0) has no code; the owner 0xabf220de…01ec, an active account, can replace it with setSigner.

## Reviewer notes

### Mechanism

publicMint (line 116), allowListMint, premiumMint, premiumRequestedMint, claim and claimWithSignature each call a verify* helper that builds an eth_sign hash and returns signer.isValidSignatureNow(hash, sig) (lines 235, 247, 257, 268, 279, 291). The library is OpenZeppelin SignatureChecker v4.8: it calls ECDSA.tryRecover and accepts when the recovered address equals the stored signer (lines 30-33); otherwise it staticcalls isValidSignature on the signer and accepts the ERC-1271 magic value (lines 35-40). Under EIP-8151 a signer whose account has real code no longer recovers, so its signatures count only if that code answers ERC-1271. setSigner (lines 322-324, onlyOwner) replaces the key; the owner 0xabf220de is an account without code with nonce 183, and a simulated setSigner call from it succeeds. At the block the contract is not paused, public minting is on and allow-list minting is off; 1,337 tokens are minted. Paid mints forward 95% of msg.value to trustedWallet_A and the rest to trustedWallet_B (lines 296-305); the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path that makes EIP-8151 irrelevant: OpenZeppelin 4.8 tries ECDSA first and asks ERC-1271 only after a mismatch (SignatureChecker lines 30-40), so a signer whose new code does not answer ERC-1271 loses the mints; a code that answers it keeps them.
- Ruled out: a direct path: the owner can mint without a signature through privateMint (lines 205-224), but buyers cannot; this is a team-only path, not a replacement for the signed mints.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (the library forwards all gas), and no signature already held by another party is checked later; the signer only authorizes new mints.
- Ruled out: a key already with code: the signer 0x45c270aa has no code and nonce 0 at the block; it is the address recovered in all 1,180 recoveries the public table lists up to block 18,785,647.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
