---
id: multisigaccountfactory-32c27989-rotate-signer-before-migrating
format: 2
title: Account factory stops creating accounts if its signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signer accounts move to real code; the owner or an admin can replace the signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  name: MultisigAccountFactory
  code: bytecode
  code_url: https://etherscan.io/address/0x32c2798968f48ac59edc9b641dc85f483f8e1cca#code
  copies: 2
  family: ae51ae212321bf5b99d4c5b22e7ccd16
  upgradeable: 'no'
  admin: '0xc18bb963c860faf16f19e7d1796fa92c47bedccd'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 78
impact: liveness
action: Replace any signer key with setSigners before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  has: 60015afa
  says: the code calls the ecrecover precompile, forwarding all gas
  for:
  - what
- id: no1271
  bytecode: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  has: 1626ba7e
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: no1271-legacy
  bytecode: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  has: 20c13b0b
  absent: true
  says: the code never asks an account through the legacy ERC-1271 interface
  for:
  - notes
- id: signers
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  fn: getSigners()(address[])
  is:
  - '0x6c56f6363f8e8283f0c72c9b027338c31f4437ae'
  - '0x9c6cf84dd07a383788d6684a9fe19284fa68197c'
  - '0xadec3bc2e1c2eb320b48e030820597112215ba4b'
  - '0xc18bb963c860faf16f19e7d1796fa92c47bedccd'
  says: four signer keys are stored at the block
  for:
  - what
  - whose
- id: threshold
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  fn: signerThreshold()(uint8)
  is: 2
  says: two signers must sign
  for:
  - what
- id: nosig
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xc8f6399d00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x274cf401'
  says: a creation with no signer signatures is refused at the block
  for:
  - evidence-1
  - justification
  - what
- id: nosig-empty
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xc8f6399d00000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x32c2798968f48ac59edc9b641dc85f483f8e1cca':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x1841b4e1'
  says: with the signer list emptied, the same creation passes the signature step and stops later at the ETH-sent
    check
  for:
  - notes
- id: create-tx
  tx: '0x2088d849e3d05d956a148438cf40fd7280766011f399d7ccf105217ffaa2547f'
  to: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  ok: true
  says: a creation with two signatures succeeded
  for:
  - evidence-1
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x562ad21f26c509567916c610d822b51c1b450aa16c74c2bdc0013ae43a124383000000000000000000000000000000000000000000000000000000000000001c48866f4c0f2d31d3c37802a80ce37a041e0c5e35f126c810f08c70f9c10781496b605f53ae4b40d5949579db67f48912e2c1bc2695af3efa219b018dcc3f12ff'
  is: '0x0000000000000000000000009c6cf84dd07a383788d6684a9fe19284fa68197c'
  says: the creation's first signature over its EIP-712 digest recovers stored signer 0x9c6c…197c
  for:
  - evidence-1
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x562ad21f26c509567916c610d822b51c1b450aa16c74c2bdc0013ae43a124383000000000000000000000000000000000000000000000000000000000000001b7f52b7585d5801330b9eae928ae6c4cb7a28bd840e7689ea96ef0c1d0af2fb28031d28939d485232eab2340f1116907c406bf363a5d70e4ef4a886f974fdb965'
  is: '0x000000000000000000000000adec3bc2e1c2eb320b48e030820597112215ba4b'
  says: the creation's second signature recovers stored signer 0xadec…ba4b
  for:
  - evidence-1
  - what
- id: is-9c6c
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  fn: isSigner(address)(bool)
  args:
  - '0x9c6cf84dd07a383788d6684a9fe19284fa68197c'
  is: true
  says: 0x9c6c…197c is a stored signer
  for:
  - evidence-1
- id: is-adec
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  fn: isSigner(address)(bool)
  args:
  - '0xadec3bc2e1c2eb320b48e030820597112215ba4b'
  is: true
  says: 0xadec…ba4b is a stored signer
  for:
  - evidence-1
- id: code-6c56
  code: '0x6c56f6363f8e8283f0c72c9b027338c31f4437ae'
  is: empty
  says: signer 0x6c56…37ae has no code
  for:
  - what
- id: code-9c6c
  code: '0x9c6cf84dd07a383788d6684a9fe19284fa68197c'
  is: empty
  says: signer 0x9c6c…197c has no code
  for:
  - what
- id: code-adec
  code: '0xadec3bc2e1c2eb320b48e030820597112215ba4b'
  is: empty
  says: signer 0xadec…ba4b has no code
  for:
  - what
- id: code-c18b
  code: '0xc18bb963c860faf16f19e7d1796fa92c47bedccd'
  is: empty
  says: signer and owner 0xc18b…dccd has no code
  for:
  - what
- id: owner
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  fn: owner()(address)
  is: '0xc18bb963c860faf16f19e7d1796fa92c47bedccd'
  says: the owner at the block
  for:
  - evidence-2
  - whose
- id: admins
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  data: '0x27a099d8'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000c18bb963c860faf16f19e7d1796fa92c47bedccd0000000000000000000000006c56f6363f8e8283f0c72c9b027338c31f4437ae'
  says: the admin list holds 0xc18b…dccd and 0x6c56…37ae
  for:
  - evidence-2
