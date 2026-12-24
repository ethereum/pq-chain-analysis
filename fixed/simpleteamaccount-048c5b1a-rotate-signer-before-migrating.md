---
id: simpleteamaccount-048c5b1a-rotate-signer-before-migrating
format: 2
title: Team account refuses its ECDSA keys once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if a key's account takes real code; the key can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  name: SimpleTeamAccount
  project: stackup-wallet
  code: verified
  code_url: https://etherscan.io/address/0x83e759df2550d0cb1714f095d208ad7225fda56a#code
  proxy_of: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  copies: 23
  family: db6f57afafd13ae2e0dc7a39b850dd89
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Replace each stored ECDSA key, and the verifier, through the account itself before that key's account takes
  real code.
evidence_level: source
checks:
- id: dispatch
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  lines:
  - 231
  - 233
  has: 'require(signer.level != Access.Outsider, "account: unauthorized");'
  says: an operation names a signer id, and the entry stored under it must be above outsider
  for:
  - what
- id: ecdsa
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  lines:
  - 269
  - 270
  has: == ECDSA.recover(ECDSA.toEthSignedMessageHash(userOpHash), data)
  says: an ECDSA owner is approved by recovering the signature and matching the stored address
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  lines:
  - 294
  - 296
  has: verifier == ECDSA.recover(ECDSA.toEthSignedMessageHash(verifierHash), data[:65])
  says: a member operation must also carry the stored verifier's ECDSA co-signature
  for:
  - evidence-1
  - what
- id: webauthn
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  line: 259
  has: WebAuthn.verify(challenge, true, auth, signer.pubKeySlt1, signer.pubKeySlt2)
  says: a stored passkey owner is verified with P-256, with no signature recovery
  for:
  - notes
