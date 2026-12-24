---
id: sotoken-e5693a1d-fixed-signer
format: 2
title: SoToken airdrop claims stop if their unreplaceable signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  name: SoToken
  code: verified
  code_url: https://etherscan.io/address/0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693#code
  copies: 1
value:
  usd: 160
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: 'Keep the airdrop signer''s account free of real code while signed claims are unclaimed: each claim is checked
  when made.'
evidence_level: source
checks:
- id: recover
  source: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  file: contracts/SoToken.sol
  line: 79
  has: airdropSigner[airdropType] != address(0) && ECDSA.recover(digest, v, r, s) == airdropSigner[airdropType]
  says: claim requires the ECDSA-recovered address to equal the stored, nonzero airdrop signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  file: contracts/SoToken.sol
  line: 83
  has: IERC20(address(this)).safeTransferFrom(airdropProvider[airdropType], _msgSender(), amount);
  says: a valid claim moves the amount from the provider to the claimant
  for:
  - what
- id: setter
  source: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  file: contracts/SoToken.sol
  lines:
  - 107
  - 109
  has: function setAirdropSigner(uint8 airdropType, address signer) public onlyOwner
  says: only the owner can replace the airdrop signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address, so no owner-only function can be called
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  fn: airdropSigner(uint8)(address)
  args:
  - 0
  is: '0x22792eeba92b2caf432789634beaddc03cf9d6d4'
  says: airdrop type 0 has a signer set
  for:
  - action
  - what
- id: provider
  call: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  fn: airdropProvider(uint8)(address)
  args:
  - 0
  is: '0x1fcbc35a769face382e6a1978a5943bc89e9f178'
  says: airdrop type 0 has a provider set
  for:
  - what
- id: allowance
  call: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1fcbc35a769face382e6a1978a5943bc89e9f178'
  - '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  is: 100815887278625722233
  says: the provider still allows the token to move 100.8 SO for claims
  for:
  - what
- id: whitelist
  call: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  fn: transferWhitelist(address)(bool)
  args:
  - '0x1fcbc35a769face382e6a1978a5943bc89e9f178'
  is: true
  says: the provider is whitelisted, so its transfers pass while the token is paused
  for:
  - notes
- id: paused
  call: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  fn: paused()(bool)
  is: true
  says: the token is paused
  for:
  - notes
- id: signer-nonce
  nonce: '0x22792eeba92b2caf432789634beaddc03cf9d6d4'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: signer-code
  code: '0x22792eeba92b2caf432789634beaddc03cf9d6d4'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: claimtx
  tx: '0xb3cca386652d8fa18675fb46c7d64d3a2d73a32599fc196db98042a2b6273648'
  to: '0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693'
  ok: true
  says: a claim to this token succeeded
  for:
  - evidence-3
- id: "who-sends"
  source: "0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693"
  file: "contracts/SoToken.sol"
  line: 74
  has: "require(!airdropClaimed[airdropType][_msgSender()], 'Claimed');"
  says: "claim acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  tx: "0x6e263b16cc612496b85bdc1160db7f30f49b56034011649218393fc416a55045"
  ok: true
  says: "one plain transfer from another account brought the 160 USDC; the contract has no function that moves it"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5693a1d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: signing before the signer takes code saves nothing, since the recovery runs at claim
    time; the card should say keep the airdrop signer''s account free of real code (an EIP-7702 delegation only)
    while any signed claim is outstanding (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SO token (verified): claim requires the ECDSA-recovered address to equal the stored airdrop signer
    (line 79); owner() is zero, so setAirdropSigner can no longer be called and the key is fixed: moved to fixed-signer.
    Claim path open but small (provider allows 100.8 SO). Refuter objected that the action (sign claims early) helps
    nothing because the signature is checked at claim time: corrected by the reader to keep the signer''s account
    free of real code while signed claims are unclaimed. PQ-17, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SO token (verified): claim requires the ECDSA-recovered address to equal the stored airdrop signer (line 79); owner() is zero, so setAirdropSigner can no longer be called and the key is fixed: move..."
  claims: "67ce651f05b341458151b0681220b3ccbe8180f38a5b33ef7bc4bb273f695b8c"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SoToken: claim needs the fixed airdrop signer's ECDSA and owner is zero, so no replacement; 100.8 SO of the provider's allowance remains."
  claims: "67ce651f05b341458151b0681220b3ccbe8180f38a5b33ef7bc4bb273f695b8c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the airdrop; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "2d4eab2dca1265544eeec9dd217ee6d4dcd8558320557235d282f09dc5062cb2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants hold the key's signature and lose the airdrop; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e43333c2d45b2243f833326f04787c4c276407ea3fb81b1414d0989b47548d1f"
related: []
---

## What happens

SoToken pays airdrop claims from a provider's tokens on a signature from one stored key that nobody can replace: the owner is the zero address. If its account takes real code, claims fail and claimants cannot make it vouch; an EIP-7702 delegation keeps working. 100.8 SO of allowance is left.

## Evidence

- [claim](https://etherscan.io/address/0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693#code) recovers the signature with ECDSA and requires it to equal the stored airdrop signer.
- [setAirdropSigner](https://etherscan.io/address/0xe5693a1df0d23bc3ad3242c47e5b2c25a1f7d693#code) is owner-only, and the owner is the zero address.
- [A claim](https://etherscan.io/tx/0xb3cca386652d8fa18675fb46c7d64d3a2d73a32599fc196db98042a2b6273648) succeeded through this path.

## Reviewer notes

### Mechanism

claim (SoToken.sol, lines 65-89) builds an EIP-712 digest of the sender, amount, inviter and rewards, recovers it with OpenZeppelin ECDSA (line 79) and requires a nonzero airdropSigner[type] equal to the recovered address, then moves tokens from airdropProvider[type] with transferFrom (lines 83-86) and marks the sender as claimed. Guards at the block: type 0 has signer 0x22792eeb... (nonce 0, no code) and provider 0x1fcbc35a... (an account with no code, nonce 2); the provider's allowance to the token is 100.8 SO (it can raise it with approve) and its balance is 9.6 billion SO; the token is paused, but the provider is whitelisted, so its transfers pass (line 140). Types 1 to 3 have no signer. setAirdropSigner, setAirdrop, setTransferWhitelist and unpause are onlyOwner, and owner() is the zero address, so the signer, the provider and the whitelist are fixed. The path is open, small and long unused. Amended text: claimants send the key's signature and lose the airdrop when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim calls only ECDSA.recover (line 79).
- Ruled out: path closed for good: the signer is set, the provider is whitelisted and still has 100.8 SO of allowance, which it can raise itself with approve.
- Ruled out: a rated issue: the recovery uses OpenZeppelin ECDSA with all gas forwarded, and no signature is rechecked later; claims break only if the signer moves to real code.
- Ruled out: the 160 USDC the token holds: no function in the source moves it, and the claim path does not touch it; whose it is is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
