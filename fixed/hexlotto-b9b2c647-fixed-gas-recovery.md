---
id: hexlotto-b9b2c647-fixed-gas-recovery
format: 2
title: HexLotto's fixed 3,000-gas recovery stops every prize draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas to the precompile is fixed in code, with no proxy or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  name: HexLotto
  code: verified
  code_url: https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code
  copies: 1
  upgradeable: 'no'
  admin: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Trigger finishYearly, and after lowering the minimum pot, finishThreeYearly, before EIP-8151; draws pay
  only if Provable answers again.
evidence_level: source
checks:
- id: gas
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1274
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1139
  - 1144
  has: (address(uint160(uint256(keccak256(_pubkey)))) == signer)
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2120
  has: require(msg.sender == provable_cbAddress());
  says: the draw is completed only by the oracle's callback
  for:
  - what
- id: revert
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2129
  has: revert("Proof verification failed.");
  says: a failed proof reverts the whole callback
  for:
  - evidence-2
  - what
- id: pay-y
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2069
  has: require(ERC20(token).transfer(yearlyWinner, prizeAmount), "Transfer failed");
  says: the yearly pot is paid to a winner
  for:
  - evidence-2
  - what
- id: pay-3
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 2101
  has: require(ERC20(token).transfer(threeYearlyWinner, threeYearlyPot), "Transfer failed");
  says: the three-yearly pot is paid to a winner
  for:
  - evidence-2
  - what
- id: entry
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1805
  - 1806
  has: threeYearlyPot += quantities[5];
  says: the pots are filled from players' ticket purchases
  for:
  - whose
- id: pots-y
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1826
  has: require(ERC20(token).transferFrom(msg.sender, address(this), quantity), "Transfer failed.");
  says: a ticket buyer pays HEX into the contract
  for:
  - whose
- id: pots-3
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1805
  has: yearlyPot += quantities[4];
  says: the yearly pot takes a share of each purchase
  for:
  - whose
- id: yp
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: yearlyPot()(uint256)
  is: '3780000000000'
  says: 'yearly pot: 37,800 HEX'
  for:
  - action
  - what
  - whose
- id: tp
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: threeYearlyPot()(uint256)
  is: '945000000000'
  says: 'three-yearly pot: 9,450 HEX'
  for:
  - action
  - what
  - whose
- id: h2
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: hex2amount()(uint256)
  is: '945000000000'
  says: 'HEX2 share: 9,450 HEX'
  for:
  - whose
- id: hexbal
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  is: '5670000000000'
  says: the contract holds 56,700 HEX, the pots plus the HEX2 share
  for:
  - whose
- id: fy
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 2052
  - 2058
  has: provableRandomNumber(4);
  says: anyone can start the yearly draw once its conditions hold
  for:
  - action
- id: f3
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 2085
  - 2090
  has: require(threeYearlyPot >  minimumPotAmount, "3 yearly pot needs to be higher before game can finish");
  says: the three-yearly draw needs its pot above the minimum
  for:
  - action
- id: setmin
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1738
  - 1740
  has: minimumPotAmount = amount;
  says: the owner sets the minimum pot
  for:
  - action
- id: minpot
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: minimumPotAmount()(uint256)
  is: '2550000000000'
  says: 'minimum pot: 25,500 HEX'
  for:
  - action
- id: owner
  call: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  fn: owner()(address)
  is: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  says: the owner
  for:
  - action
- id: owner-eoa
  code: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: empty
  says: the owner is a key without code
  for:
  - action
- id: owner-nonce
  nonce: '0x285ee70ca0caa154f1fb3c2002e9876e2057b98d'
  is: 133
  says: the owner key has sent transactions
  for:
  - action
- id: no-proxy
  storage: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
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
- id: ledger
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  line: 1171
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the proof's last signature is checked against the Ledger key fixed in the code, known to any sender in advance
  for:
  - notes
- id: v-both
  source: '0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24'
  file: HexLotto.sol
  lines:
  - 1139
  - 1143
  has: (sigok, signer) = safer_ecrecover(_tosignh, 28, sigr, sigs);
  says: each signature is recovered with v 27 and, if that misses, v 28, both computable from the proof
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b9b2c647, the row's refuter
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
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: Provable's callback sender (check cb) warms the proof's recovered addresses (the Ledger key, the app key and the session key, each v candidate: checks ledger, v-both) with an access list, so the fixed 3,000-gas recovery (gas) costs 3,000 and the proof passes; a failed proof only reverts the callback (revert)."
related: []
---

## What happens

HexLotto's pot callback checks its oracle proof with a 3,000-gas recovery. Under EIP-8151 every proof fails and the pots stay locked. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) reverts on a failed proof; only its success branch pays a pot to a winner.

## Reviewer notes

### Mechanism

__callback (line 2113) requires the oracle's callback sender (line 2120) and reverts with 'Proof verification failed.' when provable_randomDS_proofVerify__returnCode is not 0 (lines 2122-2129). That check reaches verifySig, which compares the address returned by safer_ecrecover with the address of the expected key (lines 1139-1144); safer_ecrecover calls the precompile with call(3000, 1, ...) at line 1274. Under EIP-8151 a recovery costs at least 3,200 gas, so the call fails, verifySig returns false and every callback reverts. The pots are paid only in the success branch (pickYearlyWinner line 2069, pickThreeYearlyWinner line 2101, and the other tiers). At block 26,438,999 the contract holds 56,700 HEX: yearlyPot 37,800, threeYearlyPot 9,450 and hex2amount 9,450, all funded from players' ticket purchases (entry, lines 1826 and 1801-1806). The yearly draw is open (pot above the minimum, 70 entries, last draw in 2020), the three-yearly pot is below the minimum the owner can lower. The owner 0x285ee70c... has no code and nonce 133.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: another path that pays the pots: outside the callback HEX leaves only in entry (owner's and dev wallet's shares of the new tickets, lines 1791 and 1799) and through distributeToHex2 (line 1921), which hands hex2amount to the HEX2 contract; neither reads the prize pots.
- Ruled out: an update path: the EIP-1967 slot is empty and the tool reads the contract as not upgradeable; setGasAmounts changes only the callback's gas limit, not the 3,000 given to the precompile.
- Ruled out: the contract's 0.0073 ETH: it pays oracle fees when a draw starts and is not the players' money.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: the callback sender warms the proof's signers, so the 3,000-gas recovery passes, and a failed proof only reverts.