- id: rotate
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  line: 177
  has: function setECDSASigner(address ecdsa, Access level) external onlySelf {
  says: the account can install a replacement ECDSA signer, but only from itself
  for:
  - action
  - justification
  - what
- id: rotate-verifier
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  line: 195
  has: function setVerifier(address aVerifier) external onlySelf {
  says: the verifier is replaceable the same way, from the account itself
  for:
  - action
- id: onlyself
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  line: 102
  has: require(msg.sender == address(this), "only self");
  says: the setters run only when the account itself is the caller
  for:
  - what
- id: execute
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  lines:
  - 111
  - 112
  has: function execute(address target, uint256 value, bytes calldata data) external
  says: execute, the account's outbound call, is guarded to the entry point
  for:
  - what
- id: entry-guard
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/core/BaseAccount.sol
  lines:
  - 49
  - 53
  has: msg.sender == address(entryPoint())
  says: the account's execution requires the caller to be its entry point
  for:
  - what
- id: validation
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/core/BaseAccount.sol
  lines:
  - 35
  - 43
  has: validationData = _validateSignature(userOp, userOpHash);
  says: the entry point's call to validateUserOp runs the signature check
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: validation-entry
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/core/BaseAccount.sol
  lines:
  - 49
  - 53
  has: msg.sender == address(entryPoint()),
  says: only the entry point can call the account's validation, which a bundler reaches through the entry point
  for:
  - justification
  - what
- id: verifier-set
  call: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  fn: verifier()(address)
  is: '0xe3a89ace417beee36a1b57564ba4e08943124864'
  says: a verifier address is stored on the account
  for:
  - evidence-2
- id: verifier-eoa
  code: '0xe3a89ace417beee36a1b57564ba4e08943124864'
  is: empty
  says: 'the verifier address holds no code: its key can sign today'
  for:
  - notes
- id: verifier-unused
  nonce: '0xe3a89ace417beee36a1b57564ba4e08943124864'
  is: 0
  says: the verifier key has sent no transaction as of the block
  for:
  - notes
- id: entry
  call: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the ERC-4337 entry point the account is bound to
  for:
  - notes
- id: initialized
  storage: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  slot: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffbf601132'
  is: 2
  says: 'the initialization flag reads version 1: the account was initialized'
  for:
  - evidence-2
- id: empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x048c5b1ad277c2755eece03692e23fd7db813922'
  is: 0
  says: the account holds no ETH
  for:
  - evidence-2
  - whose
- id: unused
  call: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  fn: getNonce()(uint256)
  is: 0
  says: the account's operation counter on the entry point's sequential key is zero
  for:
  - evidence-2
- id: admin-slot
  storage: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: 'the proxy''s admin slot is empty: nobody can change its implementation'
  for:
  - admin
  - upgradeable
- id: proxy-code
  bytecode: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  has: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  says: the proxy's code embeds the standard EIP-1967 implementation slot
  for:
  - upgradeable
- id: no-upgrade-selector
  bytecode: '0x048c5b1ad277c2755eece03692e23fd7db813922'
  has: 3659cfe6
  absent: true
  says: the upgradeTo selector appears nowhere in the proxy's code
  for:
  - upgradeable
- id: recover-revert
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: solady/src/utils/ECDSA.sol
  lines:
  - 50
  - 74
  has: if returndatasize() { break }
  says: the recovery library reverts when the precompile returns nothing, as it does for an account with real code
  for:
  - what
- id: recover-gas
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: solady/src/utils/ECDSA.sol
  line: 70
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: each recovery is given all remaining gas, not a fixed amount
  for:
  - notes
- id: treasury
  source: '0x83e759df2550d0cb1714f095d208ad7225fda56a'
  file: contracts/samples/SimpleTeamAccount.sol
  line: 44
  has: simple account for teams that require a shared treasury
  says: 'the account''s own description: a shared treasury for a team'
  for:
  - whose
- id: team
  ref: https://github.com/stackup-wallet/simple-team-account/blob/fac8e626ed6435e82dbd7f258869e46b5e91ba64/README.md
  says: Stackup's repository names this implementation address as its SimpleTeamAccount
  for:
  - project
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-048c5b1a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Stackup SimpleTeamAccount proxy, initialized with a stored verifier, that holds nothing and has
    run no operations: its stored ECDSA signer keys and verifier are refused once their accounts take real code,
    and they can be replaced only through the account itself, since the proxy has no upgrade path (empty admin slot,
    no upgrade selector in its 183 bytes), so key rotation is the only fix; the same code runs at about 23 other
    addresses, each its own row. Stays a candidate: which signer keys are ECDSA versus WebAuthn passkeys, and whether
    any of their accounts already hold code, show only in the initialization and signer-set event logs, which the
    card leaves as its two questions. Refuter agreed after re-running 23 of the author''s checks plus 13 refutation
    attempts; the chain-readable verifier is set, codeless and unused.'
- who: "reader-41"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks re-run at the block pass: recovery against the stored key and verifier in verified source, onlySelf setters behind the entry-point guard, verifier an unused EOA, and the 183-byte proxy with an empty admin slot and no upgrade selector."
  claims: "d1a2d2706ee604505e5143cf84a262c5845c3d26d11e6ec349c3023a6c8379df"
- who: "skylenet:T-01a29996-0694-73da-bc6d-635ac760fed2, Amazon Ergo"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp runs the signature recovery in the entry point's call, where the signer's account cannot run first to vouch; the onlySelf setters need a signed operation, and every check re-ran at the block."
  claims: "1b1f87c33b771da6b4d238797ccee507747df559fbbc66491c3d2944b0c19dbd"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.7 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This team account executes only what a stored key approves, checked when the entry point validates an operation. If a stored ECDSA key's account takes real code, that key can send its own operation, so its wallet vouches first; a wallet that can't vouch locks the account if it is the sole key.

## Evidence

- The [verified source](https://etherscan.io/address/0x83e759df2550d0cb1714f095d208ad7225fda56a#code) recovers each ECDSA signature against the stored key or verifier; a 7702 delegation still recovers.
- The [account](https://etherscan.io/address/0x048c5b1ad277c2755eece03692e23fd7db813922) is initialized with a stored verifier, holds no ETH, and its operation counter stands at zero.
- [validateUserOp](https://etherscan.io/address/0x83e759df2550d0cb1714f095d208ad7225fda56a#code) runs the signature check when the entry point calls it.

## Reviewer notes

### Mechanism

Operations reach this account only through its entry point, which validateUserOp requires as caller: anyone may send the transaction, a stored signer included, so that signer's wallet can run first and vouch. Validation reads the signer id from the first 32 bytes of the operation's signature data and loads that entry; an unknown id reverts 'account: unauthorized'. A zero second word marks an ECDSA key: an owner is approved when the recovered signer of the operation hash equals the stored address, and a member also needs the stored verifier's ECDSA co-signature. A nonzero second word marks a WebAuthn passkey, verified with P-256; a member again needs the verifier's co-signature. The recovery library calls the precompile with all remaining gas and reverts when it returns nothing, as under EIP-8151 once the recovered account holds real code; an EIP-7702 delegation still recovers. The signer and verifier setters require the account itself as caller, reachable only through execute and executeBatch from the entry point. State at block 26,438,999: initialized (flag 2), verifier 0xe3A89ace417BEee36A1B57564bA4E08943124864 (an EOA, no transaction), no ETH, operation counter 0; the 183-byte proxy has an empty admin slot and no upgrade selector, so the code cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: No ERC-1271 path: the validation asks only the signature precompile and the stored entries (lines 231-298), so a signer whose account already holds real code has no fallback here.
- Ruled out: which stored signers are ECDSA keys or passkeys, and whether any already has code, shows only in the initialization events; asked as a question, and the verifier holds no code.
- Ruled out: fixed gas and a current lock: each recovery gets all remaining gas, and the account holds no ETH with operation counter zero, so nothing is locked today; the keys are live and the setters work.
- Ruled out: Other addresses run this code and are their own rows; every check here reads this address's state at block 26,438,999.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Which stored signers are ECDSA keys or WebAuthn passkeys, and whose accounts they are, shows only in the initialization and signer-set events.
- Whether any stored signer's account already holds real code, which would make the refusal current (the verifier's holds none at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted: ERC-4337 validation cannot run the signer's account first; kept with unfixed: no-vouch.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
