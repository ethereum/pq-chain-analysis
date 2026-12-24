---
id: contract-6f99f2d9-signed-shortcut-lost
format: 2
title: Account owner loses signed user operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  code: bytecode
  code_url: https://etherscan.io/address/0x6f99f2d97bd660ed746d9011d09f66218e29956d#code
  proxy_of: '0x083075f484a927349448665c362ae77f1329c282'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
value:
  usd: 11
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner's account takes real code, act through execute from it, or upgrade to logic that asks it
  via ERC-1271.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000083075f484a927349448665c362ae77f1329c282'
  says: the proxy runs the account implementation 0x0830...c282
  for:
  - notes
- id: slot0
  storage: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  slot: '0x0'
  is: '0x000000000000000000004a585500dd4bd235e39eae7bb98c439e47ec011f0001'
  says: slot 0 holds the owner and the initialized flag
  for:
  - notes
- id: ep
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts the EntryPoint at 0x5ff1...2789
  for:
  - what
- id: recover
  bytecode: '0x083075f484a927349448665c362ae77f1329c282'
  has: 45434453413a20696e76616c6964207369676e6174757265202773272076616c
  says: the code carries OpenZeppelin 4.x ECDSA.recover (its 's' value revert string)
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x083075f484a927349448665c362ae77f1329c282'
  has: 60019060a0016020604051602081039080840390855afa
  says: recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: isvalid
  selector: '0x083075f484a927349448665c362ae77f1329c282'
  fn: isValidSignature(bytes32,bytes)
  says: the account answers ERC-1271 for itself
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x083075f484a927349448665c362ae77f1329c282'
  has: 0b135d3f
  absent: true
  says: the shifted compiled form of the ERC-1271 selector is absent
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  fn: owner()(address)
  is: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  says: the account's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  is: 0
  says: the owner has sent no transaction
  for:
  - notes
- id: owner-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  is: '20000000000000000'
  says: the owner holds 0.02 ETH to pay gas for a direct call
  for:
  - action
- id: exec-owner
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0xb61d27f60000000000000000000000004a585500dd4bd235e39eae7bb98c439e47ec011f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0xb61d27f60000000000000000000000004a585500dd4bd235e39eae7bb98c439e47ec011f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
  - what
- id: upg-owner
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x3659cfe6000000000000000000000000083075f484a927349448665c362ae77f1329c282'
  from: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x3659cfe6000000000000000000000000083075f484a927349448665c362ae77f1329c282'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
  for:
  - evidence-2
  - what
- id: wd-owner
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x4d44560d0000000000000000000000004a585500dd4bd235e39eae7bb98c439e47ec011f0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4a585500dd4bd235e39eae7bb98c439e47ec011f'
  is: 0x
  says: the owner can withdraw the EntryPoint deposit directly
  for:
  - notes
- id: init
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  is: '6120277275840898'
  says: the account holds 0.0061 ETH
  for:
  - evidence-3
  - whose
- id: deposit
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  fn: getDeposit()(uint256)
  is: '6469305217542202'
  says: the account has 0.0065 ETH deposited at the EntryPoint
  for:
  - evidence-3
- id: aa-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  - 0
  is: '3'
  says: the account's key-0 user-operation nonce is 3
  for:
  - notes
- id: solc
  bytecode: '0x083075f484a927349448665c362ae77f1329c282'
  has: 64736f6c634300080f0033
  says: the implementation was compiled with solc 0.8.15
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: sig-good
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6f99f2d97bd660ed746d9011d09f66218e29956d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: with the owner slot set to test key 0x7E5F..Bdf, its EIP-191 signature of the hash makes isValidSignature
    return the magic value
  for:
  - evidence-1
  - what
- id: sig-bad
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6f99f2d97bd660ed746d9011d09f66218e29956d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same key's signature of the raw hash (a wrong signature for this code) is refused
  for:
  - evidence-1
  - what
- id: sig-real-owner
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: 'without the override the test key''s signature is refused: the slot-0 owner is the key compared'
  for:
  - what
- id: no-1271-ask
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x6f99f2d97bd660ed746d9011d09f66218e29956d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: 'when the owner has code that answers ERC-1271 yes to anything, a wrong signature is still refused: the
    owner is never asked through ERC-1271'
  for:
  - evidence-1
  - what
- id: uo-good
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000006f99f2d97bd660ed746d9011d09f66218e29956d0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  override:
    '0x6f99f2d97bd660ed746d9011d09f66218e29956d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: validateUserOp from the EntryPoint returns 0 (valid) for the test owner's EIP-191 signature of the userOpHash
  for:
  - what
