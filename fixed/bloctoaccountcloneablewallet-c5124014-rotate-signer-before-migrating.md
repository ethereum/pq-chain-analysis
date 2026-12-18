---
id: bloctoaccountcloneablewallet-c5124014-rotate-signer-before-migrating
format: 2
title: Blocto wallet refuses ECDSA signatures of a key that moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a key's account moves to real code; the keys can be replaced first, and a Schnorr
  path remains.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5124014d21e06208f2dcfac619d8a49484f1033'
  name: BloctoAccountCloneableWallet
  project: blocto
  code: verified
  code_url: https://etherscan.io/address/0xa2f5fea8545b53be057ef15d5a95ed4c605456ba#code
  proxy_of: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  copies: 963
  family: 3737a622e88c0184a69c96bd8a7f1694
  upgradeable: 'yes'
value:
  usd: 509
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a key with setAuthorized, or sign with the Schnorr merged key, before moving that key's account
  to real code.
evidence_level: source
checks:
- id: ecdsa2
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  lines:
  - 494
  - 495
  has: cosigner = ecrecover(_operationHash, v[1], r[1], s[1]);
  says: the signer and the cosigner are each recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  line: 511
  has: if (address(uint160(authorizations[authVersion + uint256(uint160(signer))])) != cosigner) {
  says: the recovered signer must be stored with the recovered cosigner
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  lines:
  - 473
  - 474
  has: 'return verifySchnorr(_operationHash, _signature) ? IERC1271.isValidSignature.selector : bytes4(0);'
  says: a 65-byte signature with the top bit of v set is checked as a Schnorr signature
  for:
  - what
- id: schnorr
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  lines:
  - 437
  - 439
  has: return e == keccak256(abi.encodePacked(R, parity, px, hash));
  says: the Schnorr check compares the recovered point address with a hash, not with an account
  for:
  - action
  - justification
  - what
- id: auth
  call: '0xc5124014d21e06208f2dcfac619d8a49484f1033'
  fn: authorizations(uint256)(uint256)
  args:
  - '2599816606015488032679670827440445737317439289206'
  is: '837876260265759738248778680776309163704280981458'
  says: the authorized key 0xc763...b776 has cosigner 0x92c3...9fd2 in the current authVersion
  for:
  - what
- id: version
  call: '0xc5124014d21e06208f2dcfac619d8a49484f1033'
  fn: authVersion()(uint256)
  is: '1461501637330902918203684832716283019655932542976'
  says: the current authVersion is 1<<160, the one the keys above are read under
  for:
  - notes
- id: merged
  call: '0xc5124014d21e06208f2dcfac619d8a49484f1033'
  fn: mergedKeys(uint256)(bytes32)
  args:
  - '1461501637330902918203684832716283019655932543105'
  is: '0xd0a68a62419cf4572d21148e6348b06d52391d123a69b0545e9f0cbca54a9b49'
  says: a Schnorr merged key is set at index 0x81
  for:
  - action
  - what
- id: rotate
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  lines:
  - 290
  - 305
  has: authorizations[authVersion + uint256(uint160(_authorizedAddress))] = _cosigner;
  says: setAuthorized writes a new key and cosigner
  for:
  - action
  - evidence-2
  - justification
- id: invoked
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  line: 139
  has: require(msg.sender == address(this), "must be called from `invoke()`");
  says: setAuthorized runs only as a call the wallet makes to itself in a signed invoke
  for:
  - action
  - evidence-2
  - justification
- id: recovery
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  lines:
  - 329
  - 345
  has: authVersion += AUTH_VERSION_INCREMENTOR;
  says: emergencyRecovery, called by the recovery address, clears all keys and sets a new one
  for:
  - evidence-2
- id: recaddr
  call: '0xc5124014d21e06208f2dcfac619d8a49484f1033'
  fn: recoveryAddress()(address)
  is: '0xc33Ca022E5B10661D7dA2e77B72eeC826DcE7215'
  says: a recovery address is set
  for:
  - evidence-2
- id: manage
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/CoreWallet.sol
  lines:
  - 56
  - 57
  has: the assets owned by this wallet
  says: the authorized keys manage the wallet's own assets
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc5124014d21e06208f2dcfac619d8a49484f1033'
  is: '281840400000000000'
  says: the wallet holds 0.2818 ETH
  for:
  - whose
- id: team
  source: '0xa2f5fea8545b53be057ef15d5a95ed4c605456ba'
  file: contracts/v1.5.x/BloctoAccount.sol
  line: 15
  has: Blocto account.
  says: the verified source names Blocto
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5124014, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). The Blocto wallet proxy (implementation 0xa2f5)
    accepts ECDSA signatures from its stored key 0xc763...b776 with cosigner 0x92c3...9fd2, with no ERC-1271 path;
    setAuthorized (reachable by a signed self-invoke) or the recovery address can replace the keys. A merged Schnorr
    key is also set and recovers no account, so the wallet keeps a path either way; the refuter found no direct
    path that skips ECDSA and agreed the notice stands. It holds 0.2818 ETH. Project blocto rests on the source
    line ''Blocto account.''.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CoreWallet.sol 484-511 recovers signer and cosigner with ecrecover against authorizations; setAuthorized (290-305, onlyInvoked) and emergencyRecovery replace keys; Schnorr path 437-474."
  claims: "d887f924b1e93963fb6c1f43fa16341cb79f0787a6328b76c0103d916b9aae56"
