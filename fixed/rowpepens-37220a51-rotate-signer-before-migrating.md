---
id: rowpepens-37220a51-rotate-signer-before-migrating
format: 2
title: Rowpepens mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Mints stop only if the signing key moves to real code; the owner can set a new signing key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  name: Rowpepens
  code: verified
  code_url: https://etherscan.io/address/0x37220a5148cbd54a205bb82f4640e491cc2692a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcab1e7593af52fd6104e7c67c8a1b80b2a867867'
value:
  usd: 22
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new system address with setSystemAddress before the current signing key's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  file: contracts/Rowpepen.sol
  line: 62
  has: if (!isValidSignature(keccak256(abi.encodePacked(msg.sender, nonce)), signature)) revert InvalidSignature();
  says: mint requires a signature over the minter's address and nonce
  for:
  - what
- id: open
  source: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  file: contracts/Rowpepen.sol
  lines:
  - 18
  - 19
  has: bool mintEnabled;
  says: systemAddress and mintEnabled are packed in one slot after Ownable's owner
  for:
  - what
- id: ecdsa
  source: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  file: contracts/Rowpepen.sol
  lines:
  - 84
  - 88
  has: return signedHash.recover(signature) == systemAddress;
  says: the signature is recovered with ECDSA only and must equal the stored system address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  file: contracts/Rowpepen.sol
  lines:
  - 319
  - 321
  has: function setSystemAddress(address _systemAddress) external onlyOwner {
  says: the owner can replace the system address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  file: contracts/Rowpepen.sol
  lines:
  - 329
  - 331
  has: '(bool sent, ) = payable(owner()).call{value: address(this).balance}("");'
  says: the ETH held goes only to the owner
  for:
  - whose
- id: signer
  storage: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  slot: 9
  is: '0x00000000000000000000000111768f8c352af988a2a936dcc9db42a74b1679de'
  says: systemAddress is 0x11768f8c352af988a2a936dcc9db42a74b1679de and mintEnabled is true
  for:
  - action
  - what
- id: ownerslot
  storage: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  slot: 8
  is: '0x000000000000000000000000cab1e7593af52fd6104e7c67c8a1b80b2a867867'
  says: slot 8 is Ownable's owner, which places systemAddress in slot 9
  for:
  - notes
- id: owner
  call: '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  fn: owner()(address)
  is: '0xcab1e7593af52fd6104e7c67c8a1b80b2a867867'
  says: the owner that can call setSystemAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xcab1e7593af52fd6104e7c67c8a1b80b2a867867'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xcab1e7593af52fd6104e7c67c8a1b80b2a867867'
  is: 155
  says: the owner has a nonce of 155
  for:
  - notes
- id: signercode
  code: '0x11768f8c352af988a2a936dcc9db42a74b1679de'
  is: empty
  says: the signing key's account has no code today
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x37220a5148cbd54a205bb82f4640e491cc2692a4'
  is: '12000000000000000'
  says: the contract holds 0.012 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37220a51, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rowpepens: mint needs an OpenZeppelin 4.9 ECDSA signature from the stored system address, no
    ERC-1271; the owner, a plain account, can replace it with setSystemAddress. LOW to INFORMATIONAL migration notice
    (PQ-17); minting open. Refuter agrees; verify_card accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires the OZ ECDSA signer to equal systemAddress, minting open (mintsig, ecdsa, open); the owner can setSystemAddress (setter, owner)"
  claims: "a3a3a593e13c93c607858e0258e4ec72b6fe2d484521ad8db7c632ad3a6384fd"
related: []
---

## What happens

Rowpepens mints an NFT only when a stored system address signs the minter's address and nonce with ECDSA. Minting is open at the block. If that key's account takes real code, every mint is refused until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x37220a5148cbd54a205bb82f4640e491cc2692a4#code) recovers the signature with ECDSA and compares it with the stored system address.
- [setSystemAddress](https://etherscan.io/address/0x37220a5148cbd54a205bb82f4640e491cc2692a4#code) lets the owner, an account without code, replace that address.

## Reviewer notes

### Mechanism

mint (Rowpepen.sol lines 56-80) requires msg.sender == tx.origin, mintEnabled, then isValidSignature(keccak256(msg.sender, nonce)). isValidSignature (lines 84-88) requires systemAddress to be set, applies the eth-signed-message prefix and compares OpenZeppelin 4.9 ECDSA.recover (ecrecover only, no ERC-1271) with systemAddress. Storage slot 9 holds systemAddress 0x11768f8c352af988a2a936dcc9db42a74b1679de with mintEnabled = 1 packed above it; that account has no code and a nonce of 0 (a server key, per the comments on lines 42 and 83). setSystemAddress (line 319) is onlyOwner; owner() is 0xcab1e7593af52fd6104e7c67c8a1b80b2a867867, an account without code with a nonce of 155, so it can rotate the key. The only ETH exit, withdraw (lines 329-332), sends the balance to the owner with a call forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the system address: isValidSignature uses only ECDSA.recover from OpenZeppelin 4.9 (lines 84-88), which never asks ERC-1271.
- Ruled out: a direct path for the same act: mint is the only minting function in Rowpepen.sol and it always checks the signature; the system address cannot mint for a user by a direct call, so this is not a signed shortcut (patterns.md step 3).
- Ruled out: a closed path: systemAddress is set and mintEnabled is true at the block (slot 9), and the owner is a live account; nobody called the contract in the 90 days before the block.
- Ruled out: a gas fault: OpenZeppelin's ecrecover forwards all gas, so nothing fails with nobody migrating.
- Ruled out: copies or proxies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
