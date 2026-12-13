---
id: cybabridge-2846879f-rotate-signer-before-migrating
format: 2
title: Bridge claims stop if its signer account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  name: CybaBridge
  code: verified
  code_url: https://etherscan.io/address/0x88324b59b1369f14050abd5f37886dffc83dae77#code
  proxy_of: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  copies: 4
  family: 46d57ae6c5931a6fa6c60d5c9214a7aa
  upgradeable: 'yes'
  admin: '0xf0c6d3040e16b38de0c161e714a7efd99bd1c269'
value:
  usd: 85
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before moving the signer's account, which is also the owner, to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  file: contracts/Bridge.sol
  lines:
  - 296
  - 299
  has: hash.toEthSignedMessageHash().recover(signature) == signer,
  says: claim recovers the signature with ECDSA and requires the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-lib
  source: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with ecrecover and asks no ERC-1271
  for:
  - evidence-1
- id: setsig
  source: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  file: contracts/Bridge.sol
  lines:
  - 118
  - 120
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  file: contracts/Bridge.sol
  line: 345
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the code
  for:
  - evidence-2
  - what
- id: deposit
  source: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  file: contracts/Bridge.sol
  lines:
  - 201
  - 205
  has: address(this),
  says: convert takes users' tokens into the bridge
  for:
  - whose
- id: signer
  call: '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  fn: signer()(address)
  is: '0xf0c6d3040e16b38de0c161e714a7efd99bd1c269'
  says: the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  fn: owner()(address)
  is: '0xf0c6d3040e16b38de0c161e714a7efd99bd1c269'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0xf0c6d3040e16b38de0c161e714a7efd99bd1c269'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: network
  call: '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  fn: isValidNetwork(string,uint256)(bool)
  args:
  - CYBA
  - 6661
  is: true
  says: the claim network CYBA, chain 6661, is valid, so claim is open
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  is: 85101801
  says: the bridge holds 85.101801 USDT
  for:
  - evidence-3
  - whose
- id: cyba
  call: '0x1063181dc986f76f7ea2dd109e16fc596d0f522a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  is: 0
  says: the bridge holds no CYBA
  for:
  - notes
- id: troll
  call: '0xe8e9aa5f576a57e7703250496cef02ed5982096f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  is: 0
  says: the bridge holds no TROLLGROK
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  is: 0
  says: the bridge holds no ETH
  for:
  - notes
- id: fees
  call: '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  fn: totalFee(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: 0
  says: no USDT is recorded as fees, so the USDT held is not the operator's fees
  for:
  - whose
- id: no-withdraw
  selector: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  fn: withdraw(address,uint256)
  absent: true
  says: the implementation has no withdraw sweep
  for:
  - notes
- id: no-emergency
  selector: '0x88324b59b1369f14050abd5f37886dffc83dae77'
  fn: emergencyWithdraw(address)
  absent: true
  says: the implementation has no emergency sweep
  for:
  - notes
- id: claimtx
  tx: '0x9a6febe0ec772f44d7d4734ebb0770835c3f7d11e81ca815457d06760bcd0956'
  to: '0x2846879fed22bb77ec715e4749cd99c45a6b3198'
  ok: true
  says: a claim on this bridge succeeded at block 18,860,252
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2846879f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CybaBridge proxy 0x2846879f (ERC1967, runs the verified Bridge 0x88324b59): claim checks only an
    ECDSA signature against the stored signer 0xf0c6, which is also the owner (no code, nonce 23); no ERC-1271.
    INFORMATIONAL PQ-17 migration notice. Claims open: network CYBA/6661 valid, per-hash spent flag only, no pause;
    last of 62 claims at block 19,326,515. Fix: the owner can setSigner or upgrade through UUPS. Holds 85.101801
    USDT of users'' deposits (fees 0, so collectFees moves none); ETH, CYBA and TROLLGROK are 0. Refuter agreed;
    no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ECDSA recover == signer (Bridge.sol:296-299); setSigner/upgrade onlyOwner (118,345); signer=owner EOA; CYBA/6661 valid, no pause, so the path is live as stated"
  claims: "71f1e41f6609438b90c05d983df8652e2408dfdd89912f3201f07486d8401e78"
related: []
---

## What happens

Claims out of this bridge need an ECDSA signature from one stored key, the owner's own account; claims are open at the block. If that account moves to real code, claims stop until the owner sets a new key or upgrades the code; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x88324b59b1369f14050abd5f37886dffc83dae77#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x88324b59b1369f14050abd5f37886dffc83dae77#code) lets the owner, the same account as the signer, replace the key; the owner can also upgrade the code.
- The [bridge](https://etherscan.io/token/0xdac17f958d2ee523a2206206994597c13d831ec7?a=0x2846879fed22bb77ec715e4749cd99c45a6b3198) holds 85.101801 USDT at the block.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of CybaBridge (UUPS). claim (Bridge.sol 274-319) needs a valid network, an unspent convertHash and a signature: it hashes the claim, recovers it with OpenZeppelin ECDSA (ecrecover only, no ERC-1271) and requires the result to equal the stored signer, then pays the amount in ETH, by mint, or by transfer from the bridge. setSigner (118-120, onlyOwner) replaces the signer; _authorizeUpgrade (345, onlyOwner) lets the owner upgrade. At the block signer, owner and feeAddress are one account 0xf0c6...c269 with no code (nonce 23). Network CYBA/6661 is valid; nothing pauses claim. The owner keeps setSigner and upgrade after moving to real code, as long as its account can send calls. Other exits: collectFees moves only recorded fees (USDT fee total 0); upgrade by the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path: claim uses OpenZeppelin ECDSA.recover, which calls ecrecover only (ECDSA.sol line 139).
- Ruled out: a closed path: isValidNetwork(CYBA, 6661) is true, the code has no pause, and 62 claims ran from block 18,860,252 to 19,326,515 (dossier lead).
- Ruled out: an owner sweep: no withdraw(address,uint256) or emergencyWithdraw(address) selector in the implementation; collectFees pays only recorded fees, 0 for USDT.
- Ruled out: other tokens received: CYBA (0x1063...522a) and TROLLGROK (0xe8e9...096f) balances are 0 at the block; ETH balance is 0.
- Ruled out: a rated issue: no fixed gas amount; recovery goes through the ecrecover precompile with all gas; no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
