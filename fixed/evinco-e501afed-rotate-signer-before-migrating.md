---
id: evinco-e501afed-rotate-signer-before-migrating
format: 2
title: Evinco whitelist passes stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  name: Evinco
  label: 'Evinco: EVINCO Token'
  code: verified
  code_url: https://etherscan.io/address/0xe501afedfef8715471d8b4b4ebc3fd89034e5578#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe233ec68951ea8a0d397c280b15e1fb37fcd1619'
value:
  usd: 7579
  whose: operator
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Replace the whitelist signer with setSigned before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  file: contracts/Evinco.sol
  line: 90
  has: return hash.toEthSignedMessageHash().recover(signature);
  says: the pass signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  file: contracts/Evinco.sol
  line: 82
  has: return (_checkHash(hash, signature) == _getSigned());
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: wlgate
  source: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  file: contracts/Evinco.sol
  lines:
  - 105
  - 106
  has: require(_verify(hash, signature), "Invalid Signature");
  says: whitelistMint requires the sale to be live and a valid signature
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  slot: '0xa'
  is: '0x0000000000000000000000003b1d9c74af8c6ba50433101292e8eaf7cb3bcaad'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x3b1d9c74af8c6ba50433101292e8eaf7cb3bcaad'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: setsigned
  source: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  file: contracts/Evinco.sol
  lines:
  - 155
  - 157
  has: function setSigned(address _newSign) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  file: contracts/Evinco.sol
  lines:
  - 171
  - 177
  has: function toggleWLMint() public onlyOwner {
  says: the owner can switch whitelist minting on or off
  for:
  - evidence-2
  - what
- id: owner
  call: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  fn: owner()(address)
  is: '0xe233ec68951ea8a0d397c280b15e1fb37fcd1619'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  nonce: '0xe233ec68951ea8a0d397c280b15e1fb37fcd1619'
  is: 26
  says: the owner is an account that has sent 26 transactions
  for:
  - justification
- id: wloff
  call: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  fn: wlMintLive()(uint256)
  is: '0'
  says: whitelist minting is off at the block
  for:
  - what
- id: pubon
  call: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  fn: publicMintLive()(uint256)
  is: '1'
  says: public minting is open at the block
  for:
  - what
- id: withdraw
  source: '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  file: contracts/Evinco.sol
  lines:
  - 179
  - 189
  has: function withdrawSplitFunds() external onlyOwner {
  says: the held ETH is mint proceeds that the owner splits among fixed payees
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe501afedfef8715471d8b4b4ebc3fd89034e5578'
  is: '4200000000000000000'
  says: the contract holds 4.2 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e501afed, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). Evinco''s whitelist mint accepts a pass only when
    ecrecover returns the one stored signer, with no ERC-1271 path; the owner, a live account without code, can
    replace it with setSigned. Whitelist minting is off but the owner can turn it back on (1,511 of 5,555 minted),
    so the path is dormant, not closed. The 4.2 ETH is the operator''s own mint proceeds. The refuter agreed, with
    no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint (Evinco.sol:105-106) requires an ECDSA pass equal to _signAddr (lines 82, 90); owner-only setSigned (155-157) and toggleWLMint; wlMintLive 0, publicMintLive 1."
  claims: "70c6338e2bd83438825320e849208fb61d138afa8945250559f89d2243d2b255"
related: []
---

## What happens

Evinco's whitelist mint accepts a buyer only with a pass that one stored signer key signs with ECDSA. At this block whitelist minting is off, public minting is open, and the owner can turn it back on. If the signer's account takes real code, passes fail until the owner sets a new signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xe501afedfef8715471d8b4b4ebc3fd89034e5578#code) recovers the pass signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0xe233ec68951ea8a0d397c280b15e1fb37fcd1619) can replace the signer with setSigned and switch whitelist minting on or off.

## Reviewer notes

### Mechanism

whitelistMint (lines 98-125) requires wlMintLive == 1, then _verify (lines 77-83), which recovers the signature over the eth-signed hash with OpenZeppelin ECDSA (line 90) and compares it with _signAddr (storage slot 10). The hash must equal keccak256(abi.encode(msg.sender, max, price)). setSigned (lines 155-157, onlyOwner) replaces _signAddr; toggleWLMint (lines 171-177, onlyOwner) switches the whitelist sale. publicMint (lines 127-140) needs no signature. withdrawSplitFunds (lines 179-191, onlyOwner) sends the held ETH to seven fixed payees. At block 26,438,999: signer 0x3b1d9c74af8c6ba50433101292e8eaf7cb3bcaad (no code, nonce 0), owner 0xe233ec68951ea8a0d397c280b15e1fb37fcd1619 (no code, nonce 26), wlMintLive 0, publicMintLive 1, 1,511 of 5,555 minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify only compares the recovered address with the stored signer (line 82).
- Ruled out: path closed for good: whitelist minting is off, but the owner is an account without code that has sent 26 transactions and can call toggleWLMint.
- Ruled out: a break with nobody migrating: the recovery uses OpenZeppelin ECDSA through a call that forwards all gas, and the dossier lists no replay that fails.
- Ruled out: the signer being unset: slot 10 holds 0x3b1d9c74af8c6ba50433101292e8eaf7cb3bcaad, the address recovered in 604 whitelist mints in 2022.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
