---
id: betpool-56f50415-rotate-signer-before-migrating
format: 2
title: NIGHTSHIFT bet pool stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first. No signer
  is set yet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  name: BetPool
  project: nightshift
  code: verified
  code_url: https://etherscan.io/address/0x56f50415a38ab2a125faaff50e2422e4a81f39de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a signer whose account has no real code, and replace it with setSigner before that account takes real
  code.
evidence_level: source
checks:
- id: verify
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  lines:
  - 451
  - 456
  has: if (err != ECDSA.RecoverError.NoError || recovered != s) revert InvalidSignature();
  says: _verify reverts unless a signer is set and the ECDSA recovery equals it
  for:
  - evidence-1
  - justification
  - what
- id: v-market
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  line: 218
  has: _verify(keccak256(abi.encode(MARKET_TYPEHASH, marketId, token, closesAt, game)), signature);
  says: createMarket needs the signer's signature
  for:
  - what
- id: v-bet
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  lines:
  - 258
  - 261
  has: keccak256(abi.encode(TICKET_TYPEHASH, marketId, msg.sender, side, amount, weightBps, expiry, nonce)),
  says: bet needs a ticket signed by the signer
  for:
  - what
- id: v-settle
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  line: 300
  has: _verify(keccak256(abi.encode(OUTCOME_TYPEHASH, marketId, outcome, deadline)), signature);
  says: settle needs the signer's signed outcome
  for:
  - what
- id: setsigner
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  lines:
  - 170
  - 174
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner sets the signer to any non-zero address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: renounce
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  lines:
  - 195
  - 197
  has: revert RenounceDisabled();
  says: ownership cannot be renounced
  for:
  - notes
- id: expire
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  lines:
  - 318
  - 327
  has: m.refundable = true;
  says: anyone can make an unsettled market refundable 24 hours after closesAt
  for:
  - notes
- id: refund
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  line: 465
  has: if (m.refundable) return p.amountA + p.amountB;
  says: a refundable market pays each bettor's stakes back
  for:
  - notes
- id: server
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  line: 97
  has: /// @notice The NIGHTSHIFT result signer; zero until the owner sets it.
  says: the signer is NIGHTSHIFT's own result signer, set by the owner
  for:
  - action
- id: team
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: src/BetPool.sol
  line: 14
  has: /// @notice Live (in-play) pari-mutuel betting pools for NIGHTSHIFT skill games and the Agent Arena.
  says: the verified source names NIGHTSHIFT as the team
  for:
  - project
- id: zero
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: lib/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: ecr
  source: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  file: lib/openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover with no gas amount
  for:
  - what
- id: no1271
  selector: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: signer
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set at the block
  for:
  - action
  - justification
  - what
- id: notset
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  data: '0x5194306f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7000000000000000000000000000000000000000000000000000000006afd1d97000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc322e327'
  says: a well-formed createMarket for IMD closing an hour after the block reverts with SignerNotSet
  for:
  - justification
  - what
- id: paused
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - notes
- id: owner
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: owner()(address)
  is: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: owner-code
  code: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5'
  is: 229
  says: the owner's nonce is 229 at the block, so its key has signed
  for:
  - action
  - evidence-2
  - justification
- id: imd-const
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: IMD()(address)
  is: '0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7'
  says: the IMD token the pool accepts
  for:
  - what
- id: shift-const
  call: '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  fn: SHIFT()(address)
  is: '0xe5e58e53d0bb204aa62c995a6c8cc8a48e60c3ac'
  says: the SHIFT token the pool accepts
  for:
  - what
- id: imd
  call: '0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  is: 0
  says: the pool holds no IMD
  for:
  - what
- id: shift
  call: '0xe5e58e53d0bb204aa62c995a6c8cc8a48e60c3ac'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  is: 0
  says: the pool holds no SHIFT
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56f50415a38ab2a125faaff50e2422e4a81f39de'
  is: 0
  says: the pool holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-56f50415, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NIGHTSHIFT BetPool 0x56f50415: createMarket (line 218), bet (258-261) and settle (300) call _verify
    (451-456), which needs OpenZeppelin tryRecover of an EIP-712 digest to equal one stored signer. It has no ERC-1271
    path. Under EIP-8151 a signer with real code recovers as zero, which tryRecover reports as InvalidSignature,
    so all three calls revert until the owner rotates the key. setSigner is onlyOwner and renounceOwnership reverts.
    Owner 0x6c4c78f2 is an account with an EIP-7702 delegation, nonce 229 at block 26438999. signer() is zero, so
    createMarket reverts with SignerNotSet. Not paused; holds no ETH, IMD or SHIFT. Dormant. Unsettled markets become
    refundable through expire 24h after closesAt, with no signature. INFORMATIONAL, PQ-17 liveness (rotate signer
    before migrating). A refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm dormant ECDSA-only market, bet and settlement paths, owner signer rotation and zero ETH/IMD/SHIFT balances; no duplicate exists."
  claims: "35393dafee3f324170b3ca2e2062e8681541b7612dfa3f7c214f3eadd9324b67"
related: []
---

## What happens

This betting pool opens markets, takes bets and settles only on ECDSA signatures from one stored signer the owner sets. No signer is set yet, so it is dormant and holds no ETH, IMD or SHIFT. If that signer's account takes real code, these calls fail until the owner sets a new key.

## Evidence

- [_verify](https://etherscan.io/address/0x56f50415a38ab2a125faaff50e2422e4a81f39de#code) requires ECDSA to recover the stored signer; setSigner, owner only, replaces it.
- The [owner](https://etherscan.io/address/0x6c4c78f2c3bdf4c4318fe305fb1c8bc1694d19b5) is an account with an EIP-7702 delegation, whose nonce is 229.

## Reviewer notes

### Mechanism

createMarket (line 218), bet (lines 258-261) and settle (line 300) each call _verify (lines 451-456), which reverts with SignerNotSet while signer is zero, recovers the EIP-712 digest with OpenZeppelin tryRecover and reverts with InvalidSignature unless the recovery equals the stored signer. Under EIP-8151 ecrecover returns zero for a signer with real code; tryRecover reports a zero recovery as InvalidSignature (ECDSA lines 148-150), so all three calls revert; an EIP-7702 delegation still recovers. setSigner (lines 170-174, onlyOwner) installs any non-zero signer; renounceOwnership always reverts (lines 195-197). Markets that cannot be settled can be expired by anyone 24 hours after closesAt (lines 318-327), and bettors then claim their stakes back (line 465). At block 26,438,999 signer() is zero and a well-formed createMarket reverts with SignerNotSet; paused is false; the owner 0x6c4c...19b5 has an EIP-7702 delegation and nonce 229, with no pending owner. The pool holds no ETH, no IMD and no SHIFT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify compares only the ECDSA recovery with signer (lines 451-456), and the code has no isValidSignature selector.
- Ruled out: a closed path: signer is unset, but the owner, an account with an EIP-7702 delegation whose nonce is 229, can set one with setSigner and renounceOwnership is disabled, so the pool is dormant, not closed.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover with no gas argument (ECDSA line 148).
- Ruled out: locked funds: bets in a market nobody can settle become refundable through expire 24 hours after closesAt, with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
