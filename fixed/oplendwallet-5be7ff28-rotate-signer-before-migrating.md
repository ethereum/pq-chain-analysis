---
id: oplendwallet-5be7ff28-rotate-signer-before-migrating
format: 2
title: Lending wallet withdrawals stop if its backend signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Withdrawals need the backend key's ECDSA signature; the owner can re-key it before the key holder migrates.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  name: "OpLendWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5be7ff28ae03fd76e0765b758205a3fa20347424#code
  proxy_of: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Re-key the backend signer with setBackendSigner to a key whose account stays a plain key before that account migrates.
evidence_level: source
checks:
- id: impl
  storage: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000dbec47dac7b71a00eb0bec53a5164af62b1fa546"
  says: the proxy runs the OpLendWallet code at 0xdbec47da
  for: [what, proxy_of]
- id: recover
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  line: 113
  has: require(verifySignature(opId, destination, amount, rNonce, rSignature), "Invalid signature");
  says: a redemption of the wallet's opLend needs a valid backend signature over the operation
  for: [what, evidence-1]
- id: rekey
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  lines: [44, 47]
  has: backendSigner = signer
  says: the owner alone replaces the backend signer
  for: [action, justification]
- id: owner
  call: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  fn: owner()(address)
  is: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  says: the proxy is initialized and its owner is set at the block
  for: [what, evidence-2, admin]
- id: signer
  storage: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  slot: "0x0"
  is: "0x000000000000000000000000499603a70dc410c50a435d0cd40c656bef4685fd"
  says: the backend signer stored at the block is 0x499603a7
  for: [what, evidence-2]
- id: signer-key
  code: "0x499603a70dc410c50a435d0cd40c656bef4685fd"
  is: empty
  says: the backend signer is a plain key with no code at the block
  for: [what, justification]
- id: signer-nonce
  nonce: "0x499603a70dc410c50a435d0cd40c656bef4685fd"
  is: 0
  says: the backend signer has sent no transaction, so it is presumed live
  for: [notes]
