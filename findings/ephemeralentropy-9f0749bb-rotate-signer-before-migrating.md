---
id: ephemeralentropy-9f0749bb-rotate-signer-before-migrating
format: 2
title: Ephemeral Entropy mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  name: EphemeralEntropy
  code: verified
  code_url: https://etherscan.io/address/0x9f0749bb1d015cdc982a53784d1b692ce5736e15#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf0580120bade91ddcddc889c6a370e175381b2b'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Call setSigner with a new relayer key before the current signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  file: src/EphemeralEntropy.sol
  line: 24
  has: contract EphemeralEntropy is ERC721, ERC2981, Ownable, EIP712 {
  says: the verified contract is EphemeralEntropy
  for:
  - name
- id: guard
  source: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  file: src/EphemeralEntropy.sol
  line: 115
  has: if (!_validSig(msg.sender, to, ash, blobHash, expiry, sig)) revert BadSignature();
  says: every mint requires a valid signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  file: src/EphemeralEntropy.sol
  line: 131
  has: return ECDSA.tryRecoverCalldata(hashCast(payer, to, ash, blobHash, expiry), sig) == signer;
  says: the ECDSA-recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  file: src/EphemeralEntropy.sol
  line: 140
  has: function setSigner(address s) external onlyOwner { if (s == address(0)) revert ZeroSigner(); signer = s;
    emit SignerSet(s); }
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  file: src/EphemeralEntropy.sol
  line: 96
  has: SafeTransferLib.safeTransferETH(treasury, msg.value);
  says: the mint price goes straight to the treasury
  for:
  - whose
- id: signer
  call: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  fn: signer()(address)
  is: '0x71956dcf2da5725d7db70d888676e78712774cc2'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x71956dcf2da5725d7db70d888676e78712774cc2'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  fn: owner()(address)
  is: '0xdf0580120bade91ddcddc889c6a370e175381b2b'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xdf0580120bade91ddcddc889c6a370e175381b2b'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xdf0580120bade91ddcddc889c6a370e175381b2b'
  is: 34
  says: the owner has sent transactions, so it is live
  for:
  - notes
- id: treasury
  call: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  fn: treasury()(address)
  is: '0xdf0580120bade91ddcddc889c6a370e175381b2b'
  says: the treasury that receives the mint price is the owner's account
  for:
  - whose
- id: supply
  call: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  fn: totalSupply()(uint256)
  is: 48
  says: 48 Seals are minted, below the cap of 1,000
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: minttx
  tx: '0x9876d470969482881d35a64d7d652d2c29d0219ed18ee83f9d225ac4095daa51'
  to: '0x9f0749bb1d015cdc982a53784d1b692ce5736e15'
  ok: true
  says: a signed mint succeeded at block 26,179,005
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f0749bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EphemeralEntropy: every mint needs one stored ECDSA signer; minting live; the owner can setSigner.
    PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EphemeralEntropy: every mint needs one stored ECDSA signer; live (48/1000, no pause); owner can setSigner. Checks back each part. PQ-17 INFORMATIONAL."
  claims: "f8767eb88f4b5fe478e533ce899470daf3b5704286b01320fffeb5b80a908328"
related: []
---

## What happens

This NFT mints a Seal only with an ECDSA signature from one stored signer key; 48 of 1,000 are minted. If that key's account takes real code, every mint fails until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9f0749bb1d015cdc982a53784d1b692ce5736e15#code) requires the recovered address to equal the stored signer for each mint.
- The [owner](https://etherscan.io/address/0xdf0580120bade91ddcddc889c6a370e175381b2b), a plain account, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

mint and mintMany call _mintSeal (lines 111-122), which checks expiry, one mint per ash and blob, the 1,000 cap, then _validSig (line 115). _validSig (lines 130-132) recovers the EIP-712 Cast(payer,to,ash,blobHash,expiry) digest with Solady tryRecoverCalldata, which forwards all gas to the precompile, and compares the result with the stored signer. Under EIP-8151 a signer with real code recovers to zero, which never equals the signer (setSigner refuses zero), so every mint reverts BadSignature. setSigner (line 140, onlyOwner) replaces the key. At block 26,438,999 the signer 0x7195...4cc2 is an account with no code and nonce 0 (it only signs off chain); the owner 0xdf05...1b2b is an account with no code, nonce 34, and is also the treasury. totalSupply is 48 of 1,000, and mints ran in the last 90 days, so the path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or other path for a signer with code: _validSig only compares the ECDSA result (line 131), and no mint skips _validSig (lines 93-122).
- Ruled out: a direct mint by the owner without a signature: no such function exists in the source.
- Ruled out: a fixed gas amount: tryRecoverCalldata calls the precompile with gas() (Solady ECDSA line 224).
- Ruled out: the contract holds no ETH: the price goes straight to the treasury (line 96), and the ETH balance is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
