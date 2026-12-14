---
id: forwarder-b2b5841d-signed-shortcut-lost
format: 2
title: OpenGSN's forwarder stops relaying for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; that signer can still call a standard recipient
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  name: Forwarder
  project: opengsn
  code: verified
  code_url: https://etherscan.io/address/0xb2b5841dbef766d4b521221732f9b618fcf34a87#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell GSN users that an account moving to real code can no longer sign relay requests here and must call
  recipients directly.
evidence_level: source
checks:
- id: recover
  source: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  file: contracts-link/forwarder/Forwarder.sol
  line: 160
  has: 'require(tx.origin == DRY_RUN_ADDRESS || digest.recover(sig) == req.from, "FWD: signature mismatch");'
  says: the signature must recover with ECDSA to the request's from address; there is no other check for accounts
    with code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  file: contracts-link/forwarder/Forwarder.sol
  lines:
  - 84
  - 87
  has: '(success,ret) = req.to.call{gas : req.gas, value : req.value}(callData);'
  says: after the check the forwarder calls the target with the signer appended
  for:
  - what
- id: team
  ref: https://github.com/opengsn/docs/blob/4e4412a273bc1aaecca69000148098e218e35a56/networks/ethereum/mainnet.md#L7
  says: OpenGSN's documentation names this address its Ethereum mainnet Forwarder
  for:
  - project
  - what
- id: no-owner
  selector: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  fn: owner()
  absent: true
  says: the forwarder has no owner function
  for:
  - what
- id: no-pause
  selector: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  fn: paused()
  absent: true
  says: the forwarder has no paused flag
  for:
  - what
- id: domain
  call: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  fn: domains(bytes32)(bool)
  args:
  - '0x880848c99c6a2baf80352862217a894faafbbf302390c204d60257b0880cae61'
  is: true
  says: the GSN v3 domain separator (GSN Relayed Transaction, version 3) is registered
  for:
  - what
- id: typehash
  call: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  fn: typeHashes(bytes32)(bool)
  args:
  - '0xf17b6c1ec6c338d6106d1123b3e60d72bf94a96d947bfc91ce7b47facaf428c0'
  is: true
  says: the GSN v3 RelayRequest type is registered
  for:
  - what
- id: tx
  tx: '0x21d9c0ae94fc3c57e1fe1f7275eb1f5500502b0fd85537a17465143413147920'
  to: '0x8f812fae28a3aa634d97659091d6540fabd234f5'
  ok: true
  says: a relayCall to OpenGSN's RelayHub naming this forwarder succeeded
  for:
  - evidence-2
- id: n0
  call: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  fn: getNonce(address)(uint256)
  args:
  - '0x571d0ec17d84fdee89f5c9cf6b2fd930205e776f'
  at: 26371966
  is: '0'
  says: before that block the signer had used no nonce here
  for:
  - evidence-2
  - what
- id: n1
  call: '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  fn: getNonce(address)(uint256)
  args:
  - '0x571d0ec17d84fdee89f5c9cf6b2fd930205e776f'
  at: 26371967
  is: '1'
  says: in that block the forwarder executed one signed request of that signer
  for:
  - evidence-2
  - what
- id: ctf-trust
  call: '0xe5cb218652b4d550d13c4014a64a238d2e80343f'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  is: true
  says: CaptureTheFlag trusts this forwarder
  for:
  - evidence-3
- id: ctf-msgsender
  source: '0xe5cb218652b4d550d13c4014a64a238d2e80343f'
  file: '@opengsn/contracts/src/ERC2771Recipient.sol'
  lines:
  - 42
  - 53
  has: ret = msg.sender;
  says: a call not from the forwarder is taken as from its own sender
  for:
  - action
  - evidence-3
  - justification
- id: ctf-direct
  call: '0xe5cb218652b4d550d13c4014a64a238d2e80343f'
  data: '0x239e26f2'
  from: '0x207ab572e6962060f42498822a66c72d9776ffef'
  is: 0x
  says: a recent signer's own direct captureTheFlag call succeeds
  for:
  - action
  - evidence-3
  - justification
