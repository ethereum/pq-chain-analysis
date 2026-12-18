---
id: hexlotto-51a46d6f-fixed-gas-recovery
format: 2
title: 'HEXLOTTO: only Provable''s sender could warm its 3,000-gas check'
status: confirmed
severity: CRITICAL
justification: Only Provable's callback sender can warm the signer for the fixed 3,000 gas; players cannot, so the check stays
  cold.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  name: HEXLOTTO
  code: verified
  code_url: https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code
  copies: 1
  upgradeable: 'no'
  admin: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Tell players not to bet: a draw pays only if Provable answers again and warms the signer; the code cannot change.'
evidence_level: source
checks:
- id: gas
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 1272
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 1137
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: proof signatures are recovered through safer_ecrecover
  for:
  - what
- id: cb
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 2090
  has: require(msg.sender == provable_cbAddress());
  says: the callback accepts only the Provable sender
  for:
  - justification
  - what
- id: revert
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 2099
  has: revert("Proof verification failed.");
  says: a failed proof reverts the callback
  for:
  - evidence-2
  - what
- id: pick
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 2105
  has: pickHourlyWinner(generateRandomNumber(_result));
  says: draws run only in the success branch
  for:
  - evidence-2
  - what
- id: pay
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 1934
  has: require(ERC20(token).transfer(hourlyWinner, winnings), "transfer failed");
  says: the pot is paid in HEX to the winner
  for:
  - evidence-2
  - what
- id: zero
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 1939
  has: hourlyPot = 0;
  says: the pot is cleared only after the draw
  for:
  - what
- id: entry
  source: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  file: HEXLOTTO.sol
  line: 1797
  has: hourlyPot += quantities[0];
  says: players' ticket HEX fills the pots
  for:
  - whose
- id: pot
  call: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  fn: hourlyPot()(uint256)
  is: '3450000000000'
  says: hourly pot holds 34,500 HEX
  for:
  - whose
- id: bal
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  is: '4200000000000'
  says: the contract holds 42,000 HEX, the sum of the four pots
  for:
  - what
  - whose
- id: no-proxy
  storage: '0x51a46d6f029bd7da36b16ea78baca80b2c447059'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-51a46d6f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: call(3000,1,...) at HEXLOTTO.sol:1272; __callback requires provable_cbAddress (:2090) and reverts on a failed proof (:2099); players lose and cannot warm the signer"
  claims: "707c9d1a5248d19071c69ba49d0a9d4dcf616af84fc1d38b78458c5a4867d61a"
related: []
---

## What happens

HEXLOTTO's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and 42,000 HEX in its pots stays. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code) reverts on a failed proof; only the success branch pays a pot to its winner.

## Reviewer notes

### Mechanism

__callback (line 2083) requires the Provable callback sender (line 2090) and reverts when provable_randomDS_proofVerify__returnCode reports a failed proof (line 2099). The proof's signatures are recovered in verifySig (lines 1137-1142) through safer_ecrecover, whose call(3000, 1, ...) at line 1272 gives the precompile a constant 3,000 gas. Under the amended EIP-8151 a cold signer costs 5,900 gas, so unless the callback's sender warms it the call fails, the proof never verifies and every callback reverts. Only the success branch calls pickHourlyWinner and its siblings, which transfer the pot in HEX to the winner (line 1934) and zero it (line 1939). entry (line 1809) adds players' HEX to the pots (line 1797). At block 26,438,999 the four pots sum to 4.2e12 (42,000 HEX), equal to the contract's HEX balance. The contract was last used in 2020 and waits on a callback that the oracle's known senders have not sent since January 2022.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another path paying the pots: distributeToHex2 sends hex2amount (0 at the block, lines 1764-1766); owner functions only set gas amounts, ticket price and minimum pot (lines 1708-1740); the source has no ETH or HEX withdrawal other than the winner transfers.
- Ruled out: an update path: no EIP-1967 implementation slot, verified plain contract.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
