---
id: guardv3-4ca75992-fixed-signer
format: 2
title: 'GuardV3: rotate its one guard key or add a second before migrating'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the signed claim and can''t make it vouch; they wait out the timeout.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  name: GuardV3
  code: verified
  code_url: https://etherscan.io/address/0x4ca75992d2750bec270731a72dfdede6b9e71cc7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 49
impact: liveness
unfixed: third-party
action: Rotate the guard, or add a second, before the guard's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 719
  has: currentGuard = ECDSA.recover(dataHash, signatures[i]);
  says: checkNSignatures recovers a signer with ECDSA
  for:
  - evidence-1
  - what
- id: guard-map
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 720
  has: 'require(currentGuard > lastGuard && guards[currentGuard] != address(0) && currentGuard != SENTINEL_GUARDS, "Guard: Invalid guard provided");'
  says: the recovered address must already be in the guard mapping
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: guard-sigs
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  lines: [527, 612]
  has: verifyGuardSignatures(msg.sig, abi.encode(
  says: add, remove and swap guard and changeThreshold each need guard signatures
  for:
  - what
  - evidence-2
  - justification
- id: swapguard
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  lines: [597, 599]
  has: guards[newGuard] = guards[oldGuard]; guards[prevGuard] = newGuard; guards[oldGuard] = address(0);
  says: swapGuard rewrites the guard list, so the guard is replaceable
  for:
  - evidence-2
  - what
  - justification
  - action
- id: setoperator
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1103
  has: verifyGuardSignatures(msg.sig, abi.encode(_operator), _signatures);
  says: setOperator also runs on guard signatures
  for:
  - what
- id: claim-sigs
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1178
  has: verifyGuardSignaturesWithoutNonce(msg.sig, abi.encode(_from, _id, _timestamp, _token, _amount, _extData), _signatures);
  says: a normal claim pays a deposit on guard signatures
  for:
  - what
- id: claim-pays
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  lines: [1155, 1156]
  has: (address recipient, bytes memory data) = abi.decode(_extData, (address, bytes)); TokenTransferHelper.safeTransfer(_token, recipient, _amount);
  says: a claimed deposit pays its recorded amount to the recipient the deposit carries
  for:
  - what
- id: claimbytimeout
  source: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  file: GuardV3.sol
  line: 1208
  has: 'require(_timestamp < block.timestamp && block.timestamp - _timestamp > maxUnclaimableTime, "Guard: claim at invalid time");'
  says: claimByTimeout needs no signature once a deposit is older than maxUnclaimableTime
  for:
  - what
- id: timeout
  call: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  fn: maxUnclaimableTime()(uint256)
  is: 259200
  says: 'the timeout at the block is 259,200 seconds: three days'
  for:
  - what
- id: guard-set
  call: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  fn: getGuards()(address[])
  is: ['0x3b9e571adecb0c277486036d6097e9c2cccfa9d9']
  says: the guard set at the block is the one account the signatures recover
  for:
  - evidence-3
  - what
- id: operator
  call: '0x4ca75992d2750bec270731a72dfdede6b9e71cc7'
  fn: operator()(address)
  is: '0x88a39b052d477cfde47600a7c9950a441ce61cb4'
  says: the operator at the block is a different account from the guard
  for:
  - notes
- id: signer-code
  code: '0x3b9e571adecb0c277486036d6097e9c2cccfa9d9'
  is: empty
  says: 'the address the guard set holds has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0xe8f918397789e39b0715498ea543e42732d60d5eeb439b4ad4e93346ef0b6648'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: "who-sends"
  source: "0x4ca75992d2750bec270731a72dfdede6b9e71cc7"
  file: "GuardV3.sol"
  line: 1169
  has: "function claim("
  says: "claim doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27912-adf5-7003-8908-f0803833563c, Z.ai GLM"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swapGuard rewrites the guard list on guard signatures and the set is one code-less account; claimByTimeout pays unsigned after the 259,200-second timeout, with the contract not paused at the block."
  claims: "728d65d1a5d7273c2a4710b112fd481d09bf0a87cf15303b41a4134bb853ebe0"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed claims need the one guard key and the set can't change, but claimByTimeout pays the same deposit after 3 days with no signature; operator is a different account"
  claims: "9c576d165f4ab6e914b04401787a37e31e74b64ff3e1c9951c66171a2186f777"
related: []
---

## What happens

Bridge deposits pay out on a guard's ECDSA signature, or without one after three days. The guard set is one key. If it takes real code, signed claims stop, nothing can change the set, and claimants can't make it vouch; they still get the same deposit after the timeout.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x4ca75992d2750bec270731a72dfdede6b9e71cc7#code) recovers each signature with ECDSA and accepts only an address already in the guard mapping.
- [swapGuard](https://etherscan.io/address/0x4ca75992d2750bec270731a72dfdede6b9e71cc7#code) rewrites the guard list on guard signatures; setOperator, add and remove guard and changeThreshold run the same way.
- Its guard set holds [one account](https://etherscan.io/address/0x3b9e571adecb0c277486036d6097e9c2cccfa9d9) without code, which its latest signed [transaction](https://etherscan.io/tx/0xe8f918397789e39b0715498ea543e42732d60d5eeb439b4ad4e93346ef0b6648) on record recovered.

## Reviewer notes

### Mechanism

checkNSignatures (line 708) recovers each signature on line 719 and requires, on line 720, that the recovered address is already in the guards mapping: the guard set is the signer set. Every guard-set call verifies guard signatures over its own call data and a nonce: addGuardWithThreshold (line 536), removeGuard (565), swapGuard (596), changeThreshold (612), setOperator (1103) and setMaxUnclaimableTime (1112); swapGuard then rewrites the list (lines 597-599). The signed claim (line 1178) verifies the same way without a nonce and pays through claimById (lines 1155-1156) to the recipient the deposit carries. claimByTimeout (line 1200) checks only that the deposit is older than maxUnclaimableTime (259,200 seconds at the block) and runs while not paused; it pays the same way. Under EIP-8151 the recovery returns no address for an account with real code, so a migrated guard key stops every guard-set call and signed claim; the timed claim keeps paying. Whether a guard signature can be built is not shown here. Amended text: claimants need the key's signature and lose the signed claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither isValidSignature selector is in the code, and no function that recovers has such a branch.
- Ruled out: other writers of the guard set: a search of the verified source finds writes to the guards mapping only in setupGuards (lines 510, 514, at deployment) and the three guard-set functions, and writes to the operator only in the setup call (line 1080) and setOperator (line 1104). The contract's own functions use no sstore, no delegatecall and no selfdestruct.
- Ruled out: a pause or a shorter timeout closing the timed claims: pause and unpause are onlyOperator (lines 1094-1100), the operator at the block is a different account from the guard, and setMaxUnclaimableTime needs guard signatures (line 1112).
- Not read here: whether a deposit still waits to be claimed; the timed claim pays whatever the guard set can still do.
- The recover path was read in the verified source; the guard set, the operator and the timeout were read at the block through calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-15: corrected: the code carries swapGuard, which replaces a guard on guard signatures, so the signer is not fixed; reworded as a notice on the guard set, from lane reader-110's note and the lead's ruling on #2741.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