- id: swap-only
  source: '0x1169a05aa33d35cc2636832dcca244642fbf3992'
  file: contracts/ERC20toAny/TokenSwapERC20toAny.sol
  line: 66
  has: require(isTrustedForwarder(msg.sender), "Not forwarder");
  says: the token-swap recipient accepts calls only from its trusted forwarder
  for:
  - notes
- id: swap-trust
  call: '0x1169a05aa33d35cc2636832dcca244642fbf3992'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xb2b5841dbef766d4b521221732f9b618fcf34a87'
  is: true
  says: the token-swap recipient trusts this forwarder
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2b5841d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OpenGSN v3 mainnet Forwarder: relays a request only when its sender signed it with ECDSA (line 160),
    no ERC-1271; a sender whose account takes real code loses the relay and keeps direct calls to recipients that
    accept them. INFORMATIONAL PQ-19; live (no owner or pause, the GSN v3 domain and type registered, requests relayed
    in November 2026). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forwarder.sol:160 accepts only digest.recover(sig)==req.from; no owner/pause and registered GSN v3 domain/type keep it live; ERC2771Recipient msg.sender fallback leaves direct call"
  claims: "62173d20bbacba1bb5db6c74451a17eba2d5426bcf49db8b25636a73dff815b6"
related: []
---

## What happens

OpenGSN's forwarder relays a call for an account only when it signed the request with ECDSA; accounts with code are asked no other way. The path is live: no owner or pause, and it relayed requests in November 2026. An account that takes real code loses it; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySig](https://etherscan.io/address/0xb2b5841dbef766d4b521221732f9b618fcf34a87#code) requires the ECDSA-recovered signer to equal the request's from address, with no ERC-1271 check.
- A [relayed swap](https://etherscan.io/tx/0x21d9c0ae94fc3c57e1fe1f7275eb1f5500502b0fd85537a17465143413147920) went through it in November 2026: its signer's nonce here rose from 0 to 1 in that block.
- [CaptureTheFlag](https://etherscan.io/address/0xe5cb218652b4d550d13c4014a64a238d2e80343f#code), an OpenGSN recipient, trusts this forwarder and accepts the same call sent directly by a recent signer.

## Reviewer notes

### Mechanism

execute (lines 65-95) calls _verifySig, then checks and bumps the nonce of req.from, then calls req.to with req.from appended (line 84, ERC-2771). _verifySig (lines 143-161) requires a registered domain separator and request type, and that the EIP-712 digest recovers with ECDSA to req.from (line 160); the tx.origin == 0 branch is reachable only in simulations. registerRequestType and registerDomainSeparator (lines 106-134) are open to anyone, and the source has no owner, pause or upgrade. The GSN v3 domain (name GSN Relayed Transaction, version 3) and the RelayRequest type are registered at the block. Under EIP-8151 a req.from with real code recovers nothing and execute reverts; an EIP-7702 delegation still recovers. Recipients built on OpenGSN's ERC2771Recipient fall back to msg.sender when not called by the forwarder, so the account can make the same call itself; CaptureTheFlag does. The token-swap recipient 0x1169a05a used in the November 2026 relays accepts calls only from this forwarder (its fromForwarder modifier, line 66), so its users lose that gasless swap; their tokens stay in their own accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: _verifySig compares the ECDSA-recovered address only (line 160).
- Ruled out: dormant or closed: no owner() or paused() in the code; the GSN v3 domain and request type are registered; requests from two signers were executed in November 2026.
- Ruled out: breaks by itself: the recovery goes through OpenZeppelin ECDSA with all gas; no replay of this forwarder is in the study's record.
- Ruled out: the leftover-ETH transfer to req.from with 2,300 gas (line 91): reached only after a valid signature, which an account with real code cannot give.
- Ruled out: both recent signers: one has no code, the other an EIP-7702 delegation, so both still sign here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
