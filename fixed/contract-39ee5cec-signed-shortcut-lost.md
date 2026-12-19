---
id: contract-39ee5cec-signed-shortcut-lost
format: 2
title: Vote-lock vault holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Holders who move to real code lose signed approvals and delegation; direct calls still do both.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  code: bytecode
  code_url: https://etherscan.io/address/0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e#code
  copies: 8
  family: 4f8840970b8fac99e1cf65d573e5495a
  upgradeable: 'no'
  admin: '0xf45ec9d503cb053523c658f4d6015bfbe8f3758b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve and delegate by direct call, not by signature, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-ecdsa
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  data: '0xd505accf00000000000000000000000003d03a026e71979be3b08d44b01eae4c5ff9da9900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003'
  reverts_with: '0x4b800e4600000000000000000000000026be43d466a68776e09d351eb82fdfbfa6f4bcf200000000000000000000000003d03a026e71979be3b08d44b01eae4c5ff9da99'
  says: permit, with a future deadline, recovers the signer with ECDSA and reverts ERC2612InvalidSigner(recovered,
    owner) when it is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: deleg-ecdsa
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  data: '0xc3cda52000000000000000000000000003d03a026e71979be3b08d44b01eae4c5ff9da990000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003'
  reverts_with: '0x752d88c0000000000000000000000000deb0672b0856e858a6775ab4e2b0a0f5b549671f'
  says: delegateBySig recovers the signer with ECDSA and checks that recovered address's nonce
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x03d03a026e71979be3b08d44b01eae4c5ff9da99'
  is: true
  says: a holder can approve a spender by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-direct
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  data: '0x5c19a95c00000000000000000000000003d03a026e71979be3b08d44b01eae4c5ff9da99'
  from: '0x03d03a026e71979be3b08d44b01eae4c5ff9da99'
  is: 0x
  says: delegate(address) succeeds as a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  logs: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  topic: '0xdcbc1c05240f31ff3ad067ef1ee35ce4997762752e3a095284754544f4c709d7'
  from: 24600838
  to: 24600838
  count: 1
  has: 03d03a026e71979be3b08d44b01eae4c5ff9da99
  says: an outside account deposited PMF into the vault at launch, so its shares are depositors' money
  for:
  - notes
- id: holds
  call: '0xf0c5adfe86b02b774455d20e05e4718646f5e2f4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  is: 1001000000000000000000
  says: the vault holds 1,001 PMF, equal to its share supply
  for:
  - notes
- id: nonce-0
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  fn: nonces(address)(uint256)
  args:
  - '0x03d03a026e71979be3b08d44b01eae4c5ff9da99'
  is: 0
  says: the launch depositor has never used a signed permit or delegation
  for:
  - notes
- id: no-proxy
  storage: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: holder-all
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6beff0ca296c3ac84817f502e18353266151cb1e'
  is: 1001000000000000000000
  says: one account holds all 1001 shares (the whole supply)
  for:
  - what
- id: holder-nonce0
  call: '0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e'
  fn: nonces(address)(uint256)
  args:
  - '0x6beff0ca296c3ac84817f502e18353266151cb1e'
  is: 0
  says: the holder never used a signed permit or delegation
  for:
  - what
- id: holder-eoa
  code: '0x6beff0ca296c3ac84817f502e18353266151cb1e'
  is: empty
  says: the holder has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-39ee5cec, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose/value: the ''launch depositor'' is the deployer EOA 0x03d0, whose 1 PMF is gone (balance
    0); all 1001 shares belong to one EOA 0x6beff0, so ''users'' is unbacked and should be empty or backed by a
    check on that holder.; what-2: speak of the actual sole holder 0x6beff0 (nonce 0, never signed), not the deployer''s
    launch deposit, which holds nothing. (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: vlPMF vote-lock vault (unverified): permit and delegateBySig ECDSA-only and live; direct calls
    work. Refuter objected on whose and what-2; fixed: the sole holder is 0x6beff0ca (never signed), whose is left
    open as a question. PQ-19 INFORMATIONAL candidate.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vlPMF vault (unverified): permit and delegateBySig ECDSA-only and live; direct approve and delegate work; one account holds every share. Call checks back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "596bb62b00770dc7f7bcb5f80b4cca50828dbad45cb3fd08e294e848ed790c2e"
related: []
---

## What happens

This vote-lock vault lets holders approve a spender or delegate votes with an ECDSA signature, or by a direct call. The signed path is live; the one account holding every share, 0x6beff0ca, has never used it. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e#code) recovers the signer with ECDSA and reverts when it is not the owner; the code never asks the owner's account.
- [approve and delegate](https://etherscan.io/address/0x39ee5cecdf6f151359da1ac9fa4a32d4c765951e#code) succeed as direct calls from a holder, with no signature.

## Reviewer notes

### Mechanism

Unverified code (15,181 bytes), an OpenZeppelin-style ERC4626 vault with ERC20Votes over PMF (asset 0xf0c5…e2f4). permit (0xd505accf) and delegateBySig (0xc3cda520) recover the signer through the ecrecover precompile with all gas (bytecode 0x2b37-0x2b4d: PUSH1 0x01 ... GAS STATICCALL). permit reverts ERC2612InvalidSigner(recovered, owner) when they differ; delegateBySig checks the recovered signer's nonce (InvalidAccountNonce). Neither asks the owner's account through ERC-1271. A holder keeps approve, delegate and depositAndDelegate by direct call. The owner (0xf45e…758b, an EIP-1167 clone of 0xa7bc…9f9f) can set reward tokens, the reward ratio and the unstaking delay; nothing changes the signature check: no proxy slot, no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code, and permit reverts with the recovered address instead of asking the owner.
- Ruled out: a pause or switch on the signed path: permit with a future deadline reaches the signer comparison at the block, and with a past deadline reverts ERC2612ExpiredSignature.
- Ruled out: a fixed gas amount: the recovery call forwards GAS.
- Ruled out: seven other addresses run this code (family 4f884097…); this card covers this address only.
- Ruled out: whether any holder used permit or delegateBySig since deployment at block 24,600,796 needs logs beyond 2,000 blocks; only the launch depositor's nonce (0) was read.

### Questions

- Whose money: all 1,001 shares belong to one account without code, 0x6beff0ca296c3ac84817f502e18353266151cb1e, which deposited at block 25,073,860. Is it a user or the team?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
