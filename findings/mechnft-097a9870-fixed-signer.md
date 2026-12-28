---
id: mechnft-097a9870-fixed-signer
format: 2
title: Mech NFT allowlist mint stops if its fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the allowlist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x097a98702e111791d031fa4e3350553c92d56af6'
  name: MechNFT
  code: verified
  code_url: https://etherscan.io/address/0x097a98702e111791d031fa4e3350553c92d56af6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc413df5737b95d07bc7d114e98184608d9c4bb08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 21
impact: liveness
unfixed: third-party
action: 'Keep the allowlist signer''s account free of real code, or mint by public rounds or airdrops: the signer
  key cannot be replaced.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x097a98702e111791d031fa4e3350553c92d56af6'
  file: src/MechNFT.sol
  line: 233
  has: return signerAddress == ecrecover(signedHash, v, r, s);
  says: isAuthorized compares the address ecrecover returns with the stored signerAddress, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x097a98702e111791d031fa4e3350553c92d56af6'
  file: src/MechNFT.sol
  line: 114
  has: require(isAuthorized(msg.sender, v, r, s), "Invalid signature");
  says: whitelistMint reverts unless isAuthorized returns true
  for:
  - what
- id: ctor
  source: '0x097a98702e111791d031fa4e3350553c92d56af6'
  file: src/MechNFT.sol
  lines:
  - 39
  - 54
  has: signerAddress = _signerAddress;
  says: the constructor sets signerAddress
  for:
  - action
  - evidence-1
  - what
- id: nosetter1
  selector: '0x097a98702e111791d031fa4e3350553c92d56af6'
  fn: setSignerAddress(address)
  absent: true
  says: the runtime code has no setSignerAddress function
  for:
  - action
  - evidence-1
  - what
- id: nosetter2
  selector: '0x097a98702e111791d031fa4e3350553c92d56af6'
  fn: setSigner(address)
  absent: true
  says: the runtime code has no setSigner function
  for:
  - action
  - evidence-1
  - what
- id: signer
  call: '0x097a98702e111791d031fa4e3350553c92d56af6'
  fn: signerAddress()(address)
  is: '0xc413df5737b95d07bc7d114e98184608d9c4bb08'
  says: the signer at the block
  for:
  - what
- id: owner
  call: '0x097a98702e111791d031fa4e3350553c92d56af6'
  fn: owner()(address)
  is: '0xc413df5737b95d07bc7d114e98184608d9c4bb08'
  says: the owner is the same address as the signer
  for:
  - what
- id: ownercode
  code: '0xc413df5737b95d07bc7d114e98184608d9c4bb08'
  is: empty
  says: the owner and signer has no code at the block
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xc413df5737b95d07bc7d114e98184608d9c4bb08'
  min: 189
  says: the owner and signer is a live key that has sent transactions
  for:
  - justification
  - what
- id: count
  call: '0x097a98702e111791d031fa4e3350553c92d56af6'
  fn: mintConfigCount()(uint256)
  is: 1
  says: one mint round is configured
  for:
  - evidence-2
  - what
- id: round
  call: '0x097a98702e111791d031fa4e3350553c92d56af6'
  fn: mintConfigs(uint256)(uint256,uint256,uint256,uint64,uint64,uint8)
  args:
  - 0
  is:
  - 1671075600
  - 1671505200
  - 0
  - 3333
  - 1
  - 0
  says: round 0 is an allowlist round (stage 0) from 2022-12-15 to 2022-12-20 03:00 UTC
  for:
  - evidence-2
  - what