- id: admin-redeem
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  lines: [64, 70]
  has: function adminRedeem(uint256 opId, address destination, uint256 amount) public onlyOwner {
  says: the owner can move the wallet's opLend without the backend signature
  for: [what, notes]
- id: release
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  line: 119
  has: require(opLend.transfer(destination, amount), "Failed to transfer opLend");
  says: a verified redemption transfers the signed amount of the operation's opLend to the signed destination
  for: [what, evidence-1]
- id: ecrecover-only
  source: "0xdbec47dac7b71a00eb0bec53a5164af62b1fa546"
  file: OpLendWallet.sol
  line: 181
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is checked with ecrecover alone, with no ERC-1271 path
  for: [what, justification]
- id: op2
  call: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  fn: opIdToAddress(uint256)(address)
  args: [2]
  is: "0x35aa0e6b72a57965eef2dde4025f2bc73fd3d6be"
  says: operation 2 is the opLend token 0x35aa0e6b
  for: [evidence-3]
- id: op3
  call: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  fn: opIdToAddress(uint256)(address)
  args: [3]
  is: "0x030d3b11d0264ca487587a6f798057ee0832b420"
  says: operation 3 is the opLend token 0x030d3b11
  for: [evidence-3]
- id: op4
  call: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  fn: opIdToAddress(uint256)(address)
  args: [4]
  is: "0x193313eae861dca1949ff61e5f7cce487d254bba"
  says: operation 4 is the opLend token 0x193313ea
  for: [evidence-3]
- id: bal2
  call: "0x35aa0e6b72a57965eef2dde4025f2bc73fd3d6be"
  fn: balanceOf(address)(uint256)
  args: ["0x5be7ff28ae03fd76e0765b758205a3fa20347424"]
  is: 43473550000
  says: the wallet holds 43,473.55 of operation 2's opLend (6 decimals)
  for: [evidence-3]
- id: bal3
  call: "0x030d3b11d0264ca487587a6f798057ee0832b420"
  fn: balanceOf(address)(uint256)
  args: ["0x5be7ff28ae03fd76e0765b758205a3fa20347424"]
  is: 320000000000
  says: 320,000 of operation 3's
  for: [evidence-3]
- id: bal4
  call: "0x193313eae861dca1949ff61e5f7cce487d254bba"
  fn: balanceOf(address)(uint256)
  args: ["0x5be7ff28ae03fd76e0765b758205a3fa20347424"]
  is: 465000000000
  says: and 465,000 of operation 4's
  for: [evidence-3]
- id: redeemed
  logs: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  topic: "0xa18626381edd3d7a115c4a09f678bb79665034a541affcdba9fe65a1d3d107ee"
  from: 26441838
  to: 26441838
  count: 1
  says: a signed redemption of operation 4 ran through this proxy at block 26,441,838
  for: [evidence-2, notes]
- id: upgraded
  logs: "0x5be7ff28ae03fd76e0765b758205a3fa20347424"
  topic: "0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b"
  from: 26528830
  to: 26528830
  has: "dbec47dac7b71a00eb0bec53a5164af62b1fa546"
  says: the proxy was upgraded to the OpLendWallet code 0xdbec47da at block 26,528,830
  for: [notes]
- id: owner-code
  code: "0xc11f4c91a201461a22eee735e7ef6f07cdececbf"
  is: contract
  bytes: 171
  says: the owner is a 171-byte contract
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3 (Claude)"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignature compares ecrecover alone with backendSigner (OpLendWallet.sol 156-181), setBackendSigner is onlyOwner (44-47); slot 0 holds 0x499603a7, no code, at the block"
  claims: "c7a01daabcde5d73d37f0d1d9c2cc4c93a50be1d27b77f8c58eb8bc604cb0e7d"
related: []
---

## What happens

This proxy runs the OpLendWallet code: it holds opLend per operation and releases it only against a signature of the stored backend signer, a plain key at the block. If that key's account takes real code, no redemption verifies until the owner re-keys it.

## Evidence

- The [verified code](https://etherscan.io/address/0xdbec47dac7b71a00eb0bec53a5164af62b1fa546#code) requires a valid backend signature for every redemption; only the owner's setBackendSigner re-keys it.
- At block 26,590,000 the [proxy](https://etherscan.io/address/0x5be7ff28ae03fd76e0765b758205a3fa20347424) has an owner and backend signer 0x499603a7, an account with no code. A signed [redemption](https://etherscan.io/tx/0xf5c7390874905665347f04c4a7ea672f2cf8e2ebc00ea165f28694f8013d59cd) ran at block 26,441,838, under its earlier code.
- It holds the opLend tokens of three operations: 43,473.55 of [operation 2's](https://etherscan.io/token/0x35aa0e6b72a57965eef2dde4025f2bc73fd3d6be?a=0x5be7ff28ae03fd76e0765b758205a3fa20347424), 320,000 of [operation 3's](https://etherscan.io/token/0x030d3b11d0264ca487587a6f798057ee0832b420?a=0x5be7ff28ae03fd76e0765b758205a3fa20347424) and 465,000 of [operation 4's](https://etherscan.io/token/0x193313eae861dca1949ff61e5f7cce487d254bba?a=0x5be7ff28ae03fd76e0765b758205a3fa20347424).

## Reviewer notes

### Mechanism

OpLendWallet (OZ Initializable + UUPS) holds the opLend tokens of several lending operations, each registered by the owner under an opId. redeem and whitelistAndRedeem call _redeem, which requires verifySignature (an eth-signed message over opId, chain id, destination, amount and nonce, recovered with ecrecover alone and compared with backendSigner, the internal variable at storage slot 0); it then transfers the signed amount of that operation's opLend to the destination. setBackendSigner (onlyOwner) re-keys; the owner can also adminRedeem and upgrade by UUPS, but those are the owner's own acts, not the signed path users take. Because adminRedeem still moves the tokens, a migrated signer stops the signed path but locks nothing: impact liveness, INFORMATIONAL by the rubric. The finding first sat on the implementation 0xdbec47da; this proxy was upgraded to that code at block 26,528,830 and still runs it at the block. The signed path is live at the block: the signer is set and three registered operations hold opLend; its one redemption seen, at block 26,441,838, ran under the earlier code.

### Checks

- eth_getCode at block 26,590,000: 141 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xdbec47dac7b71a00eb0bec53a5164af62b1fa546
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xc11f4c91a201461a22eee735e7ef6f07cdececbf
- the verified source of 0xdbec47dac7b71a00eb0bec53a5164af62b1fa546 can upgrade: _authorizeUpgrade in OpLendWallet does not always revert
- Sourcify/Blockscout/Routescan for 0x5be7ff28ae03fd76e0765b758205a3fa20347424: verified, name ParkERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xdbec47dac7b71a00eb0bec53a5164af62b1fa546: verified, name OpLendWallet
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

- backend signer 0x499603a7: no code and nonce 0 at the block (presumed live)
- owner 0xc11f4c91: a 171-byte contract
- opLend balances are not in the price table, so value.usd is 0 and whose stays empty

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: carries the finding of the implementation's entry oplendwallet-dbec47da (removed in #1680), after the second reading on #1682 found this proxy running it.
- 2026-12-14: confirmed on #2587: holdings, the redemption at block 26,441,838 and the signer's nonce re-read at the block; the open questions answered.
