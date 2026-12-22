---
id: lifiswapenforcer-29fcbba8-fixed-signer
format: 2
title: LiFi quote signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the quote signer's account takes real code; the user's swap then reverts and the signer
  cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  name: LiFiSwapEnforcer
  code: verified
  code_url: https://etherscan.io/address/0x6585da9cc291eed428c74cb83c11c665db8d4b52#code
  proxy_of: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1798093f7b364f25d9ad79e04313c6078c2c5fc8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Rotate the quote signer key in new delegations, or upgrade the enforcer to accept ERC-1271 quotes, before
  its account takes real code.
evidence_level: source
checks:
- id: terms-src
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: src/interfaces/ICaveatEnforcer.sol
  line: 41
  has: '@param _terms The terms to enforce set by the delegator.'
  says: the hook's terms are set by the delegator
  for:
  - evidence-1
  - what
- id: decode
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: src/libraries/LiFiSwapQuoteLib.sol
  line: 85
  has: terms_.quoteSigner = address(bytes20(_terms[136:156]));
  says: the quote signer is read from the delegation's terms
  for:
  - evidence-1
  - what
- id: hook
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: src/enforcers/LiFiSwapEnforcer.sol
  lines:
  - 177
  - 180
  has: LiFiSwapQuoteLib.recoverQuoteSigner(quote_, _delegationHash, signature_) == terms_.quoteSigner
  says: beforeHook requires the recovered quote signer to equal the terms' quote signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: src/libraries/LiFiSwapQuoteLib.sol
  line: 106
  has: return ECDSA.recover(ethSignedMessageHash_, _signature);
  says: the quote signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0))
  says: ECDSA.recover uses ecrecover and treats an empty recovery as invalid
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: revert ECDSAInvalidSignature();
  says: an empty recovery reverts the hook
  for:
  - justification
  - what
- id: zero-signer
  source: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  file: src/enforcers/LiFiSwapEnforcer.sol
  line: 283
  has: require(_terms.quoteSigner != address(0), "LiFiSwapEnforcer:invalid-zero-quote-signer");
  says: terms must name a nonzero quote signer
  for:
  - notes
- id: no-1271
  selector: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 signature check
  for:
  - action
  - evidence-1
- id: no-1271-old
  selector: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 check
  for:
  - action
  - evidence-1
- id: hook-sel
  selector: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  fn: beforeHook(bytes,bytes,bytes32,bytes,bytes32,address,address)
  says: the implementation exposes beforeHook with selector 0xa145832a
  for:
  - notes
- id: ecrec-gas
  bytecode: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  has: 60019060a0016020604051602081039080840390855afa
  says: the ecrecover call uses GAS and STATICCALL, with no fixed gas
  for:
  - notes
- id: proxy-impl
  storage: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006585da9cc291eed428c74cb83c11c665db8d4b52'
  says: the proxy's implementation slot holds 0x6585…4b52 at the block
  for:
  - action
  - evidence-2
  - what
- id: proxy-admin
  storage: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001798093f7b364f25d9ad79e04313c6078c2c5fc8'
  says: the proxy's admin slot holds the ProxyAdmin 0x1798…5fc8
  for:
  - notes
- id: proxy-upgrade
  bytecode: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  has: 63278f794360e11b14
  says: the proxy's admin branch compares the selector with upgradeToAndCall (0x4f1ef286 shifted)
  for:
  - action
  - evidence-2
  - what
- id: admin-sel
  selector: '0x1798093f7b364f25d9ad79e04313c6078c2c5fc8'
  fn: upgradeAndCall(address,address,bytes)
  says: the ProxyAdmin exposes upgradeAndCall(address,address,bytes)
  for:
  - notes
- id: admin-owner
  call: '0x1798093f7b364f25d9ad79e04313c6078c2c5fc8'
  fn: owner()(address)
  is: '0x9fEad8B19C044C2f404dac38B925Ea16ADaa2954'
  says: the ProxyAdmin's owner is 0x9fEa…2954
  for:
  - action
