---
id: contract-60f42a6e-rotate-signer-before-migrating
format: 2
title: Order quotes stop working if the quote signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer moves its account to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  code: bytecode
  code_url: https://etherscan.io/address/0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba#code
  proxy_of: '0x2b10c4d3e01caaab12f3c512516febf7c00f2f47'
  copies: 1
  upgradeable: 'yes'
  admin: '0x524a374acba4dbffea753a26adcf73d1f10bc759'
value:
  usd: 72
  basis: held
activity: {}
impact: liveness
action: Add a new quote signer with addQuoteSigner, then remove the old one, before the quote signer's account moves
  to real code.
evidence_level: executed
checks:
- id: ecrec
  bytecode: '0x2b10c4d3e01caaab12f3c512516febf7c00f2f47'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ECDSA precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x2b10c4d3e01caaab12f3c512516febf7c00f2f47'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: sim-reject
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  data: '0x3666733c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000123cf79338fbecf83615bc16660a0fc22e401456000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000002105000000000000000000000000123cf79338fbecf83615bc16660a0fc22e401456000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000237dda214e60000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000123cf79338fbecf83615bc16660a0fc22e401456130d9d61d24f9554ad18f43a194a692537c606e414195b04c03cd1d86b39b85c00000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000041a87585e7cdba48eb0626eb98edbfaad348e698cd27124cccd03a6ac72619142408102f382636ccaa347c5c9a96e3533c469fdef3979c59c574d87483ae98d9ac1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x123cf79338fbecf83615bc16660a0fc22e401456'
  override:
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfefd5dc5d17b10521257d56030de778eb06f140ede0b5d2c1d9252705b8068dc': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
        '0xe7d1bb53e0501f8567cd16cf4f94dcdc58c64841403981e561fed6491b25a9d2': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  reverts_with: '0x203f773cd3d278bd31f022532782407661b3823b50bbf30241d7c3ceee62818eea4363f5000000000000000000000000a329bddb797b8fc5399ee9e8d3cc2bcf7c4a2b55'
  says: a token order signed by a key that is not a quote signer is refused with the recovered address
  for:
  - evidence-1
  - what
- id: sim-accept
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  data: '0x3666733c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000123cf79338fbecf83615bc16660a0fc22e401456000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000002105000000000000000000000000123cf79338fbecf83615bc16660a0fc22e401456000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000237dda214e60000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000123cf79338fbecf83615bc16660a0fc22e401456130d9d61d24f9554ad18f43a194a692537c606e414195b04c03cd1d86b39b85c00000000000000000000000000000000000000000000000000000000ffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000041a87585e7cdba48eb0626eb98edbfaad348e698cd27124cccd03a6ac72619142408102f382636ccaa347c5c9a96e3533c469fdef3979c59c574d87483ae98d9ac1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x123cf79338fbecf83615bc16660a0fc22e401456'
  override:
    '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba':
      stateDiff:
        '0xfdf79c84614a97840e5c2fde4b47be7ca4924637aa73d0205397b81017c201b8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':
      stateDiff:
        '0xfefd5dc5d17b10521257d56030de778eb06f140ede0b5d2c1d9252705b8068dc': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
        '0xe7d1bb53e0501f8567cd16cf4f94dcdc58c64841403981e561fed6491b25a9d2': '0x00000000000000000000000000000000000000000000ffffffffffffffffffff'
  is: 0x
  says: the same order goes through once storage marks the recovered key as a quote signer
  for:
  - evidence-1
  - what
- id: signers
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: quoteSigners()(address[])
  is:
  - '0x6b378faabab37d8d5793c7d9816987f353e1b818'
  says: one quote signer is set at the block
  for:
  - evidence-2
  - what
- id: is-signer
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: isQuoteSigner(address)(bool)
  args:
  - '0x6b378faabab37d8d5793c7d9816987f353e1b818'
  is: true
  says: the stored signer is accepted
  for:
  - notes
- id: signer-code
  code: '0x6b378faabab37d8d5793c7d9816987f353e1b818'
  is: empty
  says: the quote signer's account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: pause-owner
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: pause()()
  from: '0x524a374acba4dbffea753a26adcf73d1f10bc759'
  is: []
  says: the owner can pause the contract
  for:
  - what
- id: owner
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: owner()(address)
  is: '0x524a374acba4dbffea753a26adcf73d1f10bc759'
  says: the owner is a Safe
  for:
  - evidence-2
  - what
- id: safe
  call: '0x524a374acba4dbffea753a26adcf73d1f10bc759'
  fn: getThreshold()(uint256)
  is: 1
  says: the owner Safe needs one owner signature
  for:
  - evidence-2
- id: add-owner
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: addQuoteSigner(address)()
  args:
  - '0xa329bddb797b8fc5399ee9e8d3cc2bcf7c4a2b55'
  from: '0x524a374acba4dbffea753a26adcf73d1f10bc759'
  is: []
  says: the owner can add a quote signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add-other
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: addQuoteSigner(address)()
  args:
  - '0xa329bddb797b8fc5399ee9e8d3cc2bcf7c4a2b55'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as not the owner
  for:
  - evidence-2
  - what
- id: remove-last
  call: '0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba'
  fn: removeQuoteSigner(address)()
  args:
  - '0x6b378faabab37d8d5793c7d9816987f353e1b818'
  from: '0x524a374acba4dbffea753a26adcf73d1f10bc759'
  reverts_with: '0xc05c00c3'
  says: removing the only signer is refused, so a new one is added first
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-60f42a6e, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed: INFORMATIONAL PQ-17; quote-signed orders live on one signer, the owner Safe can add
    a signer before removing the old one.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only quote check (ecrec, no1271, sim-reject/accept), one codeless signer, not paused so live, owner-only addQuoteSigner and remove-last all pass on the node"
  claims: "0395ffc67463f1d4a046a9cb2171adec86267ad0cd84cf78754f143082cbeed5"
related: []
---

## What happens

Opening an order here needs a quote signed with ECDSA by a stored quote signer. One signer is set and the contract is not paused (its owner can pause it), so the path is live. If that signer's account takes real code, its quotes stop counting; the owner can add a new signer first.

## Evidence

- The [order code](https://etherscan.io/address/0x2b10c4d3e01caaab12f3c512516febf7c00f2f47#code) recovers the quote signature with ECDSA, rejects a signer not on its list, and has no ERC-1271 path.
- [quoteSigners](https://etherscan.io/address/0x60f42a6e294ea1c9811a1cfd86e09529cdd347ba#readProxyContract) lists one signer, an account with no code; the owner, a Safe, can add signers.

## Reviewer notes

### Mechanism

The proxy runs unverified UUPS code. Both order functions (selector 0x1c8b5a0e, payable, for ETH; 0x3666733c for tokens) hash the order and a quote (order hash, deadline and two amounts) into an EIP-712 digest, recover it with ECDSA (one STATICCALL to the precompile at 0x4b45, all gas forwarded), and read isQuoteSigner (mapping at slot 3) for the recovered address; an unknown signer reverts with error 0x203f773c(digest, signer). A token order signed by a test key reverts with that error at the block, and passes when slot 3 marks the test key as a signer. addQuoteSigner and removeQuoteSigner are owner-only; removing the last signer reverts with TooFewSigners, so a new signer is added first. The owner is a Safe 1.4.1 with threshold 1 of 4 owners. pause() works from the owner; paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL), so EIP-8151's price does not break it by itself.
- Ruled out: an unused address: the proxy's own state holds the signer and the owner, and the implementation's own row was settled as unused.
- Ruled out: a key already with code: the quote signer has no code and nonce 0 at the block (it signs off chain).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
