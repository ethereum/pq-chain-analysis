---
id: campaignctnfactory-94ba01a0-rotate-signer-before-migrating
format: 2
title: Campaign factory stops creating campaigns if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can pause and set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  name: CampaignCTNFactory
  code: bytecode
  code_url: https://etherscan.io/address/0x94ba01a07437e0e9bd9383ea196751399b33d588#code
  proxy_of: '0xf408d469249d36a071f4c85bfa760be4bd60be0b'
  copies: 2
  family: 905d23e8a9a96b649d4b1583ea54e2a6
  upgradeable: 'yes'
  admin: '0xcb479116957479a26ab6921b9ef67917f0c4cf76'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pause the factory, call setAdminSigner with a new key and unpause, before the admin signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  fn: adminSigner()(address)
  is: '0xd8ec66d5b06777dbcaf2472f89b63addefe42695'
  says: the stored admin signer at the block
  for:
  - evidence-1
  - what
- id: signer-then
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  fn: adminSigner()(address)
  is: '0xd8ec66d5b06777dbcaf2472f89b63addefe42695'
  at: 19924720
  says: the admin signer was the same key just before the May 2024 creation
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xd8ec66d5b06777dbcaf2472f89b63addefe42695'
  is: empty
  says: the admin signer key has no code at the block
  for:
  - what
- id: tx-ok
  tx: '0xf1b73d7642922d045c0d951fea74b0c74324ac36358bf185bce8901901a05109'
  to: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  ok: true
  says: a createCampaignCTN call with a signature succeeded
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  data: '0x7a03f6e30000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000093a800000000000000000000000000000000000000000000000004563918244f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ddfbe9173c90deb428fdd494cb161256531729197c77c8eaaa6e484182a2231974e8713f6e82ab8518087a6f3a6d708cbfc495ca000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000180b6eef8574b0cdeb3b3467c990d0fd2915cd75db0ff9ddef8de0441b57f8ab8503035471a5bf647cdbd34c5fa645fe1380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000982de6e3682baef0fd0320b4ca6314443311492b00000000000000000000000000000000000000000000000000000000003d09000000000000000000000000000000000000000000000000000000000000000041552d93bb603ae54185e7230f97f79ac39a57f4eda61805ecddcc3386978ff6d017bf5991b01f12a2e6c5d81b082dba0d6e43556aaddcd7ff3a9c7aeb15f9bd101b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8f4a234f'
  says: 'the same request from another sender reverts with InvalidSignature(bytes32,bytes): the recovered key does
    not match'
  for:
  - evidence-1
  - what
- id: sel-create
  selector: '0xf408d469249d36a071f4c85bfa760be4bd60be0b'
  fn: createCampaignCTN(bytes,bytes,bytes)
  says: createCampaignCTN(bytes,bytes,bytes) is in the implementation
  for:
  - what
- id: ecdsa-call
  bytecode: '0xf408d469249d36a071f4c85bfa760be4bd60be0b'
  has: 60015afa
  says: the recovery is a staticcall to precompile 1 forwarding all gas
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xf408d469249d36a071f4c85bfa760be4bd60be0b'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: owner
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  fn: owner()(address)
  is: '0xd3e99a8670abb70525bd122bca005533a80aa108'
  says: the factory's owner
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0xd3e99a8670abb70525bd122bca005533a80aa108'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
  - what
- id: set-owner
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  data: '0x183bbe800000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd3e99a8670abb70525bd122bca005533a80aa108'
  reverts_with: 'Pausable: not paused'
  says: setAdminSigner from the owner passes the owner check and needs the factory paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  data: '0x183bbe800000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one but the owner can call setAdminSigner
  for:
  - evidence-2
  - what
- id: pause-owner
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  data: '0x8456cb59'
  from: '0xd3e99a8670abb70525bd122bca005533a80aa108'
  is: 0x
  says: the owner can pause the factory at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-unpause
  selector: '0xf408d469249d36a071f4c85bfa760be4bd60be0b'
  fn: unpause()
  says: unpause() is in the implementation
  for:
  - action
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  is: 1600000
  says: the factory holds 1.6 USDC
  for:
  - whose
- id: fee-owner
  call: '0x94ba01a07437e0e9bd9383ea196751399b33d588'
  data: '0xdda40797000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: claimFee, which moves the tokens it holds, is the owner's
  for:
  - whose
- id: name
  bytecode: '0xf408d469249d36a071f4c85bfa760be4bd60be0b'
  has: 43616d706169676e43544e466163746f7279
  says: the implementation carries the name CampaignCTNFactory (its EIP-712 domain name)
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94ba01a0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified campaign factory 0x94ba01a0 creates a campaign only after
    an ECDSA check against its stored admin signer (reverts InvalidSignature otherwise; all gas forwarded, no ERC-1271);
    its owner, a 2-of-3 Safe, can pause, replace the key with setAdminSigner (only while paused) and unpause: PQ-17
    migration notice, INFORMATIONAL. Campaigns it creates run no ecrecover. The 1.6 USDC is the operator''s (only
    the owner can move it, through claimFee). Bytecode evidence only, so it stays a candidate. The refuter agreed
    with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: adminSigner 0xd8ec66d5 (no code), real tx's calldata from another sender reverts InvalidSignature, no 1271; owner Safe (2 of 3) can pause and setAdminSigner"
  claims: "043ebbfc88c3d9a9077ccb6d807bbe397b503bda0112535a4c25d0c70c66cca1"
related: []
---

## What happens

This factory creates a campaign when the request carries an ECDSA signature by its stored admin signer key. If that key's account moves to real code, creations fail; an EIP-7702 delegation keeps working. Its owner, a 2-of-3 Safe, can pause it and set a new signer.

## Evidence

- [A campaign creation](https://etherscan.io/tx/0xf1b73d7642922d045c0d951fea74b0c74324ac36358bf185bce8901901a05109) carried a signature when the admin signer was the same key as today; a request with a signature that does not match reverts.
- [The factory](https://etherscan.io/address/0x94ba01a07437e0e9bd9383ea196751399b33d588) lets only its owner, a Safe, replace the admin signer, and only while paused; the owner can pause it.

## Reviewer notes

### Mechanism

The proxy runs an unverified implementation (EIP-1967). createCampaignCTN(bytes,bytes,bytes) builds an EIP-712 digest (domain CampaignCTNFactory, version 1) that includes the sender, recovers the signature with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas) and reverts with InvalidSignature(digest, signature) when it does not match. Replaying the May 2024 creation's calldata from another sender reverts with InvalidSignature; the admin signer was 0xd8ec66d5 then and now, and the study's trace recovered that address in the creation. setAdminSigner(address) is onlyOwner and whenPaused (owner call reverts 'Pausable: not paused' at the block; another caller reverts 'Ownable'). pause() succeeds for the owner, a Safe 1.3.0 with threshold 2 of 3 owners. The admin signer has nonce 0 and no code: an off-chain signing key, presumed live.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation; the error strings are OpenZeppelin ECDSA's.
- Ruled out: A fixed gas amount: the recovery is PUSH1 1, GAS, STATICCALL, forwarding all gas; no replay is listed.
- Ruled out: A path closed for good: the factory is not paused at the block and the owner can still pause and replace the signer.
- Ruled out: Who holds the admin signer key, and whether campaigns created by this factory check signatures themselves, are not settled here; the campaigns are other addresses.
- Ruled out: Activity: the study's data shows no calls in the 90 days before the block and recoveries only in May 2024; this is a lead, not shown by a check here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