- id: set-owner
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  from: '0xc18bb963c860faf16f19e7d1796fa92c47bedccd'
  data: '0xdaf3f08b000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the owner can call setSigners at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-admin
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  from: '0x6c56f6363f8e8283f0c72c9b027338c31f4437ae'
  data: '0xdaf3f08b0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000009c6cf84dd07a383788d6684a9fe19284fa68197c'
  is: 0x
  says: the admin 0x6c56…37ae can install a new signer list at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  from: '0x000000000000000000000000000000000000dead'
  fn: setSigners(address[],uint8)
  args:
  - []
  - 0
  reverts_with: '0x89b7a070'
  says: anyone else is refused by setSigners
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0x6c56f6363f8e8283f0c72c9b027338c31f4437ae'
  is: 20
  says: the admin 0x6c56…37ae has sent transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  is: 0
  says: the factory holds no ETH
  for:
  - whose
- id: feerecip
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  data: '0x4bcb6df7'
  is: '0x000000000000000000000000c18bb963c860faf16f19e7d1796fa92c47bedccd'
  says: the stored fee recipient is the owner
  for:
  - whose
- id: feesend
  bytecode: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  has: 600b541661310d
  says: a creation sends its fee to the address in slot 11, the fee recipient
  for:
  - whose
- id: rescue-other
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  from: '0x000000000000000000000000000000000000dead'
  fn: rescue(address,uint256,address)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - '0x000000000000000000000000000000000000dead'
  reverts_with: '0x89b7a070'
  says: rescue, which moves ETH or tokens out, refuses anyone but the owner or an admin
  for:
  - notes
- id: name
  call: '0x32c2798968f48ac59edc9b641dc85f483f8e1cca'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000032c2798968f48ac59edc9b641dc85f483f8e1cca0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000164d756c74697369674163636f756e74466163746f727900000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the contract's EIP-712 domain names it MultisigAccountFactory
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32c27989, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified multisig account factory: it creates an account only when two of four stored signers sign
    with ECDSA, with no ERC-1271 path. Candidate INFORMATIONAL PQ-17, live: no pause, a signed creation at block
    26,298,247. The owner or an operator replaces the signers with setSigners. whose operator: no ETH held, fees
    go to the owner. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed creation reaches a 2-of-4 stored signer set by ecrecover with no ERC-1271 (nosig, rec1, rec2, no1271); live at the block; owner or admin replace signers via setSigners (set-owner, set-admin)"
  claims: "312e604d152577258d4b0c44b9e52fb1f59fd8ef89046a0346a47c6e7e755c3b"
related: []
---

## What happens

Creating an account here needs ECDSA signatures from two of the four stored signers; the factory never asks a signer through ERC-1271. Creation is live. If signers move to real code and fewer than two remain, creation stops; an EIP-7702 delegation keeps working. The owner or an admin can swap them.

## Evidence

- [A creation](https://etherscan.io/tx/0x2088d849e3d05d956a148438cf40fd7280766011f399d7ccf105217ffaa2547f) passed with signatures of two stored signers; the factory refuses one without them.
- [The code](https://etherscan.io/address/0x32c2798968f48ac59edc9b641dc85f483f8e1cca#code) lets the owner or an admin replace the signer list and refuses anyone else.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. The creation function (selector 0xc8f6399d) takes owners, a threshold, a fee amount, the caller's nonce, a deadline and a list of (v, r, s) signatures. When the stored signer list (slot 6) is not empty it checks the caller's nonce and the deadline, builds an EIP-712 digest (domain MultisigAccountFactory, version 1) over the caller, the owners, the threshold, the amount, the nonce and the deadline, and recovers each signature with the ecrecover precompile (all gas forwarded). Recovered addresses must be strictly ascending; each one in the signer set counts, and it returns once the stored threshold (2) is reached, else reverts 0x274cf401. It then checks the ETH sent, deploys a clone of 0xb0b2…5f9c with CREATE2, initializes it and registers it. The signer list is replaced by setSigners(address[],uint8), callable by the owner or an admin; with an empty list no signature is asked. rescue(address,uint256,address), owner or admin only, moves ETH or tokens out.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the runtime holds neither 0x1626ba7e nor 0x20c13b0b; the check is ECDSA only, not ECDSA first with a fallback.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas (PUSH1 1, GAS, STATICCALL).
- Ruled out: a closed path: four signers are set, the threshold is 2, all four are accounts without code, and a creation passed at block 26,298,247 with two stored signers' signatures.
- Ruled out: a signer nobody can replace: setSigners from the owner and from the admin 0x6c56…37ae succeeds in a call at the block; from another account it reverts 0x89b7a070.
- Ruled out: the accounts this factory creates: they run their own code (0xb0b2…5f9c) with their own signers; that code is not judged here.
- Ruled out: holdings: no ETH at the block, and the explorer lists no token transfer to the address; rescue lets the owner or an admin move out what arrives.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
