---
id: sndnftminter-6c501584-rotate-signer-before-migrating
format: 2
title: Whitelist minting stops if the signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  name: SNDNFTMinter
  code: verified
  code_url: https://etherscan.io/address/0x6c5015841922f093d73a39bb97c6596390161bb3#code
  copies: 3
  family: e073eb11700a3d8096e0269db1f3bc15
  upgradeable: 'no'
  admin: '0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account takes real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: verify-call
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2217
  has: 'require(verify(info, signature), "SNDNFTMinter: signature is wrong!");'
  says: permitMint requires verify(info, signature) before minting
  for:
  - what
- id: recover
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2272
  has: address addr = digest.recover(signature);
  says: the signature is recovered with ECDSA.recover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2273
  has: return addr == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2066
  has: address public signer;
  says: the signer is a stored address
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2016
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: zero
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2017
  has: if (signer == address(0)) {
  says: an empty recovery is rejected as an invalid signature
  for:
  - what
- id: set-signer
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  lines:
  - 2131
  - 2134
  has: function setSigner(address _signer) public onlyOwner
  says: setSigner, onlyOwner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  fn: owner()(address)
  is: '0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f'
  is: empty
  says: the owner has no code, so it is an EOA
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f'
  is: 61
  says: the owner account has sent 61 transactions
  for:
  - evidence-2
- id: closed
  call: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  fn: permitMint(bool,uint8,uint32,bytes)
  args:
  - false
  - 1
  - 2000000000
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'SNDNFTMinter: not within the whitelist minting period'
  says: at the block permitMint reverts at the whitelist window check
  for:
  - evidence-3
  - what
- id: window
  call: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  fn: whitelistEnd()(uint32)
  is: 1721685600
  says: the whitelist window ends at Unix time 1721685600
  for:
  - evidence-3
- id: set-time
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  lines:
  - 2150
  - 2153
  has: function setTime(uint32 _wlStart, uint32 _wlEnd) public onlyOwner
  says: setTime, onlyOwner, sets the whitelist start and end
  for:
  - evidence-3
  - what
- id: window-require
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  lines:
  - 2204
  - 2208
  has: block.timestamp >= whitelistStart
  says: permitMint requires the block time inside the whitelist window
  for:
  - notes
- id: public-mint
  source: '0x6c5015841922f093d73a39bb97c6596390161bb3'
  file: SNDNFTMinter.sol
  line: 2175
  has: function mint(bool payEth) external payable
  says: the separate mint(bool) path takes no signature
  for:
  - notes
- id: signer-code
  code: '0x1d4f4c4c1247063593256cfa0845a9181d6731b6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6c501584, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Whitelist mints need an ECDSA signature from a stored signer; the whitelist window has ended at the
    block and the owner can reopen it with setTime; setSigner is onlyOwner. A signer with real code is refused;
    INFORMATIONAL PQ-17 migration notice. Fix: call setSigner before the signer takes real code. No corrections:
    the author''s draft and the refuter''s agreement stand.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ECDSA recovery with the stored signer (SNDNFTMinter.sol:2272-2273); setSigner/setTime are onlyOwner and the owner is a live EOA; window closed at block, reopenable."
  claims: "0e59803fb4d4e288446454f577f9faf9db9093373a25a53c92b24a6867789698"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ECDSA recovery with the stored signer (SNDNFTMinter.sol:2272-2273); setSigner/setTime are onlyOwner and the owner is a live EOA; window closed at block, reopenable."
  claims: "0e59803fb4d4e288446454f577f9faf9db9093373a25a53c92b24a6867789698"
related: []
---

## What happens

Whitelist mints need an ECDSA signature from one stored signer. If that signer's account takes real code, EIP-8151 makes its signatures fail, so whitelist mints stop until the owner sets a new signer; an EIP-7702 delegation keeps working. The whitelist window has ended; the owner can reopen it.

## Evidence

- [Source](https://etherscan.io/address/0x6c5015841922f093d73a39bb97c6596390161bb3#code) recovers each whitelist mint signature with ECDSA and compares it with the stored signer.
- The [owner](https://etherscan.io/address/0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f) can replace the signer with setSigner.
- The whitelist window has ended, and [setTime](https://etherscan.io/address/0x6c5015841922f093d73a39bb97c6596390161bb3#code) lets the owner reopen it.

## Reviewer notes

### Mechanism

permitMint (SNDNFTMinter.sol lines 2198-2248) requires the block time inside whitelistStart..whitelistEnd (lines 2204-2208), builds a MintInfo for _msgSender() with its nonce, category and expiry, and requires verify(info, signature) (line 2217). verify (lines 2267-2274) hashes the struct under EIP-712, recovers the signer with ECDSA.recover (line 2272; ECDSA.tryRecover calls ecrecover at line 2016) and returns addr == signer (line 2273), where signer is a storage address (line 2066). setSigner (lines 2131-2134, onlyOwner) replaces it; the owner is 0xc49ded5d4669ac8d4c4e2a564a98d6b34649654f, an EOA with nonce 61 and no code. At block 26,438,999 signer is 0x1d4f4c4c1247063593256cfa0845a9181d6731b6, an EOA with no code; whitelistEnd is 1721685600 and permitMint reverts at the window check. Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so ECDSA.tryRecover sees address(0) and reverts; permitMint fails for every signature until the owner sets a new signer. An EIP-7702 delegation still recovers. No ERC-1271 path and no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 path: verify only recovers the signature with ECDSA and compares it with the stored signer (lines 2267-2274); no isValidSignature call appears in the source.
- Ruled out: No fixed gas amount: ECDSA.recover forwards all gas to ecrecover (line 2016), so this is not a fixed-gas failure.
- Ruled out: permitMint is the only function that calls verify (line 2217); the separate public mint(bool) (line 2175) takes no signature, and airdrop (line 2162) is onlyOwner.
- Ruled out: The whitelist window is closed at the block (permitMint reverts at lines 2204-2208), but the owner is a live EOA (nonce 61, no code) and setTime is onlyOwner, so the path can be reopened; the contract is dormant, not closed for good.
- Ruled out: The signer account has no code at the block, so permitMint works while the window is open and the signer stays off real code.
- Ruled out: The study's row lists three addresses running this code; this card covers this address alone.
- Ruled out: The dossier has no replay record for this address, so the evidence is verified source and state read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
