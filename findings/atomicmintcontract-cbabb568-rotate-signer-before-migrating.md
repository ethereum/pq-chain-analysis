---
id: atomicmintcontract-cbabb568-rotate-signer-before-migrating
format: 2
title: uBTC bridge executors must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless executors move to real code; they can sign in a new executor set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  name: AtomicMintContract
  code: verified
  code_url: https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code
  proxy_of: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  copies: 1
  upgradeable: 'yes'
  admin: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace any executor key with updateExecutors at least 1.5 days before moving that executor's account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/Permissions.sol
  line: 300
  has: require(signer == ecrecover(digest, v, r, s), "Invalid signature");
  says: each executor's signature is recovered with ecrecover and must match the executor named
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/Permissions.sol
  line: 265
  has: require(executors.length >= $._exeThresholdForIndex[exeIndex], "Does not meet threshold");
  says: at least the threshold of executors must sign
  for:
  - evidence-1
  - what
- id: member
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/Permissions.sol
  line: 290
  has: require(isExecutor, "Non-executor");
  says: each signer must be in the stored executor set
  for:
  - evidence-1
  - what
- id: execmint
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/mint/AtomicMintContract.sol
  lines:
  - 73
  - 84
  has: MintableERC20(tokenAddr).mint(recipient, amount);
  says: executeMint checks the executors' signatures and then mints
  for:
  - what
- id: executors
  call: '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  fn: getActiveExecutors()(address[],uint256,uint256,uint256)
  is:
  - - '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
    - '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
    - '0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2'
  - 2
  - 1
  - 0
  says: three executors, threshold two, at index 0
  for:
  - evidence-1
  - what
- id: exe1
  code: '0xf860b08ca3ee77c6c9ef5a08aa7636aa37963153'
  is: empty
  says: executor 1 has no code
  for:
  - notes
- id: exe2
  code: '0x8f3c6735152074e4ce2b31bba8b48f128998d76d'
  is: empty
  says: executor 2 has no code
  for:
  - notes
- id: exe3
  code: '0xc7f261b3660ce3d052f27a55f8c81dc67d841ed2'
  is: empty
  says: executor 3 has no code
  for:
  - notes
- id: rotate
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/Permissions.sol
  lines:
  - 180
  - 212
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set signed by the current executors
  for:
  - action
  - evidence-2
  - justification
