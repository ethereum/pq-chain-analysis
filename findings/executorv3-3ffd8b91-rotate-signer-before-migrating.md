---
id: executorv3-3ffd8b91-rotate-signer-before-migrating
format: 2
title: Executor refuses signed calls once its signer's account has real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code; the admin can install a new signer key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  name: ExecutorV3
  label: 'deployed by PepeTeam Bridge: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x3ffd8b918917727c6f226f4eb88e33e452802294#code
  copies: 2
  family: b1d8568d7ed6fec303f943ae7b4a1fc2
  upgradeable: 'no'
  admin: '0x34a9ad9c590899a5377024b418ee1a9afc32888a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before moving the signer's account to real code; the same account is
  the admin and can do it.
evidence_level: source
checks:
- id: sigcheck
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/Executorv3.sol
  lines:
  - 68
  - 76
  has: == protocolSigner
  says: execute requires the recovered address to equal the stored protocolSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/ECDSA.sol
  line: 30
  has: address signer = ecrecover(hash_, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
- id: zero
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/ECDSA.sol
  line: 31
  has: require(signer != address(0), "invalide signature");
  says: a recovery that returns nothing is refused
  for:
  - justification
  - what
- id: exec-call
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/Executorv3.sol
  line: 79
  has: (bool success_, bytes memory data_) = contract_.call(callData_);
  says: execute calls the contract and data it is given
  for:
  - what
- id: rotate
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/Executorv3.sol
  lines:
  - 36
  - 40
  has: function updateSigner(address signer_) external whenInitialized onlyAdmin
  says: updateSigner replaces the signer and only the admin can call it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyadmin
  source: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  file: contracts/Adminable.sol
  lines:
  - 9
  - 12
  has: require(admin == msg.sender, "only admin");
  says: the onlyAdmin modifier requires the caller to be the stored admin
  for:
  - evidence-3
- id: admin
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: admin()(address)
  is: '0x34a9ad9c590899a5377024b418ee1a9afc32888a'
  says: the admin at the block, the only caller updateSigner accepts
  for:
  - action
  - evidence-3
  - what
- id: signer
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: protocolSigner()(address)
  is: '0x34a9ad9c590899a5377024b418ee1a9afc32888a'
  says: the stored signer at the block is the same account as the admin
  for:
  - action
  - evidence-3
  - what
- id: signer-plain
  code: '0x34a9ad9c590899a5377024b418ee1a9afc32888a'
  is: empty
  says: the signer's account holds no code, so ecrecover answers for it today
  for:
  - evidence-3
  - justification
  - what
- id: signer-live
  nonce: '0x34a9ad9c590899a5377024b418ee1a9afc32888a'
  min: 1
  says: the signer's key has sent transactions, so it is a live account
  for:
  - action
- id: init
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: init(address,uint16,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '0x0000000000000000000000000000000000000002'
  reverts_with: already initialized
  says: the contract is initialized at this address
  for:
  - evidence-2
  - what
- id: unpaused
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: isPaused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-2
  - what
- id: open
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: execute(uint16,uint16,uint256,string,address,bytes,bytes)()
  args:
  - 1
  - 2
  - 12345
  - '0xabcdef'
  - '0x0000000000000000000000000000000000000001'
  - 0x
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: only protocol signer
  says: the guards pass and the call reaches the signer comparison
  for:
  - evidence-2
- id: notadmin
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: updateSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: only admin
  says: no caller but the admin can replace the signer
  for:
  - action
  - justification
- id: no-1271
  bytecode: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 check, so the signer's account is never asked
  for:
  - evidence-1
  - what
- id: proxy-impl
  storage: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  says: a proxy names this address as the code it runs
  for:
  - notes
- id: proxy-signer
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: protocolSigner()(address)
  is: '0xd5ba9d817b496c0f861d464d96a1ec3b8aadb858'
  says: the proxy's own stored signer is a different account
  for:
  - notes
- id: proxy-admin
  call: '0xa106a0e6bdd7aad579c55b7a64956fe274d649db'
  fn: admin()(address)
  is: '0xcdefa74324e542769541420a7e9212c497bf87be'
  says: the proxy's own admin is a different account
  for:
  - notes
- id: no-exec-logs
  logs: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  topic: '0xa2e22aeb474878038530f20deaf857c5b8b91de5d1deb38da7f4014f1984ca5a'
  from: 26436999
  to: 26438999
  count: 0
  says: no execution event at this address in the last 2,000 blocks
  for:
  - notes
- id: admin-rotate
  call: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  fn: updateSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x34a9ad9c590899a5377024b418ee1a9afc32888a'
  is: 0x
  says: the admin's call to updateSigner goes through at the block
  for:
  - action
  - justification
- id: no-1271-legacy
  bytecode: '0x3ffd8b918917727c6f226f4eb88e33e452802294'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector either
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3ffd8b92, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL: this ExecutorV3 is initialized on its own (not only behind its proxy): the
    recovered signer is compared with its stored protocolSigner 0x34a9ad9c590899a5377024b418ee1a9afc32888a, and
    updateSigner is the only replacement, admin-only, and the admin''s call goes through at the block. The signer
    and the admin are the same plain key (no code, nonce 5), so the rotation is in that key holder''s hands. The
    signed path is open at the block: the instance is initialized, unpaused, chainId 2, and a dummy-signature call
    reaches the ''only protocol signer'' check, so this is a live instance. The proxy 0xa106a0e6 runs the same code
    as its own instance with a different admin and signer, and its sender-gas question belongs to that address,
    not this card. The refuter agreed with no objection and re-read the slot, the setter, both keys and the open
    path itself.'
- who: "reader-63"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recovered signer is compared with the stored protocolSigner, updateSigner is admin-only and the admin's call goes through, and the instance is initialized on its own with the check reachable."
  claims: "5e89503b55bc9adb2f653cfb469d80c6de5ba8ca97badab97b9162093079803f"
related: []
---

## What happens

This executor calls any contract when the signature recovers to its stored signer, a plain key that is also the admin. If that account takes real code, the signature no longer recovers and every signed call is refused until the admin replaces the signer. It is initialized and not paused.

## Evidence

- [The verified source](https://etherscan.io/address/0x3ffd8b918917727c6f226f4eb88e33e452802294#code) recovers the signature with ecrecover and requires the result to equal the stored signer.
- A call with any other signature reverts "only protocol signer" at the block, so the contract is initialized, unpaused and its signed path is open ([read](https://etherscan.io/address/0x3ffd8b918917727c6f226f4eb88e33e452802294#readContract)).
- [updateSigner](https://etherscan.io/address/0x3ffd8b918917727c6f226f4eb88e33e452802294#writeContract) replaces the signer and only the admin can call it; the admin and the signer are the same account, with no code.

## Reviewer notes

### Mechanism

init (Executorv3.sol lines 22-34) sets admin, pauser, chainId and protocolSigner, and it has run here. execute (lines 42-94) builds the signed data from the two chain ids, the nonce, the tx hash, the target and the calldata, refuses a data hash it has already recorded, recovers the signer with ECDSA.recover (ECDSA.sol lines 5-33: a 65-byte signature, low s, v 27 or 28, then ecrecover, and a revert when the recovered address is zero) and requires the result to equal the stored protocolSigner (lines 68-76). It then records hashes[data] and calls contract_ with callData_ (line 79). updateSigner (lines 36-40) writes protocolSigner and is whenInitialized onlyAdmin; the onlyAdmin modifier is admin == msg.sender (Adminable.sol lines 9-12). At the block admin() and protocolSigner() are both 0x34A9Ad9c590899A5377024b418EE1a9AFc32888A, an account with no code and nonce 5, isPaused() is false and chainId() is 2. Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer that takes real code makes execute revert at ECDSA.recover's zero check until updateSigner installs another key. A call with a dummy signature reverts "only protocol signer", so every guard before the comparison passes.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a proxy: the tool read empty EIP-1967, EIP-1822, beacon and ZeppelinOS slots, no DELEGATECALL opcode and no upgrade selector; this address runs the ExecutorV3 source itself and is initialized in its own storage.
- Ruled out: The signer is not fixed in code or an immutable: it is a storage variable written by updateSigner, which only the admin can call (source lines 36-40 and 9-12 of Adminable.sol).
- Ruled out: No ERC-1271 path: the runtime code holds neither the final nor the legacy isValidSignature selector, so a signer whose account has code is never asked through its own interface.
- Ruled out: The path is not closed: the contract is initialized, unpaused, its signer is set, chainId is 2, and a call with a dummy signature reaches the signer comparison (reverts "only protocol signer", not "not initialized", "paused" or "uncompatible chain").
- Ruled out: The admin is the same live plain key as the signer (no code, nonce 5), so the rotation is in that key holder's hands.
- Ruled out: A proxy at 0xa106a0e6bdd7aad579c55b7a64956fe274d649db names this address in its EIP-1967 slot and runs it with its own admin and signer; it is a separate instance, and a sender's gas limit there is another address's issue, not this card's.
- Ruled out: No log of this address in the 2,000 blocks before the block, and none in five earlier 2,000-block windows I read; the card makes no claim about how much it is used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
