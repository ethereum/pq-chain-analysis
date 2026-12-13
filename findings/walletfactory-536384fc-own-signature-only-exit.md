---
id: walletfactory-536384fc-own-signature-only-exit
format: 2
title: New wallet owners with real code cannot authorise the creation refund
status: confirmed
severity: INFORMATIONAL
justification: The refund leaves the new wallet only on its owner's own ECDSA signature; it breaks only if the owner
  takes real code.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  name: WalletFactory
  project: argent
  label: 'Argent: Wallet Factory'
  code: verified
  code_url: https://etherscan.io/address/0x536384fcd25b576265b6775f383d5ac408ff9db7#code
  copies: 2
  family: 51b88864f169fe94204cce191ff392b5
  admin: '0xa5c603e1c27a96171487aea0649b01c56248d2e8'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 91
impact: liveness
action: Tell new owners to sign the creation refund before their accounts take real code; create wallets without
  a refund after.
evidence_level: executed
checks:
- id: refund-guard
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 101
  has: if (_refundAmount > 0 && _ownerSignature.length == 65) {
  says: the owner's signature is read only when the call asks for a refund and passes a 65-byte signature
  for:
  - action
  - what
- id: refund-recover
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 245
  has: address signer = Utils.recoverSigner(signedHash, _ownerSignature, 0);
  says: validateAndRefund recovers the owner from the refund signature
  for:
  - evidence-1
  - what
- id: refund-match
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  lines:
  - 246
  - 248
  has: invokeWallet(_wallet, refundAddress, _refundAmount
  says: the refund is paid from the new wallet to the refund address only when the recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/modules/common/Utils.sol
  line: 56
  has: address recoveredAddress = ecrecover(_signedHash, v, r, s);
  says: the refund signature is recovered with the ecrecover precompile
  for:
  - justification
  - what
- id: zero-revert
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/modules/common/Utils.sol
  line: 57
  has: 'require(recoveredAddress != address(0), "Utils: ecrecover returned 0");'
  says: a recovery that returns no address reverts the whole creation
  for:
  - justification
  - what
- id: manager-gate
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 221
  has: 'require(managers[manager], "WF: unauthorised wallet creation");'
  says: 'a wallet is created only for a manager: the caller, or a recovered manager, must be in the manager set'
  for:
  - what
- id: team
  source: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  file: contracts/infrastructure/WalletFactory.sol
  line: 1
  has: Argent Labs Ltd.
  says: the verified source names Argent Labs
  for:
  - project
- id: manager-is-caller
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  fn: managers(address)(bool)
  args:
  - '0xf7f8bbb310df9cf0a99b2121c27a9f891507fedb'
  is: true
  says: the account that created the wallet in the cited transaction is a manager at the block
  for:
  - notes
- id: owner-code
  code: '0xbd65e493635e8a394330005841a09e0a7cbeb28b'
  is: empty
  says: the owner that signed the cited creation has no code at the block
  for:
  - what
- id: creation-tx
  tx: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  to: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  ok: true
  says: a wallet creation carrying a refund succeeded at block 26,369,884
  for:
  - evidence-2
- id: replay-today
  replay: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  run: today
  ok: true
  says: the study's replay reproduces the creation as it was sent
  for:
  - evidence-2
  - what
- id: replay-eip8151
  replay: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  run: eip8151
  ok: true
  says: the change alone does not break the creation
  for:
  - notes
- id: replay-signer-code
  replay: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  run: eip8151_signer_code
  ok: false
  says: the same creation reverts under EIP-8151 once the owner's account has real code
  for:
  - evidence-2
  - what
- id: replay-delegated
  replay: '0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153'
  run: eip8151_signer_delegated
  ok: true
  says: an EIP-7702 delegation at the owner still recovers, so only real code breaks it
  for:
  - notes
- id: no-refund-creation
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  from: '0xf7f8bbb310df9cf0a99b2121c27a9f891507fedb'
  fn: createCounterfactualWallet(address,address[],address,bytes20,uint256,address,bytes,bytes)(address)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - '0x8107c6465785a37c57421f051130bd698c526a0c'
  - '0x1111111111111111111111111111111111111111'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - 0x
  is: '0xef041B4e9b1e3D80c227061BA67Ec9D60690FEe7'
  says: a creation with no refund and no owner signature succeeds for an owner that is a contract at the block
  for:
  - action
  - what
- id: not-manager
  call: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  from: '0x1111111111111111111111111111111111111111'
  fn: createCounterfactualWallet(address,address[],address,bytes20,uint256,address,bytes,bytes)(address)
  args:
  - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - - '0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1'
  - '0x8107c6465785a37c57421f051130bd698c526a0c'
  - '0x2222222222222222222222222222222222222222'
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 0x
  - 0x
  reverts_with: 'WF: unauthorised wallet creation'
  says: an account that is not a manager cannot create a wallet
  for:
  - notes
- id: no-1271
  bytecode: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the owner is never asked another way
  for:
  - notes
- id: creations
  logs: '0x536384fcd25b576265b6775f383d5ac408ff9db7'
  topic: '0xacd43e061b8ee386537b57919358cfa44933c4e47ccd4b2e1916e54133cec748'
  from: 26391000
  to: 26391999
  count: 5
  says: five wallets were created here in blocks 26,391,000 to 26,391,999
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-536384fc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WalletFactory''s entry needs a manager, not the owner: createCounterfactualWallet deploys a wallet
    on a manager''s authorisation, and the owner''s own 65-byte signature is read only for the optional creation
    refund from the new wallet (WalletFactory.sol 101, 232-257). Utils.recoverSigner requires a non-zero recovery,
    so an owner whose account takes real code makes a creation with a refund revert; a creation without a refund
    works for a contract owner. The act the owner''s signature releases is the refund, so the row moves from entry-by-own-signature-only
    to own-signature-only-exit (PQ-16, INFORMATIONAL), confirmed from source; the sibling rotate-signer row is separate.
    Refuter agreed; no corrections. Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's own signature authorises the creation refund from the new wallet and Utils.recoverSigner requires a non-zero recovery, so an owner with real code reverts a creation with a refund; one without a refund works"
  claims: "a6899fed8a8460b91a8da8688ed90fca5c54fcb633be20b9c1f07c5fbcfa8d50"
related: []
---

## What happens

The factory creates a wallet on a manager's authorisation; the owner's own ECDSA signature authorises the creation refund paid from it. An owner whose account has real code cannot sign it, and a creation that carries its signature with a refund reverts; one with no owner signature pays no refund.

## Evidence

- The [verified source](https://etherscan.io/address/0x536384fcd25b576265b6775f383d5ac408ff9db7#code) recovers the owner from the refund signature and pays it only when the recovery is the owner.
- A [wallet creation](https://etherscan.io/tx/0xc38ed09d3d59590aa0042f25badc988b76b8cfaa1cafd02a50c3c0b2e378d153) with a refund succeeds today and reverts once the owner's account has real code.

## Reviewer notes

### Mechanism

createCounterfactualWallet (WalletFactory.sol lines 80-111) deploys a Proxy, checks the manager in validateAuthorisedCreation (lines 213-222: the caller or a recovered manager must be in the managers mapping, line 221), initialises the wallet, and only when _refundAmount is above zero and the owner signature is 65 bytes (line 101) calls validateAndRefund (lines 232-257). That hashes the wallet, amount and token (lines 241-244), recovers the owner with Utils.recoverSigner (line 245) and pays refundAddress from the new wallet when the recovered address is _owner (lines 246-255). Utils.recoverSigner (Utils.sol lines 41-59) calls ecrecover (line 56) and requires a non-zero answer (line 57), so under EIP-8151 a recovery that returns nothing for an owner with real code reverts the whole creation. Entry does not need the owner: a call at the block creates a wallet for an owner that is a contract with no owner signature and no refund.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the owner: the refund recovers with ecrecover only (Utils.sol lines 56-57), and no isValidSignature selector is in the code.
- Ruled out: the entry itself and the row's claim: a wallet is created for a manager, not the owner (line 221), and a call at the block creates one for a contract owner with no owner signature and no refund, so an account with real code can still enter; the owner's own-signature gate is the refund, which the card is about.
- Ruled out: a direct call that pays the refund: no function pays it without the owner's signature; the same function with no refund does not pay it (line 101).
- Ruled out: a rated finding (a signature checked later): the refund is checked and paid in the same call, so a failed check costs gas only.
- Ruled out: a gas amount fixed in the code: Utils.recoverSigner gives ecrecover all gas, and the replay of the creation under EIP-8151 alone succeeds.
- Ruled out: an EIP-7702 delegation at the owner: the replay with a delegation at the owner still succeeds, so only real code breaks it.
- Ruled out: a path closed for good: the manager that created the cited wallet is still a manager at the block, and five wallets were created here in blocks 26,391,000 to 26,391,999.
- Ruled out: the other address that runs this code: this address is in use on its own (the cited creation is this address's).
- Ruled out: the manager key that authorises creation: a manager with real code cannot sign either; that is the other issue on this address, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
