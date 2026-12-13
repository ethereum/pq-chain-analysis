---
id: apex-723368d7-rotate-signer-before-migrating
format: 2
title: ApeX whitelist mint needs a new signer before that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the team can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  name: ApeX
  code: verified
  code_url: https://etherscan.io/address/0x723368d7e3bfcbd9143b205550bdfaf918bcda86#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1176006b50cc7478c09955b473b480de6eb26eb6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Install a new whitelist signer with setSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: use
  source: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  file: contracts/ApeX.sol
  line: 176
  has: if(_verifySignature(signer, hash, _voucher) == false) revert NotOnWhitelist();
  says: whitelistMint reverts unless the voucher verifies against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  file: contracts/ApeX.sol
  line: 259
  has: return _signer == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: the check is an ECDSA recovery compared with the signer, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  file: contracts/ApeX.sol
  line: 171
  has: if (!whitelistMintStarted) revert WhitelistMintNotStarted();
  says: whitelistMint works only while whitelistMintStarted is true
  for:
  - what
- id: toggle
  source: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  file: contracts/ApeX.sol
  lines:
  - 186
  - 188
  has: whitelistMintStarted = !whitelistMintStarted;
  says: toggleWhitelistMint, under onlyOwnerOrDev, reopens the whitelist mint
  for:
  - what
- id: setter
  source: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  file: contracts/ApeX.sol
  lines:
  - 253
  - 255
  has: function setSigner(address _signer) external onlyOwnerOrDev {
  says: setSigner replaces the stored signer, under onlyOwnerOrDev
  for:
  - action
  - evidence-2
  - justification
  - what
- id: who
  source: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  file: contracts/ApeX.sol
  line: 72
  has: require(msg.sender == gnosisSafeAddress || msg.sender == devWallet || msg.sender == owner());
  says: onlyOwnerOrDev admits the hardcoded Safe, the dev wallet or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: started
  call: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  fn: whitelistMintStarted()(bool)
  is: false
  says: the whitelist mint is closed at the block
  for:
  - what
- id: signer
  storage: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  slot: '0x8'
  is: '0x00000000000000000000000053d5a3a2405705487d10ca08b61f07defcf7bcdd'
  says: the stored signer is 0x53d5...bcdd
  for:
  - what
- id: signer-eoa
  code: '0x53d5a3a2405705487d10ca08b61f07defcf7bcdd'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: owner
  call: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  fn: owner()(address)
  is: '0x1176006b50cc7478c09955b473b480de6eb26eb6'
  says: the owner is a set account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x1176006b50cc7478c09955b473b480de6eb26eb6'
  is: 69
  says: the owner account has sent transactions
  for:
  - notes
- id: safe
  code: '0xbc3ed63c8db00b47471cfbd747632e24be5cb5cd'
  is: contract
  says: the hardcoded Safe exists at the block
  for:
  - evidence-2
- id: used
  tx: '0x6fdc40e8a0aca2143395583678f4787a0c884864f34cb2bbc6796445a1cfb35f'
  to: '0x723368d7e3bfcbd9143b205550bdfaf918bcda86'
  ok: true
  says: a whitelistMint call succeeded in March 2022
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-723368d7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: whitelistMint rejects a voucher unless ECDSA recovers the stored signer (slot 8, no code), the mint is gated by whitelistMintStarted (false) which toggleWhitelistMint can reopen, and setSigner is limited to the owner, the dev wallet or the hardcoded Safe, all of which exist and the owner is live."
  claims: "c6e7cb5e508eb9b9465731e4dcd65f06f78f52a9a8860f674f1d8f70861e02d7"
related: []
---

## What happens

ApeX mints whitelist NFTs only on a voucher signed by one stored key, checked with ECDSA. The whitelist mint is closed at this block; the team can reopen it and replace the key. If that key moves to real code, vouchers fail; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x723368d7e3bfcbd9143b205550bdfaf918bcda86#code) rejects a voucher unless ECDSA recovers the stored signer.
- [setSigner](https://etherscan.io/address/0x723368d7e3bfcbd9143b205550bdfaf918bcda86#code) replaces the signer; the owner, a dev wallet or the team's Safe can call it.

## Reviewer notes

### Mechanism

whitelistMint (lines 164-184) requires msg.sender to be the receiver and whitelistMintStarted to be true, hashes the receiver and its allowance, and calls _verifySignature(signer, ...), which compares the stored signer with ECDSA.recover of the eth-signed hash (line 259); a mismatch reverts NotOnWhitelist. The signer sits in storage slot 8 (0x53d5...bcdd, an account with no code and nonce 0) and setSigner (lines 253-255) replaces it under onlyOwnerOrDev (line 72): the hardcoded Safe 0xbc3e...b5cd (3 of 6), the hardcoded dev wallet 0x29c3...d671 (EOA, nonce 186) or owner() 0x1176...6eb6 (EOA, nonce 69). At the block whitelistMintStarted is false, so the signed path is dormant; toggleWhitelistMint (lines 186-188), under the same modifier, reopens it. The signed path was used in March 2022 (e.g. tx 0x6fdc40e8..., a whitelistMint call that succeeded).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature compares only the ECDSA-recovered address (line 259).
- Ruled out: path closed for good: whitelistMintStarted is false, but toggleWhitelistMint can set it again and its callers are live (owner EOA nonce 69, dev EOA nonce 186, Safe with code).
- Ruled out: a fixed gas amount or a rated issue: the recovery goes through OpenZeppelin ECDSA, which forwards all gas; no replay is listed for this code.
- Ruled out: a voucher another party holds and that the signer could void (PQ-15): a voucher only lets its holder mint by paying 0.1 ETH per token, and the team can already stop it by closing the whitelist mint or replacing the signer without migrating.
- Ruled out: generalMint mints without a signature (up to 3, once per wallet) when mintStarted is on; it is also off at the block, and it does not honour whitelist allowances, so it is a second way to mint, not the same act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