- id: delay
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/Permissions.sol
  line: 187
  has: require(activeSince > block.timestamp + 36 hours
  says: a new set takes effect no sooner than 36 hours later
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/mint/AtomicMintContract.sol
  line: 27
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: the admin can upgrade the code
  for:
  - admin
  - evidence-2
- id: admin
  call: '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  fn: getAdmin()(address)
  is: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  says: the admin at the block
  for:
  - admin
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0x000039ddcf1f63cf3555e62a8d32a11bd1e7e1e1'
  is: 237
  says: the admin has sent transactions
  for:
  - what
- id: tokens
  call: '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  fn: getSupportedTokens()(address[],uint8[],uint8[])
  is:
  - []
  - []
  - []
  says: no token is registered at the block
  for:
  - what
- id: tokenreq
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/ReqHelpers.sol
  line: 168
  has: require(tokenAddr != address(0), "Invalid tokenIndex");
  says: a request for an unregistered token reverts
  for:
  - what
- id: addtoken
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/mint/AtomicMintContract.sol
  line: 29
  has: function addToken(uint8 tokenIndex, address tokenAddr) external onlyAdmin {
  says: the admin can register a token
  for:
  - what
- id: impl
  storage: '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000018bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  says: the proxy runs the implementation 0x18bc68fc
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: ubtc-supply
  call: '0x160025ea66a26eca9ea4042b22f618381fcb86cb'
  fn: totalSupply()(uint256)
  is: 0
  says: the token 0x160025ea has no supply
  for:
  - notes
- id: ubtc-minter
  call: '0x160025ea66a26eca9ea4042b22f618381fcb86cb'
  fn: minter()(address)
  is: '0xcbabb5687a96bd5b5dd99243c47fc1b65ac5675a'
  says: the token 0x160025ea's minter is this proxy
  for:
  - notes
- id: setter
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/Permissions.sol
  lines:
  - 180
  - 196
  has: _checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);
  says: updateExecutors installs a new executor set only when the current executors' signatures pass
  for:
  - notes
- id: open-submit
  source: '0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773'
  file: contracts/mint/AtomicMintContract.sol
  lines:
  - 68
  - 68
  has: function executeMint(bytes32 reqId, bytes32[] memory r, bytes32[] memory yParityAndS, address[] memory executors, uint256 exeIndex) external {
  says: executeMint has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cbabb568, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: uBTC bridge proxy mints and burns only on 2-of-3 executor ECDSA signatures; executors
    can rotate with updateExecutors after a delay and the live admin can upgrade; dormant with no token registered;
    INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executor ECDSA checks (Permissions.sol 265, 290, 300), updateExecutors rotation with a 1.5-5 day delay (187-188), the 2-of-3 codeless set and no registered token all hold at the block."
  claims: "7226f2f768551e945a8a86d3df4970648d017c629ef5796d1ad46b0001ca1d6f"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint has no caller check (line 68); only executor-signed updateExecutors or the admin's upgrade replaces the set; the card states the path is dormant until a token is registered"
  claims: "d819ddcec2342f100223d09ac9e62d1954c8055013ce011b5528087fd464edb7"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint takes any caller (open-submit, AtomicMintContract.sol:68) and only executor-signed updateExecutors (Permissions.sol:180, active 36h-5d later) or an admin upgrade replaces the set; three executors, threshold 2, none with code at the block."
  claims: "d819ddcec2342f100223d09ac9e62d1954c8055013ce011b5528087fd464edb7"
related: []
---

## What happens

This bridge mints when two of its three executors sign; anyone sends executeMint, once the admin registers a token. An executor account with real code cannot vouch there, as its code does not run in that call. Only executor signatures or an admin upgrade replace the set, so users' mints stop.

## Evidence

- [The verified code](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) recovers each executor's signature with ECDSA and needs the threshold, two at the block.
- [updateExecutors](https://etherscan.io/address/0x18bc68fc6037bf46c197f4ea44e0c0fb5177e773#code) installs a set signed by the current executors, active 1.5 to 5 days later; the admin can also upgrade.

## Reviewer notes

### Mechanism

The proxy runs AtomicMintContract (its EIP-1967 slot names 0x18bc68fc). executeMint and executeBurn (AtomicMintContract.sol lines 68-90, 132-146) call _checkMultiSignatures (Permissions.sol 245-261): __checkExecutorsForIndex requires at least the threshold of distinct listed executors of the active index (lines 263-292), and __checkSignature requires signer == ecrecover(digest, v, r, s) for each (line 300). The active set at the block is index 0: three executors, threshold 2, all without code. updateExecutors (lines 180-212) installs a new set signed by the current threshold, effective 36 hours to 5 days later. _authorizeUpgrade is onlyAdmin (line 27); the admin has sent 237 transactions. Execution reads the token from the request's index and reverts when none is registered (ReqHelpers.sol line 168); getSupportedTokens is empty at the block, and addToken is onlyAdmin. Amended text: executeMint takes any caller (open-submit); the executor's code never runs there to vouch, and only executor-signed updateExecutors (setter) or an admin upgrade replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for executors with code: __checkSignature has none (Permissions.sol lines 294-301).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (line 300).
- Ruled out: unused implementation: this address is the initialized proxy (admin and executors set); the implementation 0x18bc68fc is its code.
- Ruled out: the proxy's own verified bundle carries a ReqHelpers with chain 0x0d and channel 'pumpBTC Bridge'; the code that runs is the implementation's (chain 0x00, 'uBTC Bridge').
- Ruled out: the token 0x160025ea66a26eca9ea4042b22f618381fcb86cb names this proxy as minter but has zero supply and is not registered; the proxy holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
