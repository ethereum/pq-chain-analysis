---
id: ribbits-88de97f3-signer-key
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
  address: "0x88de97f33a442ff748e29badd502617100023a42"
  name: "Ribbits"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5"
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
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 23
  has: "require(notary == ecrecover(msgHash, v, r, s), \"Invalid Notarization\");"
  says: "the recovered address must equal the stored notary"
  for:
  - evidence-2
  - what
- id: "notarydecl"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/StarLoop.sol"
  line: 11
  has: "address notary = 0xF9C2Ba78aE44ba98888B0e9EB27EB63d576F261B;"
  says: "the notary is a state variable set at deployment; no function writes it"
  for:
  - evidence-2
  - what
- id: "spin"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 35
  has: "uint vrf = processVrfSigned(v, r, s, bytemap, nstamp, q);"
  says: "spinWheel checks the notary signature before it mints"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "devmint"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 22
  has: "require(totalMinted == 0, \"One Time Function\");"
  says: "devMint works only while nothing is minted"
  for:
  - evidence-1
  - what
- id: "supply"
  call: "0x88de97f33a442ff748e29badd502617100023a42"
  fn: "totalSupply()(uint256)"
  args: []
  is: "24"
  says: "24 tokens are minted at the block, so devMint is spent"
  for:
  - evidence-1
  - what
  - justification
  - action
- id: "notaryslot"
  storage: "0x88de97f33a442ff748e29badd502617100023a42"
  slot: "0x0"
  is: "0x000000000000000000000000f9c2ba78ae44ba98888b0e9eb27eb63d576f261b"
  says: "the notary stored at the block is 0xf9c2...261b"
  for:
  - what
- id: "owner-now"
  call: "0x88de97f33a442ff748e29badd502617100023a42"
  fn: "owner()(address)"
  is: "0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "cost"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 15
  has: "uint256 gameCost = .0420 ether;"
  says: "a play costs 0.042 ETH"
  for:
  - what
  - notes
- id: "q-max"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 37
  has: "require(q < 21, \"Quantity too many\");"
  says: "the signed q can be up to 20"
  for:
  - what
  - notes
- id: "pay"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 40
  has: "require(gameCost.mul(a - vrf) <= msg.value, \"Insufficient funds sent\");"
  says: "the caller pays for a minus the signed q plays"
  for:
  - what
  - evidence-1
  - notes
- id: "refund"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 43
  has: "if (a > vrf) payable(msg.sender).transfer(gameCost.mul(vrf));"
  says: "when a is above the signed q, the caller is sent gameCost times q from the contract's ETH"
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: "withdraw"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 46
  has: "function withdraw() external onlyOwner {"
  says: "withdraw can be called by only the owner"
  for:
  - evidence-3
  - justification
  - action
  - whose
  - notes
- id: "withdraw-to"
  source: "0x88de97f33a442ff748e29badd502617100023a42"
  file: "/Users/ryanhickman/Documents/GIT/puzlmart/contracts/Ribbits.sol"
  line: 48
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
  args: ["0x88de97f33a442ff748e29badd502617100023a42"]
  is: 0
  says: "the contract holds 0 ETH at the block, below one refund"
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
  note: "tools/verify_card.py, another model, from --prepare: spinWheel requires ecrecover to equal the fixed notary (StarLoop.sol 23), devMint is spent (24 minted) and no function writes the notary; a forgery only mints NFTs, so LOW."
  claims: "5d97225446f1f7e4b295227ada83f8e07c23273be161e9c2b3f44f7776e91e72"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok at block 26,700,000. The source lines show the refund path: a play costs 0.042 ETH, the signed q can be 20, the caller pays gameCost*(a-q) and is sent gameCost*q when a>q, so a forged notary signature takes ETH from the contract's balance. The notary is fixed (slot 0 holds the deployment value; no function writes it). withdraw, callable by only the owner, sends the whole balance to the operator's fixed address, so the pot's only user takes it out without the key and the CRITICAL row's second half fails; ending the forgery needs a new deployment. MEDIUM, impact funds-loss, whose operator, as the owner's census session ruled on 2026-12-26."
  claims: "5ab4c32315fe8d7936bdd86d5e98f4875da8347c75ec215809c880e372d0742b"
related:
- ribbits-88de97f3-fixed-signer
---

## What happens

Ribbits sells plays for 0.042 ETH and, when one fixed notary key signs a result, sends part of the price back from the contract's ETH. A quantum attacker who derives the key signs any result: 0.042 ETH in, 0.84 ETH out per play. The operator can withdraw the pot, which held 0 ETH at the block.

## Evidence

- [spinWheel](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) charges `gameCost * (a - q)` and sends `gameCost * q` back when `a > q`, with `q` taken from the notary's signature.
- [processVrfSigned](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) requires the ECDSA-recovered address to equal the notary written at deployment; no function writes it.
- [withdraw](https://etherscan.io/address/0x88de97f33a442ff748e29badd502617100023a42#code) sends the whole balance to the operator's fixed address; only the owner can call it.

## Reviewer notes

### Mechanism

spinWheel calls processVrfSigned (StarLoop.sol): ecrecover of the prefixed hash of (q, bytemap, nstamp) must equal the notary, within 3 blocks of nstamp; it returns q as vrf. spinWheel then requires gameCost * (a - vrf) <= msg.value (Ribbits.sol line 40), mints a, and when a > vrf sends gameCost * vrf to the caller (line 43). With a forged q of 20 (q < 21, line 37) and a = 21, a caller pays 0.042 ETH and is sent 0.84 ETH from the contract's balance, while plays stay under MAX_PLAYS (6,969; 24 minted). withdraw (line 46), callable by only the owner, sends the whole balance to 0x7CD96081cD428232540757809Ce32fE3AD8a4320 (line 48). Players settle within one spinWheel call, so the balance is the operator's own bankroll. Rated MEDIUM (exposure rubric; the owner's census session, 2026-12-26): a forged signature takes the pot and nobody can replace the notary, but the pot's only user, the operator, takes it out without the key, so the CRITICAL row's second half fails; ending the forgery needs a new deployment. Withdrawing is no fix, since the forgery stays open, and no switch that strands funds either.

### Checks

- eth_getCode at block 26,700,000: 7,050 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xea32a9c1d0ffae2b168c6f64843dabd72df8eac5
- Sourcify for 0x88de97f33a442ff748e29badd502617100023a42: verified, name Ribbits
- value at block 26,700,000: 0 ETH + 0 priced tokens = $0
- Ruled out: a drain today: the balance is below one refund (0.042 ETH), so a forged call reverts at the block; value does not set the rating.
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5264), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); LOW holds under R1/R2 (the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM, impact liveness to funds-loss (the owner's census session, 2026-12-26): spinWheel refunds gameCost * q from the pot on a signed q, which siriusthemaster found on #5264; the lead's #5417 confirmation had missed it.
