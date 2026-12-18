---
id: bridgeassist-8351de57-rotate-signer-before-migrating
format: 2
title: BridgeAssist stops releasing CREO if its relayer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the relayer's account takes real code; a manager can replace the relayer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  name: BridgeAssist
  code: verified
  code_url: https://etherscan.io/address/0x8351de5788022a96047f34918a97a9f871ed6e8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the relayer with setRelayers before the relayer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: contracts/BridgeAssist.sol
  line: 491
  has: return ECDSA.recover(data, signature);
  says: each relayer signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: contracts/BridgeAssist.sol
  lines:
  - 209
  - 210
  has: if (_verify(hashedData, signatures[i]) != relayers[i]) {
  says: fulfill reverts unless the recovered address is the stored relayer at that index
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: contracts/BridgeAssist.sol
  line: 218
  has: require(relayerConsensus >= relayerConsensusThreshold, 'Not enough relayers');
  says: fulfill needs at least the threshold of valid relayer signatures
  for:
  - evidence-1
  - what
- id: relayers
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: relayers(uint256)(address)
  is: '0x1F45B92A6225EadDCC5BacD9ae1F6D43110D7fE7'
  says: the stored relayer at index 0
  args:
  - '0'
  for:
  - what
- id: relayers-length
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: relayersLength()(uint256)
  is: '1'
  says: one relayer is stored at the block
  for:
  - what
- id: relayer-count
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: relayerConsensusThreshold()(uint256)
  is: '1'
  says: one relayer signature is enough
  for:
  - what
- id: symbol
  call: '0xe636f94a71ec52cc61ef21787ae351ad832347b7'
  fn: symbol()(string)
  is: CREO
  says: the bridged token is CREO
  for:
  - evidence-3
  - what
- id: token
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: TOKEN()(address)
  is: '0xe636f94a71eC52Cc61eF21787aE351AD832347B7'
  says: the bridge pays out this token
  for:
  - notes
- id: balance
  call: '0xe636f94a71ec52cc61ef21787ae351ad832347b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  is: '397574729669095000000000000'
  says: the bridge holds 397,574,729.67 CREO at the block
  for:
  - evidence-3
- id: setrelayers
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: contracts/BridgeAssist.sol
  lines:
  - 279
  - 294
  has: function setRelayers(address[] calldata relayers_, uint256 relayerConsensusThreshold_) external onlyRole(MANAGER_ROLE)
    {
  says: a manager replaces the relayer list and threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgr1
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xb0bb5da78cd0a231173ec42e02cb1059aa31b492'
  is: 'true'
  says: 0xb0bb...b492 holds MANAGER_ROLE at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: mgr2
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x0b895c53316a857ed7a82bdb31ecc8b3452825ee'
  is: 'true'
  says: 0x0b89...25ee holds MANAGER_ROLE at the block
  for:
  - evidence-2
- id: mgr1-code
  code: '0xb0bb5da78cd0a231173ec42e02cb1059aa31b492'
  is: empty
  says: the first manager is an account without code
  for:
  - notes
- id: rotate-call
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  data: '0x2aaf5ed5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb0bb5da78cd0a231173ec42e02cb1059aa31b492'
  is: 0x
  says: setRelayers called by the manager at the block succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-not-mgr
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x1F45B92A6225EadDCC5BacD9ae1F6D43110D7fE7'
  is: 'false'
  says: the relayer is not a manager
  for:
  - evidence-2
- id: withdraw
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: contracts/BridgeAssist.sol
  line: 358
  has: SafeERC20.safeTransfer(token, to, amount);
  says: withdraw sends any token to any address
  for:
  - evidence-3
- id: withdraw-role
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: contracts/BridgeAssist.sol
  line: 357
  has: ) external onlyRole(MANAGER_ROLE) {
  says: withdraw is for managers
  for:
  - evidence-3
- id: paused
  call: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - notes
- id: ecrecover
  source: '0x8351de5788022a96047f34918a97a9f871ed6e8b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin with no fixed gas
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
- who: r-8351de57, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): CREO BridgeAssist fulfill pays only on an ECDSA signature
    from the one stored relayer (threshold 1); a live manager can setRelayers (simulated, passes). Checked in the
    same call that pays, so not PQ-15. Holds about 397.6 million unpriced CREO; whose not established. The refuter
    agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "e0acb8208629fbd1a81aa70ebd0e1ec44b6d58463392d27f1964b85fec255267"
related: []
---

## What happens

This bridge pays out CREO on another chain's transfer only with an ECDSA signature from its one stored relayer. If that relayer's account takes real code, payouts stop until a manager replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [fulfill](https://etherscan.io/address/0x8351de5788022a96047f34918a97a9f871ed6e8b#code) recovers each signature with ECDSA and reverts unless it matches the stored relayer.
- Two [manager](https://etherscan.io/address/0xb0bb5da78cd0a231173ec42e02cb1059aa31b492) accounts can call setRelayers to replace the relayer list and threshold.
- The [contract](https://etherscan.io/address/0x8351de5788022a96047f34918a97a9f871ed6e8b#code) holds 397,574,729 CREO; a manager can also move tokens out with withdraw.

## Reviewer notes

### Mechanism

fulfill (lines 190-241) requires one signature slot per stored relayer, recovers each non-empty signature through _verify, which calls OpenZeppelin ECDSA.recover (line 491, plain ecrecover, all gas forwarded), and reverts unless the recovered address equals relayers[i]; it then requires at least relayerConsensusThreshold valid signatures and pays the user in TOKEN. At the block the list holds one relayer, 0x1f45...7fe7 (an account with no code and nonce 0, so it signs off chain), the threshold is 1, the contract is not paused and TOKEN is CREO. setRelayers (line 279, MANAGER_ROLE) replaces the list and threshold; 0xb0bb...b492 and 0x0b89...25ee hold both MANAGER_ROLE and DEFAULT_ADMIN_ROLE at the block, both accounts without code, and an eth_call of setRelayers from 0xb0bb...b492 at the block succeeds. A manager that itself moves to real code still calls setRelayers directly, since the role is checked on msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a relayer with code: fulfill and _verify have none (lines 204-216, 486-492).
- Ruled out: a gas amount fixed in the code: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 152), so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked after others relied on it: the user's irreversible step (send on the other chain) comes before the relayer signs, and a relayer signature is checked in the same fulfill call that pays; a replaced relayer can sign again.
- Ruled out: the relayer as a manager: the relayer does not hold MANAGER_ROLE and setRelayers called from it reverts with the missing-role message.
- Ruled out: a closed path: paused() is false, seven chains are supported and the relayer is set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