- id: owner-code
  code: '0x9fead8b19c044c2f404dac38b925ea16adaa2954'
  is: delegation
  target: '0xe40ccb2d94975c51bff0c004efdfd9b3a5796fa4'
  says: the admin owner is an account with an EIP-7702 delegation, not real code
  for:
  - action
- id: owner-nonce
  nonce: '0x9fead8b19c044c2f404dac38b925ea16adaa2954'
  is: 22
  says: the admin owner has sent 22 transactions
  for:
  - action
- id: allowance
  call: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  fn: periodicAllowances(address,bytes32)(uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  - '0xf86bccfc28811560b4c7b0857a5e4bfcf79a4f1e3ae82d509fa8d339e7053fe1'
  is:
  - '20000000'
  - '86400'
  - '1790192489'
  - '6'
  - '19053728'
  says: the proxy stores the last delegation's 20 USDC allowance, last used in period 6
  for:
  - evidence-2
  - what
- id: swaps-first
  logs: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  topic: '0x142e1c8b06fd180cefa2a559f8377f7758b682bb8a64407f3601aace66b51507'
  from: 26030831
  to: 26032830
  count: 1
  has: ccca2c6d51c5ce2564b1b903c00e4fddfe3216f130ed7773d480d574521892bf
  says: a swap event was emitted at block 26,030,831 for a 10 USDC delegation
  for:
  - evidence-2
- id: swaps-last
  logs: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  topic: '0x142e1c8b06fd180cefa2a559f8377f7758b682bb8a64407f3601aace66b51507'
  from: 26080682
  to: 26082681
  count: 1
  has: f86bccfc28811560b4c7b0857a5e4bfcf79a4f1e3ae82d509fa8d339e7053fe1
  says: a swap event was emitted at block 26,080,682 for the last delegation
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: upgraded
  logs: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 26382895
  to: 26384894
  count: 1
  has: 6585da9cc291eed428c74cb83c11c665db8d4b52
  says: the proxy was upgraded to implementation 0x6585…4b52 at block 26,382,895
  for:
  - evidence-2
  - what
- id: deploy-impl
  logs: '0x29fcbba852439616c4d614a2fa6411e42b760153'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 26007303
  to: 26009302
  count: 1
  has: b91da9586242742c6384ab06fded4c9a742fd050
  says: the proxy was deployed with implementation 0xb91d…d050 at block 26,007,303
  for:
  - notes
- id: swap-tx
  tx: '0x2f3793f7a836186e64d4038c6954bf98d3a64576705fcae832c88137c775654a'
  to: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  ok: true
  says: the last swap's transaction succeeded at the DelegationManager
  for:
  - evidence-3
  - justification
  - what
- id: qs-code
  code: '0x7c06441ca6502311eeb1c81eff97ea3e66bdd933'
  is: empty
  says: the quote signer in the decoded swaps has no code at the block
  for:
  - action
  - justification
  - what
- id: qs-nonce
  nonce: '0x7c06441ca6502311eeb1c81eff97ea3e66bdd933'
  is: 0
  says: the quote signer has sent no transaction
  for:
  - notes
- id: impl-code
  code: '0x6585da9cc291eed428c74cb83c11c665db8d4b52'
  is: contract
  bytes: 11954
  says: the implementation is a contract of 11,954 bytes
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-29fcbba8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: LiFiSwapEnforcer 0x29fcbba8: beforeHook checks the quote with ECDSA against the quote signer in the
    delegation''s signed terms (the enforcer stores no signer itself); the proxy 0x29fcbba8 runs implementation
    0x6585da9c and is upgradeable through its ProxyAdmin. Its ten swaps ran under the previous implementation; the
    current one was installed at block 26,382,895 and has made no swap since, the last swap at block 26,080,682
    (September 2026). The quote signer has no code and nonce 0 at the block, there is no ERC-1271 path, and the
    redeemer sends the transaction. INFORMATIONAL PQ-17 migration notice, unfixed third-party: a quote signer whose
    account takes real code cannot vouch in the redeemer''s transaction and swaps revert; an EIP-7702 delegation
    keeps working. The team rotates the quote signer in new delegations or upgrades the enforcer to accept ERC-1271
    quotes. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: beforeHook recovers the quote with ECDSA and requires it to equal the quote signer in the delegation's signed terms; the redeemer sends the transaction and the enforcer has no ERC-1271 path, so a quote signer with real code cannot vouch (third-party)."
  claims: "23eef35b0c9806ad8f9095f529bf1d0d2b1db91eb621d9b6a06ea4970008e625"
related: []
---

## What happens

It lets a LiFi swap or bridge run only when the quote's ECDSA signer equals the delegation's quote signer. If the signer takes real code, it recovers nothing in the redeemer's transaction and the swap reverts; EIP-7702 delegations still work. It is upgradeable; its last swap was in September 2026.

## Evidence

- [The code](https://etherscan.io/address/0x6585da9cc291eed428c74cb83c11c665db8d4b52#code) checks the quote with ECDSA against the quote signer in the delegation's terms, with no ERC-1271 path.
- [The proxy](https://etherscan.io/address/0x29fcbba852439616c4d614a2fa6411e42b760153) is upgradeable, made swaps in September 2026, the last at block 26,080,682, and was upgraded to the current implementation on 2026-11-10.
- [The last swap](https://etherscan.io/tx/0x2f3793f7a836186e64d4038c6954bf98d3a64576705fcae832c88137c775654a) redeemed a delegation through the DelegationManager and emitted the enforcer's swap event.

## Reviewer notes

### Mechanism

beforeHook (LiFiSwapEnforcer.sol lines 151-204) decodes the delegation's terms, requires a nonzero quoteSigner (line 283), decodes the quote and signature from _args, and requires recoverQuoteSigner(quote, delegationHash, signature) == terms.quoteSigner (lines 177-180). recoverQuoteSigner (LiFiSwapQuoteLib.sol 96-107) hashes the quote with the delegation hash and chain id and calls OpenZeppelin ECDSA.recover, which uses ecrecover and reverts with ECDSAInvalidSignature when ecrecover returns address(0) (ECDSA.sol 142-145, 166-167). Terms are set by the delegator (ICaveatEnforcer.sol line 41) and quoteSigner is read from their bytes (LiFiSwapQuoteLib.sol line 85). The proxy 0x29fc… is an EIP-1967 proxy whose implementation slot holds 0x6585da9c… and whose admin is the ProxyAdmin 0x1798…, owned by 0x9fEad… (an EIP-7702 delegation, nonce 22). A full scan of SwappedInPeriod logs found ten events, blocks 26,030,831 to 26,080,682 (last 2026-09-29), all under the previous implementation 0xb91da958…; the proxy was upgraded to the current one at block 26,382,895 (2026-11-10) and emitted no swap since. Those five delegations last used their allowances in period 1 or 6. The quote signer in the decoded swaps is 0x7c06441c…, with no code and nonce 0 at the block. The source has no pause or enable guard and no ERC-1271 function. Under the amended EIP-8151 only the signer's own code can vouch; the redeemer's transaction does not run it, so the user loses the swap (third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has neither isValidSignature selector, and recoverQuoteSigner calls OpenZeppelin ECDSA.recover only.
- Ruled out: an empty recovery matching: _validateTerms requires quoteSigner nonzero (line 283), and ECDSA.recover reverts when ecrecover returns zero.
- Ruled out: a fixed gas amount: the ecrecover call uses GAS and STATICCALL; the failure is the empty recovery, not gas.
- Ruled out: a key replaceable by a function: the implementation stores no signer; the quote signer is read from each delegation's terms.
- Ruled out: the address not in use: the proxy emitted ten swaps and still stores the allowances of five delegations.
- Ruled out: a closed path: the implementation has no pause or enable guard; the quote signer 0x7c06… has no code, and the admin owner is live.
- Ruled out: a replay: the dossier holds no replay of this address, so none is cited.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