- id: uo-bad
  call: '0x6f99f2d97bd660ed746d9011d09f66218e29956d'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000006f99f2d97bd660ed746d9011d09f66218e29956d0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  override:
    '0x6f99f2d97bd660ed746d9011d09f66218e29956d':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp returns 1 (signature failed) for a wrong signature
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6f99f2d9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/evidence-1: the unverified implementation''s signature path is backed only by byte presence;
    add executed good/bad calls (sig-good, sig-bad, uo-good, uo-bad) and the ERC-1271 non-ask call (no-1271-ask).
    The sentences themselves hold. (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EIP-1967 proxy running the removed unverified SimpleAccount-style implementation 0x083075f4: user
    operations and its own ERC-1271 answers pass only when OpenZeppelin 4.x ECDSA recovers its owner, a plain address;
    the owner is never asked through ERC-1271. The owner keeps direct execute and upgradeTo, so a migrating owner
    loses only the signed shortcut: moved from PQ-17 to PQ-19, INFORMATIONAL, evidence bytecode. Refuter''s objection
    upheld: the reader added the refuter''s executed calls with the owner slot set to a test key (isValidSignature
    and validateUserOp pass with a good signature and fail with a bad one; an owner with code is never asked). The
    card stays a candidate on its open question.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-good/sig-bad, uo-good/uo-bad and no-1271-ask show signatures must ECDSA-recover the slot-0 owner with no ERC-1271 ask; exec-owner and upg-owner keep the owner's direct path (PQ-19)."
  claims: "37dfafe9cac7a11bc127a1502c72bbccc94c6d20ab665dc2bf81d1cd1f7995f9"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "616aa5c0207521c941418686ff42b1f311e3bf789820d9b70d998b2823c61ba5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "8e538c888904f5c43692af20632652e54c93e45cb29482ee97c560b57bd08b29"
related: []
---

## What happens

This ERC-4337 account runs user operations when ECDSA recovers its owner, a plain address; the owner can also call execute and upgrade directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0x083075f484a927349448665c362ae77f1329c282#code) recovers the owner with ECDSA and never asks it through ERC-1271.
- [execute](https://etherscan.io/address/0x6f99f2d97bd660ed746d9011d09f66218e29956d) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the account.
- The [account](https://etherscan.io/address/0x6f99f2d97bd660ed746d9011d09f66218e29956d) holds 0.0061 ETH plus 0.0065 ETH deposited at the EntryPoint.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of the unverified UUPS account 0x0830...c282 (compiled with solc 0.8.15, OpenZeppelin 4.x ECDSA, Initializable and UUPSUpgradeable by its revert strings). Its selectors and strings match eth-infinitism's SimpleAccount for EntryPoint 0x5ff1...2789, plus isValidSignature. validateUserOp (selector 3a871cdd) requires the EntryPoint as caller, hashes the user operation as an eth-signed message (offset 0x1422) and compares ECDSA.recover with the owner read from slot 0 (bytes 2-21). isValidSignature (offset 0x56b) does the same over the given hash and returns 0x1626ba7e or 0xffffffff. Recovery is a STATICCALL to precompile 1 with all remaining gas (offset 0x1b5a). The other STATICCALLs go to the EntryPoint's balanceOf and to proxiableUUID; no call sends 0x1626ba7e to the owner. The owner is written only by initialize, which reverts as already initialized. execute and executeBatch accept the EntryPoint or the owner; upgradeTo, upgradeToAndCall and withdrawDepositTo accept only the owner or the account itself. The owner 0x4a58...011f is a plain address with nonce 0 and holds 0.02 ETH, so it can pay gas for a direct call. The key-0 user-operation nonce is 3 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the code has no SignatureChecker; 0x1626ba7e appears only in the dispatcher and as isValidSignature's return value, and the shifted form 0x0b135d3f is absent.
- Ruled out: a stored-key rotation notice: no function replaces the owner (initialize reverts as already initialized), and the owner keeps execute, executeBatch, withdrawDepositTo and upgradeTo by direct call, so this is a lost signed shortcut.
- Ruled out: a break with nobody migrating: recovery gets all remaining gas, not a fixed amount; the dossier lists no replay, so a tight user-operation gas limit was not tested.
- Ruled out: an unused address: the proxy is initialized with a live plain-address owner and holds ETH and an EntryPoint deposit; its implementation alone is not in use.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
