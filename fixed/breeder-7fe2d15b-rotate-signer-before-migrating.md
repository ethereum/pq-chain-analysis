---
id: breeder-7fe2d15b-rotate-signer-before-migrating
format: 2
title: Breeder whitelist signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist mints stop if the signing key's account takes real code; the owner can set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  name: Breeder
  code: verified
  code_url: https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code
  copies: 1
  admin: '0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d'
value:
  usd: 3384
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new key with setWhitelistSigningAddress before the signing account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  file: contracts/Breeder.sol
  lines:
  - 1899
  - 1900
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered address must equal the stored whitelist signing key
  for:
  - evidence-1
  - justification
  - what
- id: mintwl
  source: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  file: contracts/Breeder.sol
  line: 2235
  has: requiresWhitelist(signature)
  says: the whitelist mint runs the signature check
  for:
  - evidence-1
- id: setter
  source: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  file: contracts/Breeder.sol
  lines:
  - 1879
  - 1880
  has: function setWhitelistSigningAddress(address newSigningKey) public onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  fn: owner()(address)
  is: '0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d'
  is: empty
  says: the owner account has no code
  for:
  - action
- id: wlblock
  call: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  fn: wlBlock()(uint40)
  is: '17770812'
  says: the whitelist window ended at block 17,770,812
  for:
  - what
- id: wlrole
  call: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8619cecd8b9e095ab43867f5b69d492180450fe862e6b50bfbfb24b75dd84c8a'
  - '0xa86afa6b2f2583b0e4f32837a2cb1d84451be17d'
  is: 'true'
  says: the owner holds the whitelister role
  for:
  - what
- id: setwl
  source: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  file: contracts/Breeder.sol
  line: 2237
  has: require(block.number <= wlBlock
  says: the whitelist mint needs the block to be within wlBlock, which setWhitelist sets
  for:
  - what
- id: k-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  is: '1875000000000000000'
  says: the contract holds 1.875 ETH
  for:
  - whose
- id: k-withdraw
  source: '0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b'
  file: contracts/Breeder.sol
  lines:
  - 2288
  - 2292
  has: _asyncTransfer(to, amount);
  says: only the finance role withdraws the contract's ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7fe2d15b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 1.875 ETH is mint revenue only FINANCE_ROLE withdraws; value.whose should be operator,
    not empty (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Breeder (verified): the whitelist mint needs a signature from the stored whitelistSigningKey
    (the owner EOA; no ERC-1271), which the owner can replace with setWhitelistSigningAddress; the window ended
    at block 17,770,812 but the owner can reopen it with setWhitelist; buyers can still mint directly with mintChronic
    at 0.03 ETH, a different act, so PQ-17, not PQ-19. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter''s
    objection is taken: whose is operator (the 1.875 ETH is mint and breed revenue only FINANCE_ROLE withdraws).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: the recovery compares the result with a stored key that the owner can replace, and the owner is an account with no code. A stored key the owner can rotate is PQ-17, a migration notice, INFORMATIONAL with impact liveness."
  claims: "df2c2a97ef48b5b6ba62ff0571ffba1b81e886abb1dfd152a3b12115753739a8"
related: []
---

## What happens

The whitelist mint needs an ECDSA signature from a stored key, which the owner can replace. If that key's account takes real code, the mint fails; an EIP-7702 delegation keeps working. The window ended at block 17,770,812; the owner, a whitelister, can reopen it.

## Evidence

- [mintWhitelistedChronic](https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code) requires the recovered address to equal the stored whitelist signing key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x7fe2d15b82a54eef3c0a5167b7579cd972ba420b#code) lets the owner replace that key.

## Reviewer notes

### Mechanism

mintWhitelistedChronic (line 2235) runs modifier requiresWhitelist: it builds an EIP-712 digest of Minter(msg.sender), recovers it with ECDSA (line 1899) and requires the result to equal whitelistSigningKey (line 1900), stored in slot 1, which holds the owner's address at the block. setWhitelistSigningAddress (line 1879) is onlyOwner. The owner is an account with no code at the block. The whitelist window wlBlock is 17,770,812, so the signed path is closed until a whitelister calls setWhitelist; the owner holds WHITELISTER_ROLE. The contract is not paused and mintChronic, a direct mint at mintPrice with no signature, is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signing key with code: requiresWhitelist has none (lines 1883-1901).
- Ruled out: a path closed for good: the owner holds the whitelister role and can reset wlBlock with setWhitelist.
- Ruled out: a fixed gas for the recovery: the code uses the OpenZeppelin ECDSA library, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
