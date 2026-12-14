---
id: sc-emv-nft-airdrop-gen-fcbf5cc4-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the bot key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims fail only after the bot key's account takes real code; the owner can set a new bot address.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  name: SC_EMV_NFT_Airdrop_Gen
  code: verified
  code_url: https://etherscan.io/address/0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new bot address with ponerClavePublicaDelBot before moving the bot key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 193
  - 198
  has: firmante == bot
  says: the signer is recovered with ECDSA and must equal the stored bot address
  for:
  - evidence-1
  - justification
  - what
- id: claimsft
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 497
  - 528
  has: _verificarFirmaDelBot(m, signature);
  says: an NFT claim checks the bot's signature before sending the NFT
  for:
  - what
- id: claimtok
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 559
  - 571
  has: _verificarFirmaDelBot(m, signature);
  says: a token claim checks the bot's signature before sending the tokens
  for:
  - what
- id: botset
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 272
  - 277
  has: _botAddress = bot;
  says: the owner can replace the bot address
  for:
  - action
  - evidence-2
  - justification
- id: resume
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 251
  - 255
  has: _paused = false;
  says: the owner can lift the pause
  for:
  - what
- id: depnft
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 589
  - 594
  has: _requireOwner();
  says: only the owner deposits gift NFTs
  for:
  - what
  - whose
- id: deptok
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 622
  - 623
  has: _requireOwner();
  says: only the owner deposits gift tokens
  for:
  - whose
- id: withdraw
  source: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  file: src/SC_EMV_NFT_Airdrop_Gen.sol
  lines:
  - 413
  - 414
  has: _requireOwner();
  says: the owner withdraws tokens and NFTs without a signature
  for:
  - whose
- id: owner
  call: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  fn: getOwner()(address)
  is: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownereoa
  nonce: '0xa3f753bafa1f7f3de5ae845d6a2053369b7a35bd'
  is: 22
  says: the owner is a live account that has sent 22 transactions
  for:
  - action
  - justification
- id: bot
  call: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  fn: getClavePublicaDelBot()(address)
  is: '0xbb99c310b7d61f09dab56114bdafc5b3b778162a'
  says: the bot address is set
  for:
  - evidence-3
  - what
- id: paused
  call: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  fn: isPaused()(bool)
  is: 'true'
  says: the contract is paused at the block
  for:
  - what
- id: nocol
  call: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  data: '0xf5de769b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getAirdropCollections returns an empty list: no gift collection is active'
  for:
  - what
- id: notok
  call: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  data: '0x8790276a'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getActiveAirdropTokens returns an empty list: no gift token is active'
  for:
  - what
- id: bottx
  tx: '0xd2b6f5e655de14cdc904f34bdccee26527a0a63f8552c35708d02dacbe469a15'
  to: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  ok: true
  says: the owner's call that set the bot address succeeded
  for:
  - evidence-3
- id: pausetx
  tx: '0x48453408019e0aeba1cee151479ecc3c89d46eba40b0494583f14a4801f24fe4'
  to: '0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92'
  ok: true
  says: the owner's pausarTienda call succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fcbf5cc4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SC-EMV NFT airdrop: claims need an ECDSA signature from one stored bot address, no ERC-1271;
    the live owner can replace it. Paused with no active gift (dormant). Key-rotation notice: INFORMATIONAL (PQ-17),
    from LOW. Refuter agreed; whose (operator) backed.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b2158678ac2e7ed8ca6e7cfcb3ea986fb476cdeaef939987aca5d8f6351f1340"
related: []
---

## What happens

This airdrop gives the owner's NFTs and tokens to wallets holding an ECDSA signature from one stored bot address. If the bot's account takes real code, every claim fails; an EIP-7702 delegation keeps working. The path is dormant: it is paused with no active gift, but the owner can resume it.

## Evidence

- [_verificarFirmaDelBot](https://etherscan.io/address/0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92#code) recovers the signer with ECDSA and requires it to equal the stored bot address.
- [ponerClavePublicaDelBot](https://etherscan.io/address/0xfcbf5cc4995abcfa7926bf1df608f8517b27cf92#code) lets the owner replace the bot address at any time.
- The owner set the current bot address in [this transaction](https://etherscan.io/tx/0xd2b6f5e655de14cdc904f34bdccee26527a0a63f8552c35708d02dacbe469a15).

## Reviewer notes

### Mechanism

claimAirdropSft (lines 471-529) and claimAirdropTokens (lines 539-572) build a message with the caller, chain, gift and a time-bound nonce, then call _verificarFirmaDelBot (lines 193-198), which recovers the signer with OpenZeppelin ECDSA.tryRecover over an eth-signed hash and requires it to equal _botAddress. One key, no ERC-1271 branch. _botAddress is set only by ponerClavePublicaDelBot (lines 272-277), owner-only. The owner is an account without code that has sent 22 transactions; ownership moves in two steps. Both claim functions require the contract not to be paused; it is paused at the block (pausarTienda by the owner at block 26,207,320) and lists no active collection or token, so no claim can pass today; reanudarTienda (lines 251-255) lets the owner resume. Gifts reach the contract only through owner-only deposit functions, and the owner can withdraw ETH, ERC-20s and ERC-1155s at any time (retirarEth, retirarFondos), so the claim path is not the only exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a bot with code: _verificarFirmaDelBot has none (lines 193-198).
- Ruled out: a fixed gas amount for the recovery: the code uses OpenZeppelin ECDSA, which calls the precompile with all gas.
- Ruled out: the earlier note that the trusted key is the owner: the code trusts the separate bot address, which the owner sets.
- Ruled out: funds locked behind the signature: the owner withdraws any ETH, ERC-20 or ERC-1155 without it (lines 398-465).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
