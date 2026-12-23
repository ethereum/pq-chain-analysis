---
id: dininhopets-a98ed012-rotate-signer-before-migrating
format: 2
title: Dininho Pets whitelist signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints stop only if the signer key moves to real code; the owner can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  name: DininhoPets
  code: verified
  code_url: https://etherscan.io/address/0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x58c7c8517a0b5ea38c8d0e199663a476d835dddd'
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the whitelist signer with setSignerPublicKey before that key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  file: contracts/Airdrop.sol
  line: 39
  has: require(_recoverAddress(msg.sender, amount, signature) == _signerPublicKey, "account is not whitelisted");
  says: whitelistMint accepts only a signature that recovers to the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  slot: '0xf'
  is: '0x00000000000000000000000006890c0a9ceec665435cffe3d27cadb907d33603'
  says: the stored signer key is 0x06890c0a9ceec665435cffe3d27cadb907d33603
  for:
  - justification
  - what
- id: signercode
  code: '0x06890c0a9ceec665435cffe3d27cadb907d33603'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - justification
  - what
- id: rotate
  source: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  file: contracts/Airdrop.sol
  lines:
  - 75
  - 77
  has: function setSignerPublicKey(address signerPublicKey_) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  fn: owner()(address)
  is: '0x58c7c8517a0b5ea38c8d0e199663a476d835dddd'
  says: the owner is set
  for:
  - action
  - justification
  - what
  - whose
- id: ownernonce
  nonce: '0x58c7c8517a0b5ea38c8d0e199663a476d835dddd'
  min: 239
  says: the owner account has sent transactions and is live
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  fn: totalSupply()(uint256)
  is: '955'
  says: 955 tokens are minted, below the cap of 3,333
  for:
  - what
- id: withdraw
  source: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  file: contracts/Airdrop.sol
  lines:
  - 95
  - 96
  has: require(payable(msg.sender).send(address(this).balance));
  says: the ETH held is mint proceeds that the owner withdraws
  for:
  - whose
- id: publicactive
  call: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  fn: isPublicSalesActive()(bool)
  is: 'false'
  says: the paid public mint is closed at the block
  for:
  - what
- id: publicts
  call: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  fn: publicSalesTimestamp()(uint256)
  is: '1991229634'
  says: the public mint's start time is set to 2033
  for:
  - what
- id: publicset
  source: '0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b'
  file: contracts/Airdrop.sol
  lines:
  - 91
  - 93
  has: function setPublicSalesTimestamp(uint timestamp) external onlyOwner {
  says: the owner can change the public mint's start time
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a98ed012, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DininhoPets (verified): free whitelist mints need an ECDSA signature from one stored signer key,
    no ERC-1271 path; the owner, a live account, can replace it with setSignerPublicKey: migration notice, INFORMATIONAL
    (PQ-17), down from the study''s LOW. The paid public mint opens only in 2033 (owner-settable). The refuter agreed.
    Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint requires ECDSA signer == _signerPublicKey (Airdrop.sol:39); onlyOwner setSignerPublicKey (75-77), live owner (nonce 239); public mint closed, timestamp 1991229634"
  claims: "e507dbc41101afd40911def4e6b8fda44caf7a7c41518b5c214b6520989038d6"
related: []
---

## What happens

This NFT gives free whitelist mints for an ECDSA signature from one stored signer key. If that key's account takes real code, whitelist mints stop; an EIP-7702 delegation still works. The owner can replace the key. The paid public mint is closed until 2033.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xa98ed012eba22c6b0bf9149669025a1b56cb0c3b#code) requires the recovered address to equal the stored signer key; setSignerPublicKey lets the owner replace it.

## Reviewer notes

### Mechanism

whitelistMint (Airdrop.sol, lines 38-45) recovers an EIP-712 signature over (account, amount) with OpenZeppelin ECDSA.recover and requires it to equal _signerPublicKey (line 19, storage slot 15, 0x06890c0a9ceec665435cffe3d27cadb907d33603 at the block, an account with no code and nonce 0). It then checks the supply cap (955 of 3,333 minted) and one whitelist mint per account. There is no time window on this path, so it is open at the block. setSignerPublicKey (lines 75-77) is onlyOwner; the owner is 0x58c7c8517a0b5ea38c8d0e199663a476d835dddd, an account with no code and 239 transactions, so it can act. The paid public mint (lines 26-36, 0.001 ETH, at most 3 per account) needs no signature but is closed at the block: publicSalesTimestamp is 1991229634 (2033), and setPublicSalesTimestamp (lines 91-93, onlyOwner) can move it. Whitelist minting is therefore the only mint open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whitelistMint compares only the ECDSA-recovered address (line 39).
- Ruled out: a closed path: totalSupply is 955 against maxSupply 3,333 and whitelistMint has no time guard.
- Ruled out: an unset key: slot 15 holds 0x06890c0a9ceec665435cffe3d27cadb907d33603, an account with no code.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA.recover, which uses Solidity's ecrecover with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