- id: setmint
  source: '0x097a98702e111791d031fa4e3350553c92d56af6'
  file: src/MechNFT.sol
  lines:
  - 173
  - 197
  has: MintStage stage ) external onlyOwner { if (roundIndex >= mintConfigCount) { mintConfigCount++; }
  says: the owner can add mint rounds and set the current round
  for:
  - what
- id: public
  source: '0x097a98702e111791d031fa4e3350553c92d56af6'
  file: src/MechNFT.sol
  lines:
  - 124
  - 130
  has: checkMintConstraint(MintStage.Public, quantity) { mintCallback(quantity, currentRoundIndex); _safeMint(msg.sender,
    quantity);
  says: a public round mints without a signature
  for:
  - action
  - justification
- id: airdrop
  source: '0x097a98702e111791d031fa4e3350553c92d56af6'
  file: src/MechNFT.sol
  lines:
  - 137
  - 144
  has: function mintForAirdrop(address[] memory addresses, uint256 quantity) external onlyOwner
  says: the owner can mint to any addresses without a signature
  for:
  - action
  - justification
- id: "who-sends"
  source: "0x097a98702e111791d031fa4e3350553c92d56af6"
  file: "src/MechNFT.sol"
  line: 117
  has: "_safeMint(msg.sender, quantity);"
  says: "whitelistMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-097a9870, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LOW to INFORMATIONAL and moved to fixed-signer (PQ-17): MechNFT''s allowlist signer is set only
    in the constructor; setMintConfig writes rounds only. Dormant: the only round ended 2022-12-20, the live owner
    can open more. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlist mint ECDSA vs constructor-set signer, no setter selectors; state stated: only round ended Dec 2022, live owner can open more"
  claims: "88e601678859e575ec4e03d9420d90e28bd2a334f5f8b0ea7b407660bac7dc9a"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the allowlist round ended in 2022 and the owner can open public rounds or airdrop without a signature; the contract holds $0; allowlisted buyers cannot make the owner-signer vouch."
  claims: "0bdec8614da4b1ac3956217c371ef0bcf6bddadd3c1f018dccbdb87711dd221d"
related: []
---

## What happens

The allowlist mint accepts only signatures of one signer, set at deployment and also the owner; no function replaces it. Its only round ended in December 2022; the owner can open more. If the signer's account takes real code, allowlist mints fail. Allowlisted buyers cannot make it vouch.

## Evidence

- [isAuthorized](https://etherscan.io/address/0x097a98702e111791d031fa4e3350553c92d56af6#code) compares the ecrecover result with signerAddress, which only the constructor sets.
- [mintConfigs(0)](https://etherscan.io/address/0x097a98702e111791d031fa4e3350553c92d56af6#readContract) is the only round, an allowlist round that ended on 2022-12-20.

## Reviewer notes

### Mechanism

whitelistMint (MechNFT.sol, lines 108-122) requires isAuthorized(msg.sender, v, r, s). isAuthorized (lines 222-234) hashes the sender as an eth_sign message and returns signerAddress == ecrecover(...). signerAddress is written only in the constructor (line 49); no function in the verified source assigns it, and the code has no setSignerAddress or setSigner selector. At the block signerAddress and owner() are the same EOA, 0xc413df5737b95d07bc7d114e98184608d9c4bb08 (no code, nonce 189). mintConfigCount is 1: round 0 is a Whitelist round (stage 0) from 2022-12-15 to 2022-12-20, so whitelistMint is dormant. The owner can open new rounds with setMintConfig and setCurrentRoundIndex (onlyOwner, lines 173-197), including Public rounds that mint without a signature (mint, lines 124-135), and can mint with mintForAirdrop (lines 137-144). Those owner functions check msg.sender, so they keep working after the owner's account takes real code. Under EIP-8151 a signer with real code makes ecrecover return nothing, which Solidity reads as zero, so isAuthorized returns false and allowlist mints revert. transferOwnership does not change signerAddress. Amended text: allowlisted buyers need the key's signature and lose the allowlist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the signer: isAuthorized has none (lines 222-234).
- Ruled out: a function that replaces the signer (the row's old note named setMintConfig): setMintConfig writes only round settings (lines 177-197); only the constructor writes signerAddress (line 49), so the root issue is a fixed signer, not one that can be rotated.
- Ruled out: path closed for good: the owner is a live EOA (no code, nonce 189) and can open a new allowlist round with setMintConfig, so the path is dormant, not closed.
- Ruled out: breaks by itself: ecrecover is the Solidity builtin with all gas forwarded, no fixed gas amount; the dossier lists no replays.
- Ruled out: unused or proxy code: the address is not a proxy, the dossier lists no copies or dependents, totalSupply() is 769 at the block, and the dossier records 21 calls in 90 days (token transfers).
- Ruled out: the dossier's example recovery transaction 0xf2894348f82d1b4f1a026bbb45c440eeb6ca2503200f370cf8330c4404557ea5 reverted, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
