---
id: bobtoken-c9746f73-signed-shortcut-lost
format: 2
title: BOB holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops only for a holder who moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9746f73cc33a36c2cd55b8aefd732586946cedd'
  name: BobToken
  code: verified
  code_url: https://etherscan.io/address/0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7#code
  proxy_of: '0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x71083c7f1dca054e3d96c833eb38500aa6881db9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell BOB holders to approve spenders by a direct approve call, not permit, once their accounts take real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0xc9746f73cc33a36c2cd55b8aefd732586946cedd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000052b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  says: the proxy runs BobToken at 0x52b5fb4b
  for:
  - notes
- id: permit-deadline
  source: '0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 58
  - 62
  has: _useNonce(owner), deadline
  says: permit checks the deadline and consumes the holder's nonce
  for:
  - what
- id: permit-recover
  source: '0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: _approve(owner, spender, value);
  says: the recovered signer must be the holder, and then the holder's allowance is set
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve-direct
  source: '0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 150
  - 154
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: transfers
  logs: '0xc9746f73cc33a36c2cd55b8aefd732586946cedd'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  min: 1
  says: the token moved in the last 2,000 blocks before the pinned block
  for:
  - what
- id: supply
  call: '0xc9746f73cc33a36c2cd55b8aefd732586946cedd'
  fn: totalSupply()(uint256)
  is: '226633682489800382787898021'
  says: the total supply at the block, 18 decimals
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-c9746f73, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BOB proxy running BobToken 0x52b5fb4b: permit accepts only the holder''s ECDSA signature, no
    isValidSignature in the code, nothing can pause it, the token moved in the last 2,000 blocks (live); approve
    direct; a holder can cancel a pending permit with useNonce. Re-rated LOW to INFORMATIONAL, PQ-19. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA from holder only, no isValidSignature; open (deadline, nonce, signer guards only); approve direct"
  claims: "a24800fdf9e7f52dea71d4bd3cb004b55b76f8489500dcc0581b709a7013c9d1"
related: []
---

## What happens

BOB lets a holder approve a spender with an ECDSA-signed permit that anyone can submit. Permit is open: it checks only the deadline, the holder's nonce and the signer. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and a direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7#code) recovers the signer with ECDSA and requires it to equal the holder; there is no ERC-1271 path.
- [approve](https://etherscan.io/address/0x52b5fb4b0f6572b8c44d0251cc224513ac5eb7e7#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy 0xc9746f73 delegates to BobToken 0x52b5fb4b (EIP-1967 slot). BobToken inherits OpenZeppelin ERC20PermitUpgradeable. permit (lines 49-72) reverts past the deadline, hashes the struct with the holder's next nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 148) and requires signer == owner, then calls _approve. BobToken adds no pause and does not override permit, _approve or _update. Guards read: the deadline is per call, the nonce is per holder (useNonce lets a holder burn one), and _approve rejects only a zero owner or spender. So the path is live at the block; Approval and Transfer events in the last 2,000 blocks show the token in use. approve (lines 150-154) gives the same allowance by a direct call. The total supply at the block is 226,633,682.489800382787898021 BOB.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA.recover (lines 62-69); the token's sources hold no isValidSignature.
- Ruled out: a pause or cap on permit: BobToken (lines 1-140) adds none; the max supply guards only mint.
- Ruled out: a rated issue: nothing here fails with nobody migrating; permit forwards all gas to the precompile through ECDSA.recover, and no signature is held by another party and rechecked later.
- Ruled out: the owner, a Safe proxy, can upgrade the token (_authorizeUpgrade onlyOwner, line 30), so the team could add ERC-1271 to permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
