---
id: mevbot-beefbabe-rotate-signer-before-migrating
format: 2
title: Trading bot's signed 1inch quotes stop if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signing key takes real code, and the owner can whitelist a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  name: MEVBot
  code: verified
  code_url: https://etherscan.io/address/0xbeefbabeea323f07c59926295205d3b7a17e8638#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Whitelist a new signing key with setWhitelist before the whitelisted signer moves its account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  file: MEVBot.sol
  line: 837
  has: if (whitelist[ECDSA.recover(hash, signature)] == true) {
  says: isValidSignature recovers the signer with ECDSA and accepts it only when it is whitelisted
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  source: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  file: MEVBot.sol
  lines:
  - 550
  - 551
  has: isValidSignature();
  says: selector 0x1626ba7e of the fallback runs isValidSignature
  for:
  - what
- id: setwl
  source: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  file: MEVBot.sol
  lines:
  - 72
  - 74
  has: require(msg.sender == owner, "R");
  says: owner-only selectors below 0x50 run ownerActions, whose 0x41 is setWhitelist
  for:
  - action
  - evidence-1
  - justification
- id: setwl2
  source: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  file: MEVBot.sol
  line: 812
  has: whitelist[accounts[i]] = allowed[i];
  says: setWhitelist writes the whitelist
  for:
  - notes
- id: owner
  storage: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  slot: '0x0'
  is: '0x0000000000000000000000003adbef8504c2edd420ae30b750a240fb445ffabe'
  says: the owner is 0x3adbef8504c2edd420ae30b750a240fb445ffabe
  for:
  - action
  - evidence-1
  - justification
- id: ownereoa
  code: '0x3adbef8504c2edd420ae30b750a240fb445ffabe'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x3adbef8504c2edd420ae30b750a240fb445ffabe'
  is: 63
  says: the owner has sent 63 transactions
  for:
  - notes
- id: wl
  storage: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  slot: '0xafb41d95747e1a51120e009268f2189a649d70a16af84dd59ecac9975432e237'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1d3bbd9b9978252e2fa5c830c47b63a72b8509fe is whitelisted
  for:
  - what
- id: keyeoa
  code: '0x1d3bbd9b9978252e2fa5c830c47b63a72b8509fe'
  is: empty
  says: the whitelisted key has no code
  for:
  - what
- id: fill
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000beefbabeea323f07c59926295205d3b7a17e8638'
  from: 15534105
  to: 15534105
  min: 1
  says: the bot sent WETH in block 15,534,105
  for:
  - evidence-2
  - what
- id: filltx
  tx: '0x1c19ebeff28f64dd332f926b4c8954a219cd0a21f38e94b6c69da09b3c7c97da'
  to: '0x1111111254fb6c44bac0bed2854e76f90643097d'
  ok: true
  says: a successful call to the 1inch router in that block
  for:
  - evidence-2
  - what
- id: gate
  source: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  file: MEVBot.sol
  lines:
  - 69
  - 71
  has: checkCaller();
  says: the bot's transfer functions run only after checkCaller, which admits listed callers, the whitelist and
    the owner
  for:
  - whose
- id: send
  source: '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  file: MEVBot.sol
  lines:
  - 420
  - 422
  has: if (msg.sender == owner) return;
  says: checkCaller admits the whitelist and the owner and reverts for anyone else
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  is: '0'
  says: the bot holds 0 WETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  is: '0'
  says: the bot holds 0 USDC
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  is: '0'
  says: the bot holds 0 DAI
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbeefbabeea323f07c59926295205d3b7a17e8638'
  is: '0'
  says: the bot holds 0 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-beefbabe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moved to rotate-signer-before-migrating (PQ-17), INFORMATIONAL: MEV bot isValidSignature accepts
    a whitelisted ECDSA key the owner can replace with setWhitelist. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "311fe837d05ab2ddb1d93166836d26e51d68edb4b229b5fac71fdcc1a64ede0b"
related: []
---

## What happens

This trading bot pays out tokens in 1inch fills and answers signature checks: it recovers the signer with ECDSA and accepts a whitelisted key. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The check is live, but the bot holds no WETH, USDC, DAI or USDT.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xbeefbabeea323f07c59926295205d3b7a17e8638#code) recovers the signer with ECDSA and accepts it only if it is on the whitelist that the owner sets.
- [A fill through the 1inch router](https://etherscan.io/tx/0x1c19ebeff28f64dd332f926b4c8954a219cd0a21f38e94b6c69da09b3c7c97da) in which the bot pays out WETH.

## Reviewer notes

### Mechanism

The fallback sends selector 0x1626ba7e, open to any caller, to isValidSignature (lines 76, 550-551). It decodes (hash, signature), recovers the signer with OpenZeppelin ECDSA.recover and returns the ERC-1271 magic value only when whitelist[signer] is true (lines 834-846). The 1inch router asks the bot this when it fills an order whose maker is the bot; the dossier's traces show 2,330 such recoveries, all of 0x1d3bbd9b9978252e2fa5c830c47b63a72b8509fe, which is whitelisted at the block (slot keccak(key, 1) = 1) and has no code. The whitelist is a stored mapping: selectors below 0x50 require msg.sender == owner (lines 72-74), and 0x41 runs setWhitelist (lines 543, 808-813). The owner (slot 0) is 0x3adbef8504c2edd420ae30b750a240fb445ffabe, an account with no code and nonce 63. The same key is also hard-coded as an allowed caller of the bot's trading functions (line 138).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a whitelisted key with code: isValidSignature only recovers with ECDSA (line 837); the bot itself is the ERC-1271 signer that 1inch asks.
- Ruled out: a direct path for the same act (PQ-19): a taker's fill needs the bot's signed quote; the key can drive the bot's own trades directly but cannot fill a taker's order without a signature, so the stored replaceable whitelist decides (PQ-17).
- Ruled out: a fixed gas amount or a replay failing with nobody migrating: the code forwards no constant gas to the precompile and the dossier lists no replays.
- Ruled out: path closed: the whitelist key is set and the owner is an account without code that can change it, so the path is open; only its holdings are empty in the tokens read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
