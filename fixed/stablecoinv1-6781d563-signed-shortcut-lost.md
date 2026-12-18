---
id: stablecoinv1-6781d563-signed-shortcut-lost
format: 2
title: JPYSC holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals and transfers stop for holders with real code; direct transfer and approve still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6781d5631bfe47432b089e64e3eab3b6edd26177'
  name: StablecoinV1
  code: verified
  code_url: https://etherscan.io/address/0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e#code
  proxy_of: '0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e'
  copies: 3
  family: b35118efd53227145402be55038f2575
  upgradeable: 'yes'
  admin: '0xd55be56fa8a4adcf92fa81454439327ef9d362e2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 206
impact: liveness
action: Tell holders to use approve and transfer directly, not permit or signed transfers, once their accounts take
  real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e'
  file: src/EIP2612.sol
  lines:
  - 62
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: auth-ecdsa
  source: '0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e'
  file: src/ERC3009.sol
  lines:
  - 78
  - 81
  has: if (signer != from) {
  says: transferWithAuthorization recovers the signer with ECDSA and reverts unless it equals from
  for:
  - evidence-2
  - justification
  - what
- id: recv-ecdsa
  source: '0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e'
  file: src/ERC3009.sol
  lines:
  - 109
  - 112
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: receiveWithAuthorization recovers the signer with ECDSA and reverts unless it equals from
  for:
  - what
- id: direct-transfer
  source: '0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e'
  file: src/StablecoinV1.sol
  lines:
  - 319
  - 328
  has: _transfer(msg.sender, to, amount);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: direct-approve
  source: '0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e'
  file: src/StablecoinV1.sol
  lines:
  - 348
  - 357
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x6781d5631bfe47432b089e64e3eab3b6edd26177'
  fn: totalSupply()(uint256)
  is: '20275620035000000000000000000'
  says: the token has about 20.3 billion JPYSC in its holders' balances
  for:
  - whose
- id: not-paused
  call: '0x6781d5631bfe47432b089e64e3eab3b6edd26177'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6781d563, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: JPYSC stablecoin proxy (verified): permit, transferWithAuthorization and receiveWithAuthorization
    accept ECDSA only, no ERC-1271; direct transfer and approve stay open; not paused. PQ-19, INFORMATIONAL (re-rated
    from LOW), confirmed. Refuter agrees; reviewer-note line numbers fixed after the card check.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (EIP2612.sol:62-65) and transfer/receiveWithAuthorization (ERC3009.sol:78-81,109-112) require ECDSA signer == holder; transfer and approve act for msg.sender; no ERC-1271 in source"
  claims: "3203d0766e6cda29b7798184ec0a0c6c5708b55ee71712d1f7aa194c75ec3a4e"
related: []
---

## What happens

JPYSC lets a holder approve by permit or move tokens by a signed authorization, each checked with ECDSA against the holder. A holder whose account takes real code loses these; direct transfer and approve still work, and an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [transferWithAuthorization](https://etherscan.io/address/0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e#code) recovers the signer with ECDSA and reverts unless it is the sender named in the call.
- [transfer and approve](https://etherscan.io/address/0xba161409749ae95e9bbc1cf3a2dd3fe3e0af1d5e#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds StablecoinV1 (0xba16...1d5e). permit (StablecoinV1.sol 443-453) calls _permit (EIP2612.sol 49-73), which recovers the signer with OpenZeppelin ECDSA.recover (line 62) and reverts unless it equals owner_ (lines 64-66). transferWithAuthorization and receiveWithAuthorization (StablecoinV1.sol 473-514) call ERC3009.sol 60-117, which recover with ECDSA.recover and revert unless the signer equals from. cancelAuthorization (ERC3009.sol 119-136) also takes only an ECDSA signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so all four paths fail for such a holder. transfer (319-330), approve (348-359), increaseAllowance and decreaseAllowance act for msg.sender with no signature. At the block the token is not paused and its supply is about 20.3 billion JPYSC held by its holders; the proxy holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and the ERC-3009 functions call only ECDSA.recover; no isValidSignature appears in the token's own source.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover through OpenZeppelin ECDSA, which forwards all gas; the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: a dormant path: paused() is false at the block and the address had 206 transactions in the 90 days before it.
- Ruled out: cancelAuthorization needs an ECDSA signature too, but an authorization a holder signed before taking real code also stops verifying, so nothing is left pending that the holder cannot cancel and someone else can use.
- Ruled out: other copies: the dossier says two more addresses run this code; this card is about this proxy only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
