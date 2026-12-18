---
id: immutacord-7b4023b0-rotate-signer-before-migrating
format: 2
title: Immutacord minting stops if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  name: Immutacord
  code: verified
  code_url: https://etherscan.io/address/0x7b4023b02f04361ab52e98b899f072f2702b17f7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x55c3db69ca11b04eb874c1c7d62f08f7a52649f2'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner before the current signer key's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  file: contracts/Immutacord.sol
  line: 73
  has: ).toEthSignedMessageHash().recover(_signature) == _signer;
  says: the signature is recovered with ECDSA and compared with the signer passed in
  for:
  - evidence-1
  - justification
  - what
- id: mintcheck
  source: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  file: contracts/Immutacord.sol
  lines:
  - 91
  - 103
  has: '''Invalid signature'''
  says: mint passes the stored signer to verify and reverts when it does not match
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  file: contracts/Immutacord.sol
  lines:
  - 49
  - 51
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  fn: owner()(address)
  is: '0x55c3db69ca11b04eb874c1c7d62f08f7a52649f2'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: ownercode
  code: '0x55c3db69ca11b04eb874c1c7d62f08f7a52649f2'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  slot: 15
  is: '0x00000000000000000000000000b58efab3908316548c0a626dd25ba84ccac11a'
  says: the stored signer is 0x00b58e...c11a
  for:
  - what
- id: paused
  call: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  fn: paused()(bool)
  is: false
  says: minting is not paused
  for:
  - what
- id: pause
  source: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  file: contracts/Immutacord.sol
  lines:
  - 41
  - 47
  has: function unpause() public onlyOwner {
  says: only the owner can pause and unpause
  for:
  - what
- id: supply
  call: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted
  for:
  - what
- id: minttx
  tx: '0x1fc7f443db250a788a2f1c3f4f21b6b079176cb0b389d40ef3f0d002a05c1c2e'
  to: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  ok: true
  says: the one mint, a signed call that succeeded
  for:
  - what
- id: withdraw
  source: '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  file: contracts/Immutacord.sol
  lines:
  - 155
  - 160
  has: function withdraw() public onlyOwner {
  says: only the owner can withdraw the mint fees the contract holds
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7b4023b02f04361ab52e98b899f072f2702b17f7'
  is: 10000000000000000
  says: the contract holds 0.01 ETH, the one mint's fee
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-7b4023b0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Immutacord: mint needs an ECDSA signature from one stored signer; the live owner can replace
    it with setSigner and alone can pause. PQ-17 migration notice, INFORMATIONAL from LOW. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint compares ecrecover with the stored signer, no 1271; setSigner and pause owner-only; owner EOA with 13 txs; slot 12 counter shows one mint"
  claims: "a404a135f5f88d1ff120aa31a0c4b840d0fbc4fe6580e38643352bc7269f88cb"
related: []
---

## What happens

Immutacord mints an NFT of a Discord message only with an ECDSA signature from one stored signer key. If that key's account moves to real code, minting stops until the owner sets a new signer; an EIP-7702 delegation still works. Minting is open; only the owner can pause it. One token was minted.

## Evidence

- The [verified source](https://etherscan.io/address/0x7b4023b02f04361ab52e98b899f072f2702b17f7#code) recovers the mint signature with ECDSA and compares it with the stored signer.
- `setSigner` replaces the signer and only the [owner](https://etherscan.io/address/0x55c3db69ca11b04eb874c1c7d62f08f7a52649f2), an account without code, can call it.

## Reviewer notes

### Mechanism

mint (lines 76-143) requires that verify (lines 53-74) succeeds with the stored signer: the keccak of the message fields, as an eth-signed message hash, is recovered with OpenZeppelin ECDSA and compared with signer. There is no ERC-1271 branch. setSigner (lines 49-51, onlyOwner) overwrites the signer. At block 26,438,999 the signer (storage slot 15) is 0x00b58e...c11a, an account without code with nonce 7; the owner 0x55c3...49f2 is an account without code with nonce 13. The contract is not paused (pause/unpause are onlyOwner), MINT_PRICE is 0, totalSupply is 1. The one mint, tx 0x1fc7...2c2e at block 15,694,019, paid 0.01 ETH, which the contract still holds and which only the owner can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: no function mints without the signer's signature; the owner has no mint function, so this is not a signed shortcut beside a direct call.
- Ruled out: an ERC-1271 path for a signer with code: verify has none (lines 53-74).
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas; no replay is listed for this code.
- Ruled out: no copies of this code are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
