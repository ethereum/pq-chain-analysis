---
id: dhptswap-881d9ffe-rotate-signer-before-migrating
format: 2
title: DHPTSwap oracle signatures stop working if the oracle takes real code
status: confirmed
severity: INFORMATIONAL
justification: The oracle's signatures stop if its account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  name: DHPTSwap
  code: verified
  code_url: https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new oracle key with setOracle before the oracle account takes real code; keep oracle trades off until
  then.
evidence_level: source
checks:
- id: oracle-var
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 743
  has: address public oracle;
  says: the oracle key is a storage variable in the contract
  for:
  - evidence-1
  - what
- id: sig1
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 1115
  has: if (ECDSA.recover(ethHash, signature) == oracle) {
  says: the buy and sell helpers accept only a signature that recovers to the stored oracle key
  for:
  - evidence-1
  - justification
  - what
- id: sig2
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 1130
  has: if (ECDSA.recover(ethHash, signature) == oracle) {
  says: the swap helper accepts only a signature that recovers to the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-buy
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 946
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature),
    "signature invalid");
  says: oracleBuyDHPT requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-sell
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 986
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature),
    "signature invalid");
  says: oracleSellDHPT requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-from
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 1021
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, susdAmount, signature), "signature
    invalid");
  says: oracleBuyDHPTFrom requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-swap
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 1066
  has: require(_isOracleSwapSigValid(msg.sender, blockNumber, poolAddressA, poolPriceA, poolAmountA, poolAddressB,
    poolPriceB, signature), "signature invalid");
  says: oracleSwapDHPT requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 700
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover takes the signer from the ecrecover precompile
  for:
  - justification
  - what
- id: signer-zero
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 701
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery result makes the signature check revert
  for:
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
  for:
  - justification
  - what
- id: setoracle
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  lines:
  - 1207
  - 1212
  has: function setOracle(address _oracle)
  says: setOracle, onlyOwner, replaces the stored oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enable
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  lines:
  - 1247
  - 1255
  has: function enableBuySell(bool _enableBuy, bool _enableSell, bool _enableOracleBuy, bool _enableOracleSell)
  says: enableBuySell, onlyOwner, sets the oracle buy and sell switches
  for:
  - action
  - what
- id: onlyowner
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 608
  has: 'require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner accepts calls only from the stored owner
  for:
  - evidence-2
- id: oracle-disabled
  source: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  file: DHPTSwap.sol
  line: 1102
  has: require(enableOracle, "oracle disabled");
  says: each oracle trade function reverts while its switch is off
  for:
  - notes
- id: oracle
  call: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  fn: oracle()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored oracle key is unset at the block
  for:
  - action
  - evidence-3
  - what
- id: buy-off
  call: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  fn: enableOracleBuy()(bool)
  is: false
  says: oracle buying is switched off at the block
  for:
  - action
  - evidence-3
  - what
- id: sell-off
  call: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  fn: enableOracleSell()(bool)
  is: false
  says: oracle selling is switched off at the block
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  fn: owner()(address)
  is: '0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5'
  says: the owner that can call setOracle and enableBuySell
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5'
  min: 100
  says: the owner account is live and can send transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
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
- who: r-881d9ffe, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DHPTSwap 0x881d9ffe: four oracle trade functions (DHPTSwap.sol lines 938-1135) require ECDSA.recover
    == stored oracle (lines 1115, 1130); the oracle path is dormant at the block (oracle zero, both switches false)
    but the owner 0x4f9dfef2 is a codeless EOA (nonce 719) and setOracle/enableBuySell are onlyOwner. PQ-17 INFORMATIONAL
    dormant notice (candidate, source): no ERC-1271 path. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the four oracle trade functions require ECDSA.recover == stored oracle; oracle is zero and both switches off at the block; the owner is a codeless EOA with nonce 719 and setOracle/enableBuySell are onlyOwner; no ERC-1271 selectors; checks all re-ran green at block 26,438,999. Dormant PQ-17 INFORMATIONAL notice."
  claims: "6063015f885c47268257aaee37ee8979790ab9f4017da0f993574f3d1e118dbb"
related: []
---

## What happens

DHPTSwap's oracle trades accept a price signed by the oracle key stored in the contract. The oracle key is unset and both oracle switches are off; the owner can set a key and enable them. If the oracle account takes real code its signatures stop recovering; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code) recovers each oracle price signature with ECDSA and accepts only the stored oracle key.
- [setOracle](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#code) lets the owner, an account without code that sends transactions, set a new oracle key.
- The [oracle key](https://etherscan.io/address/0x881d9ffe32d21e1f73ec1e8b62c9e61c1a3e07d9#readContract) is unset and both oracle switches read false.

## Reviewer notes

### Mechanism

Four public functions (oracleBuyDHPT l.938-975, oracleSellDHPT l.977-1014, oracleBuyDHPTFrom l.1017-1055, oracleSwapDHPT l.1057-1095) first call _requireOracle (l.1097-1105: the enableOracleBuy or enableOracleSell flag, and blockNumber within oracleBlockBias of the current block) and then require _isOracleSigValid (l.1107-1120) or _isOracleSwapSigValid (l.1122-1135). Each helper builds keccak256(abi.encodePacked(...)), wraps it with ECDSA.toEthSignedMessageHash, calls ECDSA.recover (l.662-705; ecrecover at l.700, require(signer != address(0)) at l.701) and returns true only when the recovered address equals the storage variable oracle (l.743). Nothing asks the recovered account for ERC-1271. setOracle (l.1207-1212, onlyOwner) writes oracle; enableBuySell (l.1247-1255, onlyOwner) writes enableOracleBuy and enableOracleSell. At block 26,438,999 oracle() is the zero address, enableOracleBuy() and enableOracleSell() are false, and owner() is 0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5, an account without code with nonce 719, so the signed path is dormant but the owner can set a key and enable it. Under EIP-8151 ecrecover returns empty output for an account with real code that is not an EIP-7702 delegation; signer becomes address(0) and line 701 reverts, so oracle trades revert for every signature until the owner sets a new oracle key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the oracle account: _isOracleSigValid and _isOracleSwapSigValid only compare ECDSA.recover with oracle (l.1115, l.1130), and the runtime code holds no ERC-1271 selector.
- Ruled out: a closed path: the oracle key is unset and both oracle switches are false at the block, but setOracle and enableBuySell are onlyOwner and owner() is 0x4f9dfef24e6c5109a7869981f3ffdd865c8546a5, an account without code with nonce 719, so the owner can open it again.
- Ruled out: a signature checked later after another party relied on it: each oracle signature is checked in the same call that uses it (l.946, l.986, l.1021, l.1066), not after an earlier step.
- Ruled out: a signed shortcut for the user: the recovered address is the contract's stored oracle key, not the caller or a named user (l.1115, l.1130).
- Ruled out: a fixed gas amount on the way to ecrecover: the source calls the ecrecover builtin directly (l.700), which forwards all remaining gas; no gas-limited call appears.
- Ruled out: a break on activation day: the dossier lists no replays or recoveries for this address, and the code has no fixed gas on the recovery; the failure starts only when the oracle account takes real code.
- Ruled out: this address as an implementation or retired copy: it is a standalone contract, not a proxy, with its own owner and switches set; the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
