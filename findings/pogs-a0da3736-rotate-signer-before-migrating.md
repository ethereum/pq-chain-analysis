---
id: pogs-a0da3736-rotate-signer-before-migrating
format: 2
title: Pogs must rotate its allow-list signer before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  name: Pogs
  code: verified
  code_url: https://etherscan.io/address/0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xec410f9f0dbd534d59f5560d66647a5710d0b3e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allow-list signer with setAllowListSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  file: src/Pogs.sol
  lines:
  - 135
  - 140
  has: allowListSigner == getTicket(user, ticketNumber, session) .toEthSignedMessageHash() .recover(signature)
  says: the ticket signer is recovered with ECDSA and compared with the stored allowListSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: recovery uses the ecrecover precompile and treats an empty answer as an invalid signature
  for:
  - evidence-1
  - what
- id: signer
  call: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  fn: allowListSigner()(address)
  is: '0x7670B7006839650B3624ecef2a60C7d79586561b'
  says: the allow-list signer is set to this address at the block
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: signercode
  code: '0x7670b7006839650b3624ecef2a60c7d79586561b'
  is: empty
  bytes: 0
  says: the signer account holds no real code at the block
  for:
  - notes
- id: rotate
  source: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  file: src/Pogs.sol
  lines:
  - 270
  - 273
  has: function setAllowListSigner(address _signer) external onlyOwner
  says: setAllowListSigner replaces the stored signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsession
  source: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  file: src/Pogs.sol
  lines:
  - 277
  - 279
  has: function setSession(uint8 session) external onlyOwner
  says: the owner can change the sale session
  for:
  - notes
- id: owner
  call: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  fn: owner()(address)
  is: '0xec410f9f0dbd534d59f5560d66647a5710d0b3e4'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xec410f9f0dbd534d59f5560d66647a5710d0b3e4'
  is: empty
  bytes: 0
  says: the owner is an account with no real code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xec410f9f0dbd534d59f5560d66647a5710d0b3e4'
  is: 15
  says: the owner has sent transactions, so it is a live account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: session
  call: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  fn: activeSession()(uint8)
  is: 0
  says: the sale session is inactive at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens have been minted at the block
  for:
  - evidence-3
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s pinned commit: ecrecover returns nothing when the recovered account has real code'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a0da3736, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): Pogs mints tickets with an ECDSA signature
    recovering to a stored allowListSigner that setAllowListSigner (onlyOwner) replaces; no ERC-1271 path. At block
    26,438,999 the session is inactive and totalSupply is 0, so the signed path is dormant, not closed (mintWithTicket
    binds the session value and the live owner, no code, nonce 15, can call setSession); the signer 0x7670... has
    no code (nonce 0). A signer account taking real code stops recovering until replaced, a 7702 delegation keeps
    working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: mintWithTicket recovers ECDSA against stored allowListSigner replaceable by onlyOwner; session inactive and totalSupply 0 so dormant but reopenable; no ERC-1271."
  claims: "1008d00eefcf5cc9a327e44bbc9a8c943a961580079b3a115615c9b1f8c709b7"
related: []
---

## What happens

Pogs's ticket mint accepts ECDSA signatures from one stored signer, which the owner can replace. If that signer account takes real code, its signatures stop recovering and ticket mints fail until a new signer is set. At the block the session is inactive and no tokens are minted.

## Evidence

- The [verified source](https://etherscan.io/address/0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb#code) recovers the ticket signer with ECDSA and compares it with allowListSigner.
- [setAllowListSigner](https://etherscan.io/address/0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb#code) is owner-only; the owner is an account with no real code that has sent transactions, and the signer is set.
- At the block the [contract](https://etherscan.io/address/0xa0da37361053723e0f1d5f6d1ec7dfc648044ecb) has an inactive session and no tokens minted.

## Reviewer notes

### Mechanism

mintWithTicket loops over ticketNumbers and calls _verifyTicket(_msgSender(), ticketNumber, bin, bit, uint8(activeSession), signature). _verifyTicket builds keccak256(abi.encodePacked(user, ticketNumber, session)), calls toEthSignedMessageHash().recover(signature) (OpenZeppelin ECDSA, which calls ecrecover at ECDSA.sol line 139 and turns address(0) into revert 'ECDSA: invalid signature'), and accepts only when the recovered address equals allowListSigner (Pogs.sol lines 135-144) and the ticket bit is unclaimed. setAllowListSigner is onlyOwner (lines 270-273); the owner is an EOA with no code and nonce 15, and allowListSigner is set to an EOA with no code and nonce 0. At the block activeSession is 0 (inactive) and totalSupply is 0; mintWithTicket does not require an allow-list session, it only binds the signature to uint8(activeSession), so the signed path is dormant in use but not closed: the owner can setSession and replace the signer. Under EIP-8151 ecrecover returns empty when the recovered account has real code, so the signer's signatures stop being accepted once its account takes real code; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: none; _verifyTicket compares the ECDSA-recovered address directly with allowListSigner (Pogs.sol lines 135-144).
- Ruled out: Path closed: no; allowListSigner is set to 0x7670B7006839650B3624ecef2a60C7d79586561b (no real code, nonce 0), owner 0xec410f9f0dbd534d59f5560d66647a5710d0b3e4 has no code and nonce 15, and the owner can call setAllowListSigner and setSession. The sale is dormant at the block (session 0, totalSupply 0), not closed.
- Ruled out: Fixed gas on recovery: ECDSA.sol line 139 calls ecrecover with all remaining gas, so no fixed-gas issue (PQ-14) applies; the dossier has no replays.
- Ruled out: Direct path: mint() is a separate public-sale function (session PUBLIC only) and does not replace the signed ticket mint; the signer key itself has no direct call to authorise tickets.
- Ruled out: Copies and proxy: the address runs its own verified source, not a proxy implementation, and the dossier lists no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
