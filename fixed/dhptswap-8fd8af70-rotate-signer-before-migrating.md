---
id: dhptswap-8fd8af70-rotate-signer-before-migrating
format: 2
title: 'DHPTSwap: no oracle set; replace a later key before that account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized and dormant; once set up, an oracle key whose account takes real code is refused until
  replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  name: DHPTSwap
  code: verified
  code_url: https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call initialize, then replace the oracle key with setOracle before the oracle account takes real code.
evidence_level: source
checks:
- id: code
  code: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  is: contract
  bytes: 19262
  says: the address holds the 19,262-byte DHPTSwap code
  for:
  - notes
- id: eip1967
  storage: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is zero: this address is not a proxy'
  for:
  - notes
- id: no-upgrade
  selector: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - notes
- id: slot0
  storage: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  slot: 0
  is: 0
  says: 'the Initializable flag word at slot 0 is zero: initialize has never run'
  for:
  - evidence-2
  - what
- id: init-flag
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 356
  has: bool private initialized;
  says: Initializable keeps its initialized flag in storage
  for:
  - what
- id: init-open
  call: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  fn: initialize(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  from: '0x0000000000000000000000000000000000000009'
  is: []
  says: 'initialize succeeds from an arbitrary caller at the block: the initializer is open'
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: init-fn
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 831
  has: function initialize(IAddressResolver _addressResolver, address _factory, address _oracle) public initializer
    {
  says: initialize is public and guarded only by the initializer modifier
  for:
  - action
  - evidence-2
  - what
- id: init-set
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  lines:
  - 831
  - 843
  has: oracle = _oracle;
  says: initialize writes the stored oracle key from its argument
  for:
  - action
- id: init-owner
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  lines:
  - 624
  - 631
  has: _owner = msgSender;
  says: the ownable initializer sets the caller as the owner
  for:
  - action
  - what
- id: owner-zero
  call: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() is the zero address at the block
  for:
  - evidence-3
  - justification
  - what
- id: oracle-zero
  call: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  fn: oracle()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: oracle() is the zero address at the block
  for:
  - evidence-3
  - justification
  - what
- id: buy-off
  call: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  fn: enableOracleBuy()(bool)
  is: false
  says: oracle buying is switched off at the block
  for:
  - evidence-3
  - what
- id: sell-off
  call: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  fn: enableOracleSell()(bool)
  is: false
  says: oracle selling is switched off at the block
  for:
  - evidence-3
  - what
- id: oracle-var
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 780
  has: address public oracle;
  says: the oracle key is a storage variable in the contract
  for:
  - what
- id: entry-buy
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 983
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature),
    "signature invalid");
  says: oracleBuyDHPT requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-sell
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 1023
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, stableCoinAmount, signature),
    "signature invalid");
  says: oracleSellDHPT requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-from
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 1058
  has: require(_isOracleSigValid(msg.sender, blockNumber, poolAddress, poolPrice, susdAmount, signature), "signature
    invalid");
  says: oracleBuyDHPTFrom requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: entry-swap
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 1103
  has: require(_isOracleSwapSigValid(msg.sender, blockNumber, poolAddressA, poolPriceA, poolAmountA, poolAddressB,
    poolPriceB, signature), "signature invalid");
  says: oracleSwapDHPT requires a signature from the stored oracle key
  for:
  - evidence-1
  - what
- id: sig-buy
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 1152
  has: if (ECDSA.recover(ethHash, signature) == oracle) {
  says: the buy and sell signature helper accepts only a signature that recovers to the stored oracle key
  for:
  - evidence-1
  - justification
  - what
- id: sig-swap
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 1167
  has: if (ECDSA.recover(ethHash, signature) == oracle) {
  says: the swap signature helper accepts only a signature that recovers to the stored oracle key
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 737
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover takes the signer from the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer-zero
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 738
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery result makes the signature check revert
  for:
  - justification
  - what
- id: setoracle
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  lines:
  - 1244
  - 1249
  has: function setOracle(address _oracle)
  says: setOracle, onlyOwner, replaces the stored oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  line: 645
  has: 'require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner accepts calls only from the stored owner
  for:
  - action
  - evidence-2
  - what
- id: enable-switches
  source: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  file: DHPTSwap.sol
  lines:
  - 1284
  - 1292
  has: function enableBuySell(bool _enableBuy, bool _enableSell, bool _enableOracleBuy, bool _enableOracleSell)
  says: enableBuySell, onlyOwner, sets the oracle buy and sell switches
  for:
  - notes
- id: no-1271
  bytecode: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned EIP text returns empty output for an account with real code, except an EIP-7702 delegation
  for:
  - justification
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
- who: r-8fd8af70, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DHPTSwap 0x8fd8af70: four oracle trade functions (DHPTSwap.sol lines 975-1172) require ECDSA.recover
    == stored oracle; setOracle is onlyOwner; at the block the contract is uninitialized (slot 0 zero, owner and
    oracle zero, both oracle switches off) and initialize succeeds from any caller; the code has no upgrade selector
    and the EIP-1967 slot is zero (standalone, not a proxy; no proxy or copy on record). PQ-17 INFORMATIONAL dormant
    notice (candidate, source); no ERC-1271 path. Refuter agreed; card check accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the four oracle trade functions recover with ECDSA and compare with the stored oracle; setOracle is onlyOwner; at the block the contract is uninitialized (slot 0 zero, owner and oracle zero, switches off) and initialize succeeds from any caller; no ERC-1271 selectors; checks all re-ran green at block 26,438,999. Dormant PQ-17 INFORMATIONAL notice."
  claims: "99027c3895340f4353e1681b8b12edca2f0d6586ec3f2d7805a754ff3df962ae"
related: []
---

## What happens

DHPTSwap oracle trades accept ECDSA signatures from a stored oracle key the owner can replace. It is uninitialized: owner and oracle are unset, the oracle switches are off; anyone can call initialize. An oracle account with real code stops recovering until replaced; an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code) recovers each oracle signature with ECDSA and accepts only the stored oracle key, with no ERC-1271 path.
- [setOracle](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#code) is onlyOwner and replaces the oracle key; initialize is public and the contract was never initialized.
- At the block the [contract](https://etherscan.io/address/0x8fd8af70e141d9f17e21d2a181a29f6b2e576ad2#readContract) reports owner and oracle zero and both oracle switches false, and initialize succeeds from any caller.

## Reviewer notes

### Mechanism

DHPTSwap's four oracle trade functions (oracleBuyDHPT l.975, oracleSellDHPT l.1014, oracleBuyDHPTFrom l.1054, oracleSwapDHPT l.1094) call _requireOracle (l.1134-1142: oracle switch and blockNumber within oracleBlockBias) and then require _isOracleSigValid (l.1144-1157) or _isOracleSwapSigValid (l.1159-1172). Each helper hashes the arguments, wraps with ECDSA.toEthSignedMessageHash, calls ECDSA.recover (l.699-741; ecrecover l.737, require(signer != address(0)) l.738) and returns true only when the recovered address equals the storage variable oracle (l.780). No ERC-1271 check exists. setOracle (l.1244-1249, onlyOwner) writes oracle; onlyOwner (l.644-647) requires _owner == msg.sender. initialize (l.831-843, public initializer) calls __Ownable_init (l.832), sets _owner to the caller (l.624-631), sets oracle = _oracle (l.841), sets enableBuy and enableSell true, oracle switches false, oracleBlockBias 25. At block 26,438,999 owner() and oracle() return zero, enableOracleBuy() and enableOracleSell() are false, slot 0 (Initializable's initialized flag, l.356) is zero, and initialize from 0x...09 succeeds: the contract is uninitialized and the oracle path is dormant, not closed, because anyone can call initialize to become owner and set a key. Under EIP-8151 ecrecover returns empty output for an account with real code that is not an EIP-7702 delegation, so signer is address(0) and line 738 reverts; oracle trades revert until the owner sets a new key with setOracle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: both signature helpers compare ECDSA.recover with oracle (l.1152, l.1167) and the runtime code holds neither ERC-1271 selector.
- Ruled out: A closed path: owner and oracle are unset and both oracle switches are false, but initialize is public and succeeds from any caller; anyone can become owner, set a key and enable the switches (l.1284-1292). Dormant, not closed.
- Ruled out: A signature checked later: each oracle signature is checked in the same call that uses it (l.983, l.1023, l.1058, l.1103).
- Ruled out: A signed shortcut for the user: the recovered address is the stored oracle key, not the caller or a named user (l.1152, l.1167).
- Ruled out: A fixed gas amount: ecrecover is called directly (l.737), forwarding all gas; no gas-limited call appears.
- Ruled out: A break on activation day: no replays or recoveries are on record and the code fixes no gas; failure starts only when the oracle account takes real code.
- Ruled out: An implementation behind proxies or a retired copy: standalone contract (EIP-1967 slot zero, no upgradeTo selector), no proxies or copies on record.
- Ruled out: The idle rule: 0 transactions in 90 days and no ETH or priced tokens at the block, but the idle rule was withdrawn and the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
