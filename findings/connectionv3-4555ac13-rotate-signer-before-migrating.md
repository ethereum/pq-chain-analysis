---
id: connectionv3-4555ac13-rotate-signer-before-migrating
format: 2
title: Message relay stops if one of its two validators moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the owner can replace the validator keys
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4555ac13d7338d9e671584c1d118c06b2a3c88ed'
  name: ConnectionV3
  code: verified
  code_url: https://etherscan.io/address/0x5aa84590ffe6fe0f6b60eb03407d574951845b74#code
  proxy_of: '0x5aa84590ffe6fe0f6b60eb03407d574951845b74'
  copies: 2
  family: 10bf4481d11c2da82619b5ce1f38c98b
  upgradeable: 'yes'
  admin: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2979
impact: liveness
action: Replace a validator's key with updateValidators before that validator's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5aa84590ffe6fe0f6b60eb03407d574951845b74'
  file: contracts/connectionv3/Utils.sol
  line: 25
  has: return ecrecover(messageHash, v, r, s);
  says: each signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x5aa84590ffe6fe0f6b60eb03407d574951845b74'
  file: contracts/connectionv3/ConnectionV3.sol
  lines:
  - 181
  - 189
  has: _isInArray(validatorSet, signer)
  says: a recovered address counts only if it is in the validator set
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x5aa84590ffe6fe0f6b60eb03407d574951845b74'
  file: contracts/connectionv3/ConnectionV3.sol
  lines:
  - 195
  - 198
  has: signerCount >= threshold
  says: fewer matched validators than the threshold reverts
  for:
  - evidence-1
  - what
- id: config
  source: '0x5aa84590ffe6fe0f6b60eb03407d574951845b74'
  file: contracts/connectionv3/ConnectionV3.sol
  lines:
  - 324
  - 330
  has: return (validators, validatorsThreshold);
  says: outside the hub chain the global validator set and threshold are used
  for:
  - what
- id: chain
  call: '0x4555ac13d7338d9e671584c1d118c06b2a3c88ed'
  fn: chainId()(uint256)
  is: '2'
  says: this deployment is not the hub (146), so the global set applies
  for:
  - what
- id: validators
  call: '0x4555ac13d7338d9e671584c1d118c06b2a3c88ed'
  fn: listValidators()(address[])
  is:
  - '0xdcade7fa0ab482a7e6de2eb2d8f7b1ed9174b7c1'
  - '0x711572af5a92bdafc97c65ea3f6b2619703038a2'
  says: two validators are stored
  for:
  - what
- id: threshold
  call: '0x4555ac13d7338d9e671584c1d118c06b2a3c88ed'
  fn: getValidatorThreshold()(uint8)
  is: '2'
  says: both validators must sign
  for:
  - what
- id: rotate
  source: '0x5aa84590ffe6fe0f6b60eb03407d574951845b74'
  file: contracts/connectionv3/ConnectionV3.sol
  lines:
  - 81
  - 104
  has: external onlyOwner
  says: updateValidators lets the owner replace the validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x4555ac13d7338d9e671584c1d118c06b2a3c88ed'
  fn: owner()(address)
  is: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  says: the owner is a live contract account, a Safe
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f'
  fn: getOwners()(address[])
  is:
  - '0x0a3bfacee82650fd7e538829842aae97c40c8bb2'
  - '0x749b50a054fe23b497f10850239e50335247f030'
  - '0x9920c45570dc76acb48b215308b7d3791e3518ce'
  says: the owner Safe has 3 owners
  for:
  - evidence-2
- id: v1-code
  code: '0xdcade7fa0ab482a7e6de2eb2d8f7b1ed9174b7c1'
  is: empty
  says: validator 1 has no code at the block
  for:
  - notes
- id: v2-code
  code: '0x711572af5a92bdafc97c65ea3f6b2619703038a2'
  is: empty
  says: validator 2 has no code at the block
  for:
  - notes
- id: today-8151
  replay: '0xb417040668b5f2872d35f237c0a096ee10e9c179894bc120a0129a670c29300d'
  run: eip8151
  ok: true
  says: a real relay still succeeds under EIP-8151 with nobody migrating
  for:
  - notes
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4555ac13d7338d9e671584c1d118c06b2a3c88ed'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4555ac13, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x4555ac13 is the SODAX ConnectionV3 proxy (verified): a message is relayed only with ECDSA signatures
    from both of its 2 validators, with no ERC-1271 path, so a validator whose account takes real code stops every
    message until the owner, a live 2-of-3 Safe, replaces it with updateValidators. Replays pass under EIP-8151
    alone and with a 7702 delegation. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Claims settled by checks and source: ecrecover vs stored 2-of-2 validator set (Utils.sol:25, ConnectionV3.sol:181-198), owner Safe rotates via updateValidators; no ERC-1271 or direct path."
  claims: "67cfc41531eb35d64eb758b4b4a0496c071aca79d58b03dbfc006b8214004387"
related: []
---

## What happens

This contract accepts a cross-chain message only when 2 of its 2 validators sign it with ECDSA. If either validator's account moves to real code, its signature stops counting and every message stops until the owner replaces that key. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x5aa84590ffe6fe0f6b60eb03407d574951845b74#code) recovers each signature with ecrecover and counts it only if it is a stored validator.
- The [owner](https://etherscan.io/address/0x36bb43bed1338ab7d9f07e06bf5e330d4fdbfd6f), a 2-of-3 Safe, can replace the validator set with updateValidators.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of ConnectionV3. verifyMessage (ConnectionV3.sol lines 152-199) requires tx.origin to be an executor, marks the receipt, picks the validator set with _getValidatorConfig (per-chain sets only on chain id 146; this deployment has chainId 2, so the global set of 2 validators with threshold 2 is used), recovers each 65-byte signature with ecrecover (Utils.sol line 25), and counts distinct recovered addresses that are in the set; fewer than the threshold reverts. updateValidators (lines 81-104, onlyOwner) replaces the global set from public keys; setValidatorThreshold (line 222) changes the threshold. The owner is a Safe 1.4.1 with threshold 2 of 3 owners. The proxy holds no ETH; the dapp contracts that call verifyMessage rely on it (a real relay at block 26,401,846 went to 0x39e7…59b4).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for validators with code: verifyMessage has none (lines 180-198).
- Ruled out: breaks by itself: the study's replay of 0xb417…300d under EIP-8151 alone succeeds; the ecrecover call forwards all gas.
- Ruled out: the replay run with real code at validator 0x7115…38a2 reverts, but it is not cited: the transaction's other calls were not read.
- Ruled out: a direct path without signatures: verifyMessage has none; the owner's only alternative is an upgrade (UUPS, onlyOwner).
- Ruled out: per-chain validator sets: used only when chainId is 146; here chainId is 2.
- Ruled out: the validator keys are empty-code accounts with nonce 0 at the block, so neither has moved to code yet.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
