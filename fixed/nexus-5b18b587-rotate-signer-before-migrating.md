---
id: nexus-5b18b587-rotate-signer-before-migrating
format: 2
title: Nexus account's ECDSA owner must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; the owner can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x5b18b587874045ecc326f4e31b3ec5a7f635e1de'
  name: Nexus
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5b18b587874045ecc326f4e31b3ec5a7f635e1de#code
  proxy_of: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the owner key takes real code, rotate the owner with transferOwnership or install another validator.
evidence_level: source
checks:
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5b18b587874045ecc326f4e31b3ec5a7f635e1de'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: accountid
  call: '0x5b18b587874045ecc326f4e31b3ec5a7f635e1de'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account runs Nexus 1.2.0
  for:
  - what
- id: validators
  call: '0x5b18b587874045ecc326f4e31b3ec5a7f635e1de'
  fn: getValidatorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no validator is installed beside the default
  for:
  - what
  - notes
- id: default
  bytecode: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  has: 7f0000000000000000000000000000000031ef4155c978d48a8a7d4edba03b04fe
  says: the implementation's default validator is K1MeeValidator
  for:
  - what
  - evidence-1
- id: owner
  call: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  fn: getOwner(address)(address)
  args:
  - '0x5b18b587874045ecc326f4e31b3ec5a7f635e1de'
  is: '0xc662e229252385cc9f7c0bc699b7a4c20ab7fea0'
  says: K1MeeValidator stores this account's owner
  for:
  - what
  - evidence-1
  - justification
- id: owner-code
  code: '0xc662e229252385cc9f7c0bc699b7a4c20ab7fea0'
  is: empty
  says: the owner has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xc662e229252385cc9f7c0bc699b7a4c20ab7fea0'
  is: 0
  says: the owner has sent 0 transactions
  for:
  - notes
- id: nx-default
  source: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  file: ModuleManager.sol
  line: 645
  has: return _DEFAULT_VALIDATOR;
  says: with no validator named, Nexus uses the default validator
  for:
  - what
- id: k1-owner
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: K1MeeValidator.sol
  line: 174
  has: address owner = getOwner(userOp.sender);
  says: validateUserOp checks against the stored owner
  for:
  - what
  - evidence-1
- id: k1-ecdsa
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: EcdsaLib.sol
  line: 19
  has: if (hash.tryRecover(signature) == expectedSigner) return true;
  says: the owner's signature is recovered by ECDSA and compared with it
  for:
  - what
  - evidence-1
  - justification
- id: k1-eoa
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: K1MeeValidator.sol
  line: 116
  has: revert NewOwnerIsNotEOA();
  says: a new owner must be a key without code (or an EIP-7702 account)
  for:
  - evidence-2
  - action
- id: k1-set
  source: '0x0000000031ef4155c978d48a8a7d4edba03b04fe'
  file: K1MeeValidator.sol
  line: 118
  has: smartAccountOwners[msg.sender] = newOwner;
  says: the account itself sets a new owner
  for:
  - evidence-2
  - action
