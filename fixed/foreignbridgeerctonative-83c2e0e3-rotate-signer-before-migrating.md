---
id: foreignbridgeerctonative-83c2e0e3-rotate-signer-before-migrating
format: 2
title: Bridge never set up; validators moving to real code could not sign
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the bridge has no validators set yet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  name: ForeignBridgeErcToNative
  code: verified
  code_url: https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set up the bridge with a validator contract whose validators can be replaced, before relying on it.
evidence_level: source
checks:
- id: code
  code: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  is: contract
  bytes: 17357
  says: the address holds the 17,357-byte bridge code
  for:
  - notes
- id: uninit
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: isInitialized()(bool)
  is: false
  says: the bridge was never initialized
  for:
  - evidence-3
  - justification
  - what
- id: vc
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: validatorContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no validator contract is set
  for:
  - evidence-3
  - what
- id: owner
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - evidence-3
  - what
- id: token
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: erc20token()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no bridge token is set
  for:
  - evidence-3
  - what
- id: deployed
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: deployedAtBlock()(uint256)
  is: 0
  says: 'initialize never ran: the deployment block is zero'
  for:
  - what
- id: req
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: requiredSignatures()(uint256)
  reverts: true
  says: requiredSignatures reverts on the zero validator contract
  for:
  - notes
- id: exec
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: executeSignatures(bytes,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the signed entry point reverts before any signature is checked
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  is: 0
  says: the address holds no ETH
  for:
  - what
- id: init-open
  call: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  fn: initialize(address,address,uint256,uint256,uint256[],uint256[],address,uint256,address)(bool)
  args:
  - '0xb289f0e6fbdff8eee340498a56e1787b303f1b6d'
  - '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  - 1
  - 1
  - - 1000000000000000000
    - 100000000000000000
    - 10000000000000000
  - - 1000000000000000000
    - 100000000000000000
  - '0x0000000000000000000000000000000000000001'
  - 0
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: anyone can call initialize with valid arguments and it succeeds
  for:
  - action
  - evidence-2
  - what
- id: src-exec
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  line: 745
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures checks signatures against the validator contract
  for:
  - evidence-1
  - what
- id: src-vc
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  line: 88
  has: return IBridgeValidators(addressStorage[VALIDATOR_CONTRACT]);
  says: the validator contract address is read from storage
  for:
  - what
- id: src-ecdsa
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 244
  - 245
  has: address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));
  says: the signature is recovered with ecrecover and must be a listed validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-init-guard
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  line: 1230
  has: require(!isInitialized());
  says: initialize is guarded only by the one-shot initialized flag
  for:
  - evidence-2
  - what
- id: src-init-vc
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  line: 1243
  has: addressStorage[VALIDATOR_CONTRACT] = _validatorContract;
  says: initialize writes the validator contract address
  for:
  - action
  - evidence-2
  - what
- id: src-init-set
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 1254
  - 1256
  has: setOwner(_owner); _setBridgeContractOnOtherSide(_bridgeOnOtherSide); setInitialize();
  says: initialize sets the owner and marks the bridge initialized
  for:
  - evidence-2
  - what
- id: src-relevant
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 364
  - 370
  has: modifier onlyRelevantSender() {
  says: onlyRelevantSender passes when the address has no upgradeabilityOwner() function, so anyone can initialize
    it
  for:
  - what
- id: src-init-open
  source: '0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b'
  file: ForeignBridgeErcToNative.sol
  line: 1229
  has: external onlyRelevantSender returns (bool) {
  says: initialize is external and guarded only by onlyRelevantSender and the initialized flag
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-83c2e0e3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the signed path is dormant, not closed: initialize is callable by anyone at block 26,438,999
    and sets the validator contract and owner, after which executeSignatures checks ECDSA validator signatures;
    the card should be an INFORMATIONAL PQ-17 migration notice stating the uninitialized state, not a removal. (the
    card was edited after this answer)'
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ForeignBridgeErcToNative 0x83c2e0e3: the author read it as not affected (uninitialized, validator
    contract zero, executeSignatures reverts) and the refuter objected: initialize is callable by anyone while uninitialized
    (onlyRelevantSender passes with no upgradeabilityOwner function, ForeignBridgeErcToNative.sol lines 364-370,
    1219-1230) and sets the validator contract and owner (1243, 1254-1256), so the signed path is dormant, not closed.
    Reader rewrote the draft as a PQ-17 INFORMATIONAL dormant notice (candidate, source): executeSignatures (line
    744) checks each ecrecover signature (244) against the validator contract''s isValidator (245). No proxy or
    copy runs this code; 0 calls in 90 days; no ETH. Refuter answer kept as refute-before-edit.json; card check
    accepted.'
- who: "reader-129"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: isInitialized is false and validator contract, owner and token are zero; initialize is callable by anyone while uninitialized (onlyRelevantSender passes with no upgradeabilityOwner function) and sets the validator contract and owner; executeSignatures checks ecrecover signatures against the validator contract's isValidator; all checks re-ran green at block 26,438,999. Dormant PQ-17 INFORMATIONAL notice, path open to anyone who initializes."
  claims: "66bbf595ad618e2d76ca3c8167c92eb01734737ba2f026c2c231edde7c18798c"
related: []
---

## What happens

This bridge is uninitialized: no validator contract, owner or token is set; it holds no ETH. Anyone can initialize it with their own validator contract. Withdrawals then need ecrecover signatures from listed validators; a validator with real code stops counting, a 7702 delegation still works.

## Evidence

- [executeSignatures](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code) checks each signature with ecrecover and requires a listed validator.
- [initialize](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#code) is callable by anyone while uninitialized and sets the validator contract and owner.
- [The bridge](https://etherscan.io/address/0x83c2e0e3b5328e599a3cba95d97090fa7d0fde8b#readContract) reports isInitialized false, and its validator contract, owner and token are zero.

## Reviewer notes

### Mechanism

The address runs ForeignBridgeErcToNative directly (no proxy). isInitialized() reads the INITIALIZED flag in eternal storage (line 547) and is false; owner(), validatorContract() and erc20token() read zero. initialize (line 1219) is external with onlyRelevantSender, which passes when the address has no upgradeabilityOwner() function (lines 364-370) and require(!isInitialized()) (line 1230); it writes the validator contract (line 1243), sets the owner and marks the bridge initialized (lines 1254-1256), so any caller can set the bridge up once. executeSignatures (line 744) calls Message.hasEnoughValidSignatures (line 745): each signature is recovered with ecrecover (line 244) and require(_validatorContract.isValidator(recoveredAddress)) (line 245), with requiredSignatures() read from the validator contract (lines 97-99). Under EIP-8151 ecrecover returns nothing for an account with real code, so a listed validator whose account takes real code stops counting; an EIP-7702 delegation still recovers. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a live path at the block: isInitialized false and validatorContract zero, so requiredSignatures reverts and executeSignatures reverts before checking any signature.
- Ruled out: a proxy or clone running this code: the study scan lists no proxy, clone, delegation or copy; the address holds no ETH and had 0 calls in 90 days.
- Ruled out: a direct path without signature: executeSignatures is the withdrawal entry point and requires the validator signatures (line 745).
- Ruled out: an ERC-1271 path for validators with code: Message.hasEnoughValidSignatures only compares the ecrecover result with isValidator (lines 244-245).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: initialize is genuinely open to any caller while uninitialized, exactly as this card's title and evidence already state (dormant, not closed); the mechanical pass's "a stranger's call passes too" reading matches this card's own finding. Holds.
