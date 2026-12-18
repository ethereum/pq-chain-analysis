---
id: authereumaccount-8e44663e-signed-shortcut-lost
format: 2
title: Authereum wallet loses relayed transactions if its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the auth key's account takes real code; even then the key keeps its direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e44663eee4bfbd9e46580d37973da90171cebcf'
  name: AuthereumAccount
  label: 'created by Authereum: Proxy Factory V1.0.0'
  code: verified
  code_url: https://etherscan.io/address/0xae1710e83211decb356f031a9346a24ef55055e0#code
  proxy_of: '0xae1710e83211decb356f031a9346a24ef55055e0'
  copies: 35
  family: ee0b34e1709951f58f1789fc81f4487c
  upgradeable: 'yes'
  admin: '0xd6a22dd9ca760c76993b7ba175a640caa6515867'
value:
  usd: 173
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Check that the auth key can call executeTransaction directly before its account takes real code; relayed
  calls then stop.
evidence_level: source
checks:
- id: recover-auth
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  lines:
  - 1002
  - 1003
  has: _validateAuthKey(transactionDataSigner);
  says: the meta-transaction signer is recovered with ECDSA and must be an auth key
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  line: 988
  has: require(authKeys[_authKey] == true || msg.sender == address(this), "Auth key is invalid");
  says: the checked address must be a stored auth key, or the call must come from the wallet itself
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: recover-login
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  lines:
  - 1028
  - 1031
  has: _validateAuthKey(authorizationSigner);
  says: a login key counts only if an auth key's ECDSA signature approved it
  for:
  - what
- id: ecrecover
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  line: 75
  has: return ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover builtin, with no fixed gas and no ERC-1271 path for a signer with code
  for:
  - what
- id: direct-mod
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  lines:
  - 783
  - 784
  has: _validateAuthKey(msg.sender);
  says: functions with this modifier accept an auth key as the direct caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-fn
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  lines:
  - 820
  - 832
  has: onlyValidAuthKeyOrSelf
  says: executeTransaction runs any call for a direct caller that is an auth key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-doc
  source: '0xae1710e83211decb356f031a9346a24ef55055e0'
  file: AuthereumAccount.sol
  line: 1368
  has: '@param _authKey authKey that will own this account'
  says: the auth key owns the wallet, so what it holds is its user's
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e44663eee4bfbd9e46580d37973da90171cebcf'
  is: '95730794000000000'
  says: the wallet holds 0.0957 ETH
  for:
  - whose
- id: keylen
  call: '0x8e44663eee4bfbd9e46580d37973da90171cebcf'
  fn: getAuthKeysArrayLength()(uint256)
  is: '1'
  says: the wallet has one auth key
  for:
  - evidence-3
  - what
- id: key0
  call: '0x8e44663eee4bfbd9e46580d37973da90171cebcf'
  fn: authKeysArray(uint256)(address)
  args:
  - '0'
  is: '0x9ab341bd377cd16602cb4579f250248f6698a601'
  says: the auth key is 0x9ab341bd…
  for:
  - evidence-3
  - what
- id: keycode
  code: '0x9ab341bd377cd16602cb4579f250248f6698a601'
  is: empty
  says: the auth key's account has no code at the block, so its signatures still count
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8e44663e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to signed-shortcut-lost (PQ-19, INFORMATIONAL): the Authereum wallet''s one
    auth key 0x9ab341bd (no code) loses relayed and login-key signatures if it takes real code, but executeTransaction
    and the key setters accept it as the direct caller (lines 783-784, 820-832, 988), so nothing is locked. The
    wallet holds 0.0957 ETH of the user''s. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the meta-tx paths recover an auth key with ECDSA (AuthereumAccount.sol:1002-1003), while executeTransaction and the key setters accept that key as a direct caller (lines 783-784, 820-832)"
  claims: "c4201faca9950a40f2dea6872a8b1b72b7420c518b8b1c0f6a5fb12f7c96d058"
related: []
---

## What happens

This Authereum wallet runs relayed transactions signed with ECDSA by its one auth key, or by login keys that key approved. If the auth key's account takes real code, those signatures stop counting; the key can still call the wallet directly. An EIP-7702 delegation keeps working.

## Evidence

- [executeAuthKeyMetaTx](https://etherscan.io/address/0xae1710e83211decb356f031a9346a24ef55055e0#code) recovers the signer with ECDSA and runs the call only if the signer is an auth key.
- [executeTransaction](https://etherscan.io/address/0xae1710e83211decb356f031a9346a24ef55055e0#code) runs the same call with no signature when an auth key is the caller.
- The wallet's one auth key, [0x9ab341bd…](https://etherscan.io/address/0x9ab341bd377cd16602cb4579f250248f6698a601), has no code at the block.

## Reviewer notes

### Mechanism

The proxy runs AuthereumAccount 1.0.0. executeAuthKeyMetaTx (line 1320) hashes the call with the nonce and passes it to _validateAuthKeyMetaTxSigs, which recovers the signer with ECDSA (line 1002) and requires authKeys[signer] (lines 1003, 988). executeLoginKeyMetaTx (line 1248) recovers a login key, then recovers the auth key that signed that login key's address and requires it to be an auth key (lines 1020-1031). isValidSignature (lines 902-966) answers legacy ERC-1271 for dapps with the same ECDSA recovery. ecrecover is the Solidity builtin with all gas forwarded (line 75). The direct path: executeTransaction (line 820) and every key setter (addAuthKey, removeAuthKey, swapAuthKeys) carry onlyValidAuthKeyOrSelf, which requires msg.sender to be an auth key or the wallet itself (lines 783-784, 988), with no signature. At the block the wallet has one auth key, 0x9ab341bd…, an account with no code and nonce 0; it has only ever signed relayed calls. Under EIP-8151 an auth key with real code no longer recovers, so relayed, login-key and ERC-1271 signatures fail; it can still call executeTransaction or swapAuthKeys itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called through the Solidity builtin with all gas (line 75), so nothing breaks with nobody migrating.
- Ruled out: a lockout of the funds: executeTransaction and the key setters accept the auth key as the direct caller (lines 783-784, 820-828, 988), so the holder keeps every act without a signature.
- Ruled out: a stored signer set as the root issue: the key is replaceable, but the same acts stay open by a direct call, which makes this a lost signed shortcut, not a rotation notice.
- Ruled out: a rated gas-limit issue: no replay or recent transaction of this wallet is listed in the dossier, and the dossier lists no call to it in the 90 days before the block.
- Ruled out: the other recovered address 0x9b740498… in 2019 transactions: it is not an auth key at the block (authKeys returns false), so it was a login key.
- Ruled out: 34 other wallets run the same implementation; each has its own keys and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
