---
id: paypangeaaccount-0cd51906-signed-shortcut-lost
format: 2
title: Wallet owner loses signed operations by moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  name: PayPangeaAccount
  code: verified
  code_url: https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code
  proxy_of: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  copies: 6
  family: dc1e7a4c7ff58d29a392b54da28cb6b0
  upgradeable: 'yes'
  admin: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade the wallet to ask its owner through ERC-1271 before the owner's account takes real code, or call
  it directly.
evidence_level: source
checks:
- id: validate
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  line: 108
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation passes validation only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: exec
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  line: 101
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch run for the entry point or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: execfn
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  lines:
  - 58
  - 60
  has: function execute(address dest, uint256 value, bytes calldata func) external { _requireFromEntryPointOrOwner();
    _call(dest, value, func);
  says: execute makes any call from the wallet once the caller check passes
  for:
  - what
- id: authupgrade
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  lines:
  - 145
  - 148
  has: function _authorizeUpgrade(address newImplementation) internal view override { (newImplementation); _onlyOwner();
  says: an upgrade is authorised by the owner check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: the owner check accepts a direct call from the owner or a call by the wallet itself
  for:
  - action
  - evidence-2
  - what
- id: upgrade
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: UUPSUpgradeable.sol
  lines:
  - 86
  - 88
  has: _authorizeUpgrade(newImplementation); _upgradeToAndCallUUPS(newImplementation, data);
  says: upgradeToAndCall installs new logic after the owner check
  for:
  - action
- id: setowner
  source: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  file: SimpleAccount.sol
  line: 95
  has: owner = anOwner;
  says: the owner is written only in _initialize
  for:
  - notes
- id: initialized
  storage: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized, so initialize cannot set another owner
  for:
  - notes
- id: owner
  call: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  fn: owner()(address)
  is: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  says: the wallet's owner at the block
  for:
  - evidence-2
  - what
  - whose
- id: ownercode
  code: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0xd770d4aec280b140741ee2e10bc5125da9bddc37'
  is: 0
  says: the owner has sent no transaction of its own
  for:
  - notes
- id: impl
  storage: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  says: the proxy runs the PayPangeaAccount implementation
  for:
  - notes
- id: no1271
  selector: '0xa472876833d58ae7b14929ee11607d42e667ace2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-1
  - what
- id: ep
  call: '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the wallet trusts the ERC-4337 v0.7 entry point
  for:
  - notes
- id: epnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  - 0
  is: 1
  says: one signed operation of this wallet has run through the entry point
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  is: 0
  says: the wallet holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea'
  is: 1
  says: the wallet holds 1 base unit of USDC
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  call: "0x0cd51906e6eaf59ccbd115c93170b4442b98a7ea"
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
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0cd51906, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A PayPangea account (SimpleAccount-based) whose owner 0xd770…dc37, an account without code, signs
    ERC-4337 operations by ECDSA with no ERC-1271 path. Moved from signer-upgrade-only (was LOW) to signed-shortcut-lost,
    INFORMATIONAL PQ-19: the owner can still call execute, withdrawDepositTo and upgradeToAndCall directly. Holds
    no ETH and 1 base unit of USDC. Same code as the other PayPangea rows; it keeps its own card. The refuter agreed.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (SimpleAccount.sol:108) needs ECDSA to recover the code-less owner, and execute/executeBatch (101) and _authorizeUpgrade (49, 145-148) accept the owner's direct call"
  claims: "4a231416fd8982bde0b9ea86ad03d3a53aff457763437cd063903fc174230c0d"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "412595b2149887fff7ce6381a824f3c2916dd62692230b11b19739340d4ccd8a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "ae39579b282cba7c0b1896accf722052b45b958848755f5635a4a4b0893dcca7"
related: []
---

## What happens

This wallet runs a signed operation only when ECDSA recovers its stored owner, and also takes the owner's direct calls. An owner whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) accepts an operation only if ECDSA recovers the stored owner; the code has no ERC-1271 check.
- [execute and the upgrade](https://etherscan.io/address/0xa472876833d58ae7b14929ee11607d42e667ace2#code) also accept a direct call from the owner, an account without code at the block.

## Reviewer notes

### Mechanism

The proxy delegates to PayPangeaAccount, which is the ERC-4337 SimpleAccount sample unchanged. validateUserOp (BaseAccount, called only by the entry point 0x0000000071727de22e5e9d8baf0edac6f37da032) calls _validateSignature, which compares the stored owner with ECDSA.recover of the eth-signed userOpHash (SimpleAccount line 108); ECDSA.recover calls ecrecover and reverts when it returns zero, so under EIP-8151 an owner with real code fails validation. The owner is written only in _initialize (line 95), behind the initializer, and the proxy is initialized (version slot 1); no function sets a new owner, but upgradeToAndCall (UUPS) lets the owner install new logic. execute and executeBatch accept msg.sender == entry point or owner (line 101); withdrawDepositTo and _authorizeUpgrade accept the owner or the account itself (line 49). So an owner whose account takes real code still acts through direct calls from its own code, and can upgrade to logic with ERC-1271 or another key: it loses only the signed, relayed path. The owner signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: the old root issue (a key only an upgrade can replace): the owner keeps every act by a direct call (execute, executeBatch, withdrawDepositTo, upgradeToAndCall), so the signed path is a shortcut, not the only way.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature(bytes32,bytes) is absent from the implementation's code and _validateSignature asks only ECDSA.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses Solidity's ecrecover, which forwards the available gas; the scanner found no gas constant and the dossier holds no replays.
- Ruled out: an unused address: the owner is set (0xd770...dc37, an account without code and with nonce 0 at the block), the proxy is initialized, and its entry-point nonce is 1, so one signed operation has run; no call in the 90 days to the block (dossier).
- Ruled out: what it holds: no ETH and 1 base unit of USDC (0.000001 USDC) at the block.
- Ruled out: the deployer label (Pimlico bundler 37) names the bundler that sent the deployment, not the owner; the five copies of this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