- id: nx-install
  source: '0x00000000383e8cbe298514674ea60ee1d1de50ac'
  file: Nexus.sol
  line: 231
  has: function installModule(uint256 moduleTypeId, address module, bytes calldata initData) external payable virtual override
    onlyEntryPointOrSelf {
  says: another validator can be installed through a signed operation
  for:
  - action
- id: executors
  call: '0x5b18b587874045ecc326f4e31b3ec5a7f635e1de'
  fn: getExecutorsPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0x3092d0e9cc6f1c2ca7b94725ea8e863b508e00cb'
  - '0x0000000000000000000000000000000000000001'
  says: one executor is installed
  for:
  - notes
- id: ex-owner
  call: '0x3092d0e9cc6f1c2ca7b94725ea8e863b508e00cb'
  fn: owner()(address)
  is: '0xb6fcf1020833243c8a51721bda1f2429654a21b1'
  says: the executor has an owner
  for:
  - notes
- id: pull-owner
  call: '0x3092d0e9cc6f1c2ca7b94725ea8e863b508e00cb'
  data: '0xdc772e940000000000000000000000005b18b587874045ecc326f4e31b3ec5a7f635e1de000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b6fcf1020833243c8a51721bda1f2429654a21b10000000000000000000000000000000000000000000000000000000000000000'
  says: the executor's pull runs for its owner
  for:
  - notes
  from: '0xb6fcf1020833243c8a51721bda1f2429654a21b1'
  is: 0x
- id: pull-acct
  call: '0x3092d0e9cc6f1c2ca7b94725ea8e863b508e00cb'
  data: '0xdc772e940000000000000000000000005b18b587874045ecc326f4e31b3ec5a7f635e1de000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b6fcf1020833243c8a51721bda1f2429654a21b10000000000000000000000000000000000000000000000000000000000000000'
  says: and refuses the account's owner
  for:
  - notes
  from: '0xc662e229252385cc9f7c0bc699b7a4c20ab7fea0'
  reverts_with: '0x30cd7471'
- id: pull-other-receiver
  call: '0x3092d0e9cc6f1c2ca7b94725ea8e863b508e00cb'
  data: '0xdc772e940000000000000000000000005b18b587874045ecc326f4e31b3ec5a7f635e1de000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000beef'
  from: '0xb6fcf1020833243c8a51721bda1f2429654a21b1'
  reverts: true
  says: the pull runs for the executor's owner but pays only that owner, not a receiver the caller names
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  call: "0x5b18b587874045ecc326f4e31b3ec5a7f635e1de"
  fn: "entryPoint()(address)"
  is: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  says: "the account trusts EntryPoint v0.7"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified K1MeeValidator source and node calls settle it: the stored owner's ECDSA signature is the only route, the owner has no code, and the account can rotate it."
  claims: "8f7228053aca77df4422f344eb55569463d0c114e229242e0bccfa65152dcab7"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the default K1MeeValidator recovers the stored owner in validateUserOp; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "01291687e338c9491b720cab499647f2ef640f9001b7a2b56f0e78fe3bc894f6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The stored owner is the only signer and can send handleOps itself on EntryPoint v0.7, which takes a caller with code, so its wallet vouches first: covered."
  claims: "daf45f387c96d545f9368628b62002049da05c9175c838d88be48b29935369ba"
related: []
---

## What happens

This Nexus account runs user operations through its default validator, K1MeeValidator, which accepts only an ECDSA signature from the stored owner. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [K1MeeValidator](https://etherscan.io/address/0x0000000031ef4155c978d48a8a7d4edba03b04fe#code) recovers the signature by ECDSA and accepts it only from the account's stored owner.
- [transferOwnership](https://etherscan.io/address/0x0000000031ef4155c978d48a8a7d4edba03b04fe#code) lets the account set a new owner, but only one without code.
- The [account](https://etherscan.io/address/0x5b18b587874045ecc326f4e31b3ec5a7f635e1de) holds 0 ETH.

## Reviewer notes

### Mechanism

An ERC-1967 proxy of Nexus 1.2.0 0x00000000383e8cbe298514674ea60ee1d1de50ac. With no validator installed, validateUserOp uses the immutable default K1MeeValidator 0x0000000031ef4155c978d48a8a7d4edba03b04fe (ModuleManager.sol 645). It reads the stored owner 0xc662e229252385cc9f7c0bc699b7a4c20ab7fea0 (K1MeeValidator.sol 174) and accepts a signature whose ECDSA recovery equals it (EcdsaLib.sol 19); there is no ERC-1271 route. Under EIP-8151 an owner with real code recovers nothing unless its wallet vouched first; it can send handleOps itself on EntryPoint v0.7, so it does. The account can rotate the owner (K1MeeValidator.sol 116-118, an owner without code only) or install another validator through a signed operation (Nexus.sol 231). One executor, 0x3092d0e9cc6f1c2ca7b94725ea8e863b508e00cb (unverified), is installed; its pull function answers only its own owner 0xb6fcf1020833243c8a51721bda1f2429654a21b1, not the account's owner, and pays only that owner: a probe naming another receiver reverts. The pull's payload routes a call through the account with an ERC-20 transfer inside.

### Checks

- Header facts: this address alone, at block 26,590,000.
- Ruled out: an own-key reading (PQ-20): the compared value is the stored owner, not the account's address.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source and on-chain calls (task #557, row 61 of the post-snapshot proxy rows of #524).
- 2026-12-10: answered the executor question from its bytecode and probes; confirmed by parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches.
