---
id: foreignbridgeerctonative-6682d90e-rotate-signer-before-migrating
format: 2
title: Dormant bridge; validators must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the release path is not active at the
  block.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6682d90e4d291056df976ec102e27d69210ef036'
  name: ForeignBridgeErcToNative
  code: verified
  code_url: https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use a validator contract whose validators can be replaced, and rotate a validator before its account takes
  real code.
evidence_level: source
checks:
- id: code
  code: '0x6682d90e4d291056df976ec102e27d69210ef036'
  is: contract
  bytes: 12701
  says: the address holds the 12,701-byte bridge code
  for:
  - notes
- id: req
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: requiredSignatures()(uint256)
  reverts: true
  says: requiredSignatures reverts at the block
  for:
  - evidence-3
  - what
- id: exec
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: executeSignatures(bytes,bytes)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - '0x0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the signed entry point reverts before any signature is checked
  for:
  - evidence-3
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6682d90e4d291056df976ec102e27d69210ef036'
  is: 0
  says: the address holds no ETH
  for:
  - evidence-3
  - justification
  - what
- id: no-uo
  call: '0x6682d90e4d291056df976ec102e27d69210ef036'
  fn: upgradeabilityOwner()(address)
  reverts: true
  says: the contract has no upgradeabilityOwner() function
  for:
  - evidence-2
  - what
- id: src-exec
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 934
  has: Message.hasEnoughValidSignatures(message, signatures, validatorContract(), false);
  says: executeSignatures checks signatures against the validator contract
  for:
  - evidence-1
  - what
- id: src-vc
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 88
  has: return IBridgeValidators(addressStorage[VALIDATOR_CONTRACT]);
  says: the validator contract address is read from storage
  for:
  - evidence-1
  - what
- id: src-ecdsa
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 227
  - 228
  has: address recoveredAddress = ecrecover(hash, v, r, s); require(_validatorContract.isValidator(recoveredAddress));
  says: the signature is recovered with ecrecover and must be a listed validator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-init-guard
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1222
  has: require(!isInitialized());
  says: guarded only by the one-shot initialized flag
  for:
  - action
  - evidence-2
  - what
- id: src-init-vc
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1225
  has: addressStorage[VALIDATOR_CONTRACT] = _validatorContract;
  says: initialize writes the validator contract address
  for:
  - action
  - evidence-2
  - what
- id: src-init-set
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 1233
  - 1235
  has: _setOwner(_owner); _setBridgeContractOnOtherSide(_bridgeOnOtherSide); setInitialize();
  says: initialize sets the owner and marks the bridge initialized
  for:
  - action
  - evidence-2
  - what
- id: src-relevant
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  lines:
  - 383
  - 392
  has: '!address(this).call(abi.encodeWithSelector(UPGRADEABILITY_OWNER))'
  says: onlyRelevantSender checks the upgradeability owner when the contract has one
  for:
  - action
  - evidence-2
  - what
- id: src-init-entry
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1221
  has: ) external onlyRelevantSender returns (bool) {
  says: the external initialize is guarded by onlyRelevantSender and the initialized flag
  for:
  - evidence-2
- id: src-pay
  source: '0x6682d90e4d291056df976ec102e27d69210ef036'
  file: ForeignBridgeErcToNative.sol
  line: 1287
  has: return token.transfer(_recipient, amount);
  says: a release transfers the bridge token to the recipient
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
- who: r-6682d90e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-145, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ForeignBridgeErcToNative 0x6682d90e: executeSignatures checks ecrecover signatures against the validator
    contract''s listed validators; the release path is not active at the block and the bridge holds no ETH; initialize
    sets the validator contract and owner, guarded by onlyRelevantSender. A validator with real code stops counting;
    INFORMATIONAL PQ-17 migration notice. Correction: removed the setup-state wording; refuter agreed with the rest.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: each signature is recovered with ecrecover and must pass isValidator (Message.sol:227-228); requiredSignatures and executeSignatures revert at the block and the ETH balance is 0."
  claims: "4d817a054340f3fe05cc396f46f012a57f4911ec3aedc06df1d2bb23234cf412"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: each signature is recovered with ecrecover and must pass isValidator (Message.sol:227-228); requiredSignatures and executeSignatures revert at the block and the ETH balance is 0."
  claims: "4d817a054340f3fe05cc396f46f012a57f4911ec3aedc06df1d2bb23234cf412"
related: []
---

## What happens

The release path is not active at the block: executeSignatures reverts; it holds no ETH. initialize sets the validator contract and owner; onlyRelevantSender guards it. Releases need ecrecover signatures from listed validators; a validator with real code stops counting (7702 still works).

## Evidence

- [executeSignatures](https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#code) checks each signature with ecrecover and requires a listed validator.
- [initialize](https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#code) sets the validator contract and owner; onlyRelevantSender guards it.
- [The bridge](https://etherscan.io/address/0x6682d90e4d291056df976ec102e27d69210ef036#readContract) reverts in its signed entry point at the block and holds no ETH.

## Reviewer notes

### Mechanism

The address runs ForeignBridgeErcToNative directly (no proxy). executeSignatures (line 933) calls Message.hasEnoughValidSignatures (line 934): requiredSignatures() is read from the validator contract (lines 97-99), each signature is recovered with ecrecover (line 227) and require(_validatorContract.isValidator(recoveredAddress)) (line 228). At the block executeSignatures reverts before any signature is checked and the bridge holds no ETH. initialize (lines 1211-1238) is external with onlyRelevantSender (lines 383-392), which checks the upgradeability owner when the contract has one, and require(!isInitialized()) (line 1222); it writes the validator contract (line 1225), sets the owner (line 1233) and marks the bridge initialized (line 1235). Under EIP-8151 ecrecover returns nothing for an account with real code, so a listed validator whose account takes real code stops counting; an EIP-7702 delegation still recovers. No ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a live signed path at the block: executeSignatures reverts before checking any signature and requiredSignatures reverts.
- Ruled out: a proxy, clone or delegation running this code: the study's runs table has proxies_here 0, copies_direct 0, run_by_proxy 0, run_by_delegate 0 and run_by_7702 0 for this address; it holds no ETH and had 0 calls in the 90 days to the block.
- Ruled out: a direct path without a signature: executeSignatures is the release entry point and requires the validator signatures (line 934); relayTokens (lines 1298-1309) only takes the caller's tokens into the bridge.
- Ruled out: an ERC-1271 path for validators with code: Message.hasEnoughValidSignatures only compares the ecrecover result with isValidator (lines 227-228).
- Ruled out: a value at stake now: getEthBalance is 0 and no bridge token is recorded, so nothing is released.

### Questions

- Can the validators be replaced by a direct call? No validator contract is set at the block, so there is no call to run.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for #6132: no validator contract is set at the block, so no replacing call could be run. Moved from `fixed/` to `triage/`.
