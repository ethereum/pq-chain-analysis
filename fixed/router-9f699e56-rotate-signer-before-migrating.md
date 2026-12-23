---
id: router-9f699e56-rotate-signer-before-migrating
format: 2
title: Rhinestone router's fill signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Fills stop if the signer's account takes real code; the adder role can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  name: Router
  project: rhinestone
  code: verified
  code_url: https://etherscan.io/address/0x9f699e562e1c2d6886894e863a50cf9af49dd55e#code
  copies: 2
  family: 43bbfa91a662e24d0f205751d24b1f22
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new fill signer with setAtomicFillSigner before the current signer's account moves to real code.
evidence_level: source
checks:
- id: team
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/Router.sol
  line: 9
  has: '@author Rhinestone'
  says: the verified source names Rhinestone as its author
  for:
  - project
  - what
- id: ecdsa
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/core/RouterLogic.sol
  line: 153
  has: atomic = (signer == ECDSA.recoverCalldata(hash, atomicSig));
  says: the fill signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: notzero
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/core/RouterLogic.sol
  line: 150
  has: require(signer != address(0), IRouter.AtomicSignerNotSet());
  says: fills revert while the signer is zero
  for:
  - what
- id: gate
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/core/RouterLogic.sol
  line: 201
  has: require(_isAtomic(hash, atomicFillSignature), IRouter.InvalidAtomicity());
  says: a fill batch runs only if the signature matches
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: node_modules/solady/src/utils/ECDSA.sol
  lines:
  - 92
  - 105
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: recoverCalldata accepts 64- or 65-byte signatures and calls the precompile with all gas
  for:
  - what
- id: no1271
  bytecode: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/core/RouterManager.sol
  lines:
  - 88
  - 89
  has: $atomicFillSigner = newSigner;
  says: setAtomicFillSigner, for ADD_ROLE, replaces the fill signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/core/RouterManager.sol
  lines:
  - 79
  - 80
  has: $atomicFillSigner = address(0);
  says: pauseRouter, for ADD_ROLE, sets the signer to zero
  for:
  - what
- id: signer
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  fn: $atomicFillSigner()(address)
  is: '0x2eeda3e941852d4e4a530e5e07bb58e900691248'
  says: the stored fill signer at the block
  for:
  - what
- id: signercode
  code: '0x2eeda3e941852d4e4a530e5e07bb58e900691248'
  is: empty
  says: the fill signer has no code
  for:
  - what
- id: signernonce
  nonce: '0x2eeda3e941852d4e4a530e5e07bb58e900691248'
  is: 0
  says: the fill signer has sent no transaction
  for:
  - notes
- id: addrole
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000001001'
  - '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
  is: true
  says: 0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f holds ADD_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setok
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  data: '0x12e827f4000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f'
  is: ''
  says: a simulated setAtomicFillSigner from the ADD_ROLE holder succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setno
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  data: '0x12e827f4000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xe2517d3f'
  says: setAtomicFillSigner from an address without the role reverts
  for:
  - notes
- id: badsig
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  data: '0x000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419049c7022ae55fa383792f6573eda655a0b394fb0c44be6113983f22ee67cee16e4262494976ec74336858fb40055bba20ed5ccf667167b7bb0ebafc672018e21b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xcd017cfa'
  says: a fill signed by a key other than the stored signer reverts with InvalidAtomicity
  for:
  - what
- id: goodsig
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  data: '0x000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419049c7022ae55fa383792f6573eda655a0b394fb0c44be6113983f22ee67cee16e4262494976ec74336858fb40055bba20ed5ccf667167b7bb0ebafc672018e21b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x9f699e562e1c2d6886894e863a50cf9af49dd55e':
      stateDiff:
        '0xc4b2004c4b34d318073de888df54afc687a3e138e1c2fb1900864361208d1039': '0x0000000000000000000000011563915e194d8cfba1943570603f7606a3115508'
  is: ''
  says: the same fill passes when the stored signer is that key
  for:
  - what
- id: claimroute
  source: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  file: src/router/core/RouterLogic.sol
  lines:
  - 436
  - 443
  has: _processDirectClaimRoute(selector, adapterCalldata)
  says: routeClaim runs claim routes with no signature
  for:
  - what
- id: claimok
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  data: '0x0fbb12dc0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: ''
  says: an empty unsigned routeClaim call succeeds
  for:
  - what
- id: init
  call: '0x9f699e562e1c2d6886894e863a50cf9af49dd55e'
  fn: initialized()(bool)
  is: true
  says: this address is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9f699e56, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; fills live; adder-role holder''s setAtomicFillSigner writes the key the fill checks;
    refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isAtomic (RouterLogic.sol:150-153) needs the stored signer's ECDSA signature, no 1271; signer set, codeless (live); setAtomicFillSigner simulated from ADD_ROLE holder succeeds"
  claims: "5bb3170a9220c3f8385a4cbcfc602ac760133dd3faad4db1b985c422d47dce9a"
related: []
---

## What happens

Rhinestone's router runs fill batches only with an ECDSA signature of its stored fill signer. Live: the signer is set and has no code; the adder role can replace it or pause fills. A signer whose account takes real code stops passing; an EIP-7702 delegation still works. Claims need no signature.

## Evidence

- [_isAtomic](https://etherscan.io/address/0x9f699e562e1c2d6886894e863a50cf9af49dd55e#code) recovers the fill signature with ECDSA and compares it with the stored signer; the code has no ERC-1271 check.
- [setAtomicFillSigner](https://etherscan.io/address/0x9f699e562e1c2d6886894e863a50cf9af49dd55e#code) replaces the signer for the adder role, which 0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f holds at the block.

## Reviewer notes

### Mechanism

optimized_routeFill921336808 hashes the encoded adapter calldatas and requires _isAtomic (RouterLogic lines 145-154, 201): the stored $atomicFillSigner must be non-zero and equal ECDSA.recoverCalldata of the signature. Solady's recoverCalldata takes 64- or 65-byte signatures and calls the precompile with all gas. A simulated fill with an outside key's signature reverts with InvalidAtomicity; the same call with the signer slot overridden to that key succeeds. setAtomicFillSigner and pauseRouter (RouterManager lines 79-90) need ADD_ROLE; 0x61e8ac0a758afeefbd556f713ecf0a8cbd00288f holds it and a simulated setAtomicFillSigner from it succeeds, while another sender reverts. routeClaim runs claim adapters and the singleCall and multiCall routes with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _isAtomic has none and the runtime code lacks the 0x1626ba7e selector.
- Ruled out: a fixed gas amount: recoverCalldata gives the precompile gas(), not a constant.
- Ruled out: an unset or contract signer: the stored signer is non-zero, with no code and nonce 0.
- Ruled out: an unused implementation: the constructor set the signer and roles here and initialized is true.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
