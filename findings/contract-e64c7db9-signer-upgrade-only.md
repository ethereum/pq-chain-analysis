---
id: contract-e64c7db9-signer-upgrade-only
format: 2
title: Collection factory refuses all requests if its signing key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, creators lose the new collection and cannot make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64c7db9dfa96c30e05f79e642d8aa571d4382f5'
  code: bytecode
  code_url: https://etherscan.io/address/0xe64c7db9dfa96c30e05f79e642d8aa571d4382f5#code
  proxy_of: '0xc76d0e70128ed20973c2c9f18dc9874c26c3a3f8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4208d562f74dca0f62da2483a6888b520c686e62'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the proxy to code with a new signing key before the current key's account moves to real code.
evidence_level: bytecode
checks:
- id: eq-signer
  bytecode: '0xc76d0e70128ed20973c2c9f18dc9874c26c3a3f8'
  has: 7f000000000000000000000000f0d8c6284a1305fe5359cf26c194ce6fc6a050418116911614
  says: the code compares the recovered address with the built-in key 0xf0d8…5041 (PUSH32, AND, AND, EQ)
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xe64c7db9dfa96c30e05f79e642d8aa571d4382f5'
  fn: signWallet()(address)
  is: '0xf0d8c6284a1305fe5359cf26c194ce6fc6a05041'
  says: the factory's signing key is 0xf0d8…5041
  for:
  - evidence-1
  - what
- id: bad-sig
  call: '0xe64c7db9dfa96c30e05f79e642d8aa571d4382f5'
  from: '0x0000000000000000000000000000000000000001'
  data: '0xea20c98800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNATURE
  says: newFileAccessContract with a request signed by another key reverts with INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: no-1271
  selector: '0xc76d0e70128ed20973c2c9f18dc9874c26c3a3f8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0xc76d0e70128ed20973c2c9f18dc9874c26c3a3f8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: admin-slot
  storage: '0xe64c7db9dfa96c30e05f79e642d8aa571d4382f5'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x4208d562f74dca0f62da2483a6888b520c686e62'
  says: the proxy's upgrade admin is 0x4208…6e62
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-owner
  call: '0x4208d562f74dca0f62da2483a6888b520c686e62'
  fn: owner()(address)
  is: '0xe74cc8ed97cf963297c303a899b94feac265f213'
  says: the proxy admin is owned by 0xe74c…f213
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xe74cc8ed97cf963297c303a899b94feac265f213'
  is: 42
  says: the admin's owner is an account that has sent 42 transactions
  for:
  - action
  - evidence-2
- id: "who-sends"
  call: "0xe64c7db9dfa96c30e05f79e642d8aa571d4382f5"
  from: "0x00000000000000000000000000000000000000aa"
  data: "0xea20c98800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "INVALID_SIGNATURE"
  says: "any account can send the request: a stranger's call reaches the signature check"
  for:
  - what
  - justification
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
- who: r-e64c7db9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: File access collection factory proxy (implementation 0xc76d0e70, unverified): the only creating
    function compares the recovered signer with a key built into the code, no setter, no ERC-1271; a request signed
    by another key reverts INVALID_SIGNATURE. Moved from fixed-signer to signer-upgrade-only (PQ-17, INFORMATIONAL):
    only a proxy upgrade replaces the key, and the ProxyAdmin''s owner is a live account. Open questions on current
    use and the key holder keep it a candidate. Refuter agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claim settled: eq-signer/bad-sig show every request must recover to immutable signWallet 0xf0d8\u20265041, no-1271 rules out a code-signer path, only an upgrade via admin 0x4208\u20266e62 replaces the key"
  claims: "bc54543977772117b01bbc881094e81e57e8c0981da6d45fc023db02f74cc56e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: creators hold the key's signature and lose the new collection; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "61483fdf1ad8600415e47a9bfcc26dfa057c93dacd755e9bd1ba3b8e99928e1a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: the buyer sends the signed mint, the signer is fixed and no direct call replaces it, so the refused buyer can't make the key vouch: third-party. The who-sends check passes."
  claims: "b50bc7499a03a8b8b007e442a572860f51405842bd705969629e78f5f532c95c"
related: []
---

## What happens

This upgradeable factory creates a file access collection only for a request signed by one key built into its code. If that key's account takes real code, every request fails until the proxy is upgraded to code with a new key. Creators cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [factory code](https://etherscan.io/address/0xc76d0e70128ed20973c2c9f18dc9874c26c3a3f8#code) compares the recovered signer with the built-in key 0xf0d8…5041 and reverts with INVALID_SIGNATURE.
- The [proxy admin](https://etherscan.io/address/0x4208d562f74dca0f62da2483a6888b520c686e62#readContract) that can upgrade the factory is owned by the account 0xe74c…f213.

## Reviewer notes

### Mechanism

Unverified implementation 0xc76d…a3f8 behind a transparent proxy. newFileAccessContract (0xea20c988) checks that the request id is not yet executed, then calls verify (0xc83179bf): it hashes the request with an EIP-712 domain, recovers the signer through OpenZeppelin ECDSA (staticcall to the precompile, all gas) and compares it (bytecode offset 2375: PUSH32 immutable, AND, EQ) with the immutable signWallet 0xf0d8c6284a1305fe5359cf26c194ce6fc6a05041. A mismatch reverts INVALID_SIGNATURE; a match goes on to the fee and name checks and creates the collection from the token beacon. The immutable lives in the implementation code, so only an upgrade through ProxyAdmin 0x4208…6e62 (owner 0xe74c…f213, an account without code, nonce 42) changes it. Amended text: creators send the key's signature and lose the new collection when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old claim of a presale with deposit and claim: this code is a file access collection factory, not a presale (its selectors and revert strings).
- Ruled out: a setter for the key: signWallet is an immutable (PUSH32 at offset 553 and 2375) and no function writes it.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a second path that creates a collection without a signature: the other functions are initialize, ownership, addTokensCreated and addTokensMinted (restricted to authorized callers by revert text) and views; owner() is the zero address.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all gas (GAS before STATICCALL at offset 5915).

### Questions

- Is the factory still in use: when was newFileAccessContract last called, and how many collections exist? The proxy's nonce is 2 at the block; the answer needs its logs.
- Who holds the signing key 0xf0d8…5041: the team's backend or another service? It has sent no transaction (nonce 0).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: a `who-sends` check added, as the reader of #4932 asked (#4903).
