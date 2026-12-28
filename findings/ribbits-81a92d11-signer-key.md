---
id: ribbits-81a92d11-signer-key
format: 2
title: "Ribbits game pays refunds from its pot on one fixed ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged notary signature takes refunds from the pot; the key is fixed, but the operator can withdraw the pot."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  name: "Ribbits"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Keep the pot withdrawn, and move the game to a contract whose results are signed with a post-quantum scheme."
evidence_level: source
checks:
- id: "recover"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 25
  has: "address signer = ecrecover(prefixedHashMessage, v, r, s);"
  says: "the signer is recovered with ecrecover"
  for:
  - evidence-2
  - what
- id: "compare"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 26
  has: "require(notary == signer, \"Invalid Notarization\");"
  says: "the recovered address must equal the stored notary, else the call reverts"
  for:
  - evidence-2
  - what
- id: "notary-src"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 11
  has: "address notary = 0xF9C2Ba78aE44ba98888B0e9EB27EB63d576F261B;"
  says: "the notary is set at deployment"
  for:
  - evidence-2
  - what
- id: "notary-slot"
  storage: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  slot: "0x0"
  is: "0x000000000000000000000000f9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  says: "the notary at the block is still the one set at deployment"
  for:
  - evidence-2
- id: "spin"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 36
  has: "uint vrf = processVrfSigned(v, r, s, bytemap, nstamp, q);"
  says: "spinWheel requires a notarised signature before it mints"
  for:
  - what
  - justification
  - action
- id: "supply"
  call: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  fn: "totalSupply()(uint256)"
  is: 500
  says: "500 minted, below the 6,969 cap, so spinWheel is still open"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  fn: "owner()(address)"
  is: "0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "cost"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 15
  has: "uint256 gameCost = .0420 ether;"
  says: "a play costs 0.042 ETH"
  for:
  - what
  - notes
- id: "q-max"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 38
  has: "require(q < 21, \"Quantity too many\");"
  says: "the signed q can be up to 20"
  for:
  - what
  - notes
- id: "pay"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 41
  has: "require(gameCost.mul(a - vrf) <= msg.value, \"Insufficient funds sent\");"
  says: "the caller pays for a minus the signed q plays"
  for:
  - what
  - evidence-1
  - notes
- id: "refund"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 44
  has: "if (a > vrf) payable(msg.sender).transfer(gameCost.mul(vrf));"
  says: "when a is above the signed q, the caller is sent gameCost times q from the contract's ETH"
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: "withdraw"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 47
  has: "function withdraw() external {"
  says: "withdraw can be called by anyone"
  for:
  - evidence-3
  - justification
  - action
  - whose
  - notes
- id: "withdraw-to"
  source: "0x81a92d1177e79c2db1af829094cb7b88f538d042"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 49
  has: "payable(0x7CD96081cD428232540757809Ce32fE3AD8a4320).transfer(balance);"
  says: "withdraw sends the whole balance to the operator's fixed address"
  for:
  - evidence-3
  - justification
  - action
  - whose
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x81a92d1177e79c2db1af829094cb7b88f538d042"]
  is: 120000000000000
  says: "the contract holds 0.00012 ETH at the block, below one refund"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: spinWheel mints only on the fixed notary's ecrecover signature (StarLoop.sol 25-26), the notary slot is unchanged and 500 of 6,969 are minted; a forgery mints NFTs and takes nothing, so LOW."
  claims: "28b0a38dfe75ddec7fee0859d57bde38866ea05825d27aedfcd0a0a272fb0ffa"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok at block 26,700,000. The source lines show the refund path: a play costs 0.042 ETH, the signed q can be 20, the caller pays gameCost*(a-q) and is sent gameCost*q when a>q, so a forged notary signature takes ETH from the contract's balance. The notary is fixed (slot 0 holds the deployment value; no function writes it). withdraw, callable by anyone, sends the whole balance to the operator's fixed address, so the pot's only user takes it out without the key and the CRITICAL row's second half fails; ending the forgery needs a new deployment. MEDIUM, impact funds-loss, whose operator, as the owner's census session ruled on 2026-12-26."
  claims: "3f4a602a6dd222c0d4c6debb80b22f0f23c32e27ef0da8a966a1cdf51a957f5d"
related:
- ribbits-81a92d11-fixed-signer
---

## What happens

Ribbits sells plays for 0.042 ETH and, when one fixed notary key signs a result, sends part of the price back from the contract's ETH. A quantum attacker who derives the key signs any result: 0.042 ETH in, 0.84 ETH out per play. The operator can withdraw the pot, which held 0.00012 ETH at the block.

## Evidence

- [spinWheel](https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code) charges `gameCost * (a - q)` and sends `gameCost * q` back when `a > q`, with `q` taken from the notary's signature.
- [processVrfSigned](https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code) requires the ECDSA-recovered address to equal the notary written at deployment; no function writes it.
- [withdraw](https://etherscan.io/address/0x81a92d1177e79c2db1af829094cb7b88f538d042#code) sends the whole balance to the operator's fixed address; anyone can call it.

## Reviewer notes

### Mechanism

spinWheel calls processVrfSigned (StarLoop.sol): ecrecover of the prefixed hash of (q, bytemap, nstamp) must equal the notary, within 3 blocks of nstamp; it returns q as vrf. spinWheel then requires gameCost * (a - vrf) <= msg.value (Ribbits.sol line 41), mints a, and when a > vrf sends gameCost * vrf to the caller (line 44). With a forged q of 20 (q < 21, line 38) and a = 21, a caller pays 0.042 ETH and is sent 0.84 ETH from the contract's balance, while plays stay under MAX_PLAYS (6,969; 500 minted). withdraw (line 47), callable by anyone, sends the whole balance to 0x7CD96081cD428232540757809Ce32fE3AD8a4320 (line 49). Players settle within one spinWheel call, so the balance is the operator's own bankroll. Rated MEDIUM (exposure rubric; the owner's census session, 2026-12-26): a forged signature takes the pot and nobody can replace the notary, but the pot's only user, the operator, takes it out without the key, so the CRITICAL row's second half fails; ending the forgery needs a new deployment. Withdrawing is no fix, since the forgery stays open, and no switch that strands funds either.

### Checks

- eth_getCode at block 26,700,000: 7,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x3ed0e67a8daeb197a53d5f20ae82ad97e67998fb
- Sourcify for 0x81a92d1177e79c2db1af829094cb7b88f538d042: verified, name Ribbits
- value at block 26,700,000: 0.00012 ETH + 0 priced tokens = $0
- Ruled out: a drain today: the balance is below one refund (0.042 ETH), so a forged call reverts at the block; value does not set the rating.
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5264), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); LOW holds under R1/R2 (the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM, impact liveness to funds-loss (the owner's census session, 2026-12-26): spinWheel refunds gameCost * q from the pot on a signed q, which siriusthemaster found on #5264; the lead's #5417 confirmation had missed it.
