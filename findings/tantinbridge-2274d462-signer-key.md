---
id: tantinbridge-2274d462-signer-key
format: 2
title: "TantinBridge takes its fee price on one forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging the price only lowers a sender's fee; its admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2274d46263e29b24e0812e79590807dc838e7d11"
  name: "TantinBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2274d46263e29b24e0812e79590807dc838e7d11#code
  proxy_of: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x54d4f6322ead19b103578029c42d41346ff2a58c"
value:
  usd: 652
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the bridge to check prices with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  line: 332
  has: "address recoverAddress = messageHash.toEthSignedMessageHash().recover("
  says: "checkPriceSignature recovers a signer with ECDSA"
  for:
  - what
  - evidence-1
  - action
- id: "match"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  line: 336
  has: "return recoverAddress == serverAddress;"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - what
  - evidence-1
  - justification
- id: "no-1271"
  bytecode: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "setter"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  line: 47
  has: "function adminSetEnv"
  says: "adminSetEnv changes the signer"
  for:
  - evidence-2
  - justification
- id: "signer"
  call: "0x2274d46263e29b24e0812e79590807dc838e7d11"
  fn: "serverAddress()(address)"
  is: "0x057875cc90ff3f56d1bcb0b60a98780b744c1c47"
  says: "The signer it keeps in storage is 0x057875cc90ff3f56d1bcb0b60a98780b744c1c47 at the block"
  for:
  - what
- id: "up-admin"
  storage: "0x2274d46263e29b24e0812e79590807dc838e7d11"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000054d4f6322ead19b103578029c42d41346ff2a58c"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0x54d4f6322ead19b103578029c42d41346ff2a58c"
  fn: "owner()(address)"
  is: "0xa73e791acb77f9b7843d97e8ad34f0c1c71f45f8"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
- id: "locks-in"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  lines: [151, 155]
  has: "address(this),"
  says: "a deposit of a token that is not burnable locks the sender's tokens in the bridge"
  for:
  - whose
- id: "fee-out"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  lines: [157, 161]
  has: "feeAddress,"
  says: "the fee goes straight to the fee address, so the bridge keeps users' locked deposits"
  for:
  - whose
  - notes
- id: "fee-from-price"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  lines: [131, 132]
  has: "depositData.feeAmount = ((depositData.fee * decimal * 1e6) /"
  says: "the fee is divided by the signed price"
  for:
  - what
  - justification
- id: "execute-role"
  source: "0x40b77fec326b2a3b3474d035048a21ec22bcb923"
  file: "contracts/TantinBridge.sol"
  lines: [205, 214]
  has: ") public onlyRole(BRIDGE_ROLE) {"
  says: "execute, which pays transfers in, takes only the bridge role's call"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkPriceSignature recovers the price signer with ECDSA (TantinBridge.sol:332) and only sets the fee; execute is onlyRole(BRIDGE_ROLE); the fee leaves at once"
  claims: "ff79d5e6ce5f4632aebb1755a95c26df991e326943a5b03b10f57562e97c33aa"
related:
- tantinbridge-2274d462-rotate-signer-before-migrating
---

## What happens

This bridge charges a fee for a transfer out from a price signed with ECDSA by one stored key. A quantum attacker who derives that key can sign a false price and pay almost no fee. Transfers in are paid by a separate path that doesn't use this signature.

## Evidence

- [checkPriceSignature](https://etherscan.io/address/0x40b77fec326b2a3b3474d035048a21ec22bcb923#code) recovers the price's signer with ECDSA and requires the stored key.
- An admin can [change the key](https://etherscan.io/address/0x40b77fec326b2a3b3474d035048a21ec22bcb923#code), which still signs with ECDSA.

## Reviewer notes

### Mechanism

deposit (TantinBridge.sol 103) checks checkPriceSignature (324) before it takes the tokens and the fee. execute, which pays transfers in, is onlyRole(BRIDGE_ROLE) and checks no price signature. Rated LOW (exposure rubric): the check guards only the fee.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x40b77fec326b2a3b3474d035048a21ec22bcb923
- EIP-1967 admin slot at block 26,700,000: 0x54d4f6322ead19b103578029c42d41346ff2a58c
- Sourcify and Etherscan (a Similar Match only) for 0x2274d46263e29b24e0812e79590807dc838e7d11: not verified; Etherscan shows only a Similar Match of 0x93ac7c248b80dcfe853dd7328f627aee17064485, a lead
- Etherscan for 0x40b77fec326b2a3b3474d035048a21ec22bcb923: verified, name TantinBridge
- value at block 26,700,000: 0.15 ETH + 3 priced tokens = $652
- Ruled out: a payout on this signature: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards on deposit at the block: a price signed in the last 600 seconds, the sender not blacklisted, a registered resource; no pause flag is read (it is commented out). The path is live.
- whose: the fee goes straight to feeAddress; what the bridge keeps is users' locked deposits.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards and whose checked; LOW kept (exposure rubric: the check guards only the fee).