related: []
---

## What happens

This Blocto wallet acts on ECDSA signatures of its stored key and cosigner, or on one Schnorr signature of their merged key. A key whose account takes real code stops counting in ECDSA; the Schnorr path and an EIP-7702 delegation keep working.

## Evidence

- The [verified source](https://etherscan.io/address/0xa2f5fea8545b53be057ef15d5a95ed4c605456ba#code) recovers signer and cosigner with ECDSA and compares them with the stored authorization.
- In the [verified source](https://etherscan.io/address/0xa2f5fea8545b53be057ef15d5a95ed4c605456ba#code), setAuthorized replaces a key through a signed call; the recovery address can reset all keys.

## Reviewer notes

### Mechanism

The proxy delegates to BloctoAccountCloneableWallet 1.5.3. invoke2 and the ERC-4337 validation (_validateSignature calls isValidSignature) use _isValidSignature: a 65-byte signature with the top bit of v set goes to verifySchnorr; otherwise one or two ECDSA signatures are recovered (CoreWallet.sol lines 484-495) and authorizations[authVersion + signer] must equal the cosigner (line 511). invoke1CosignerSends recovers the signer with ECDSA (line 562) and accepts the cosigner as msg.sender. At block 26,438,999 authVersion is 1<<160, the authorized key 0xc763...b776 maps to cosigner 0x92c3...9fd2, the merged Schnorr key at index 0x81 is set, the recovery address is 0xc33c...7215, and nonce() is 1 (one signed operation, the wallet's creation in tx 0x394a...3b6c). Under EIP-8151 an ECDSA recovery of a key whose account has real code returns nothing, so invoke2 with ECDSA, the ECDSA userOp path and invoke1CosignerSends refuse it. verifySchnorr's ecrecover returns the address of a point derived from the signature, not an account, so the Schnorr path is not touched. setAuthorized (onlyInvoked, so through a signed invoke) replaces a key and setMergedKey the merged key; emergencyRecovery, called directly by the recovery address, resets all keys.

### Checks

- Header facts: this address alone, at block 26,438,999; 963 addresses run this code.
- Ruled out: A fixed gas amount: the recoveries use Solidity's ecrecover, which forwards all gas; the scan reports no gas constant.
- Ruled out: A second ECDSA-free path for a migrated key: the Schnorr merged-key path (lines 473-474, 437-439) does not recover an account and keeps working, which is why the card is only a notice; invoke0 is closed here because the cosigner differs from the authorized key.
- Ruled out: A replay: the dossier lists none for this code, and the address had no calls in the 90 days before the block.
- Ruled out: Other copies: 963 addresses run this code with their own keys; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
