---
id: mzt1-0bc14638-fixed-gas-recovery
format: 2
title: 'Mizhen Game One: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  name: MZT1
  project: mizhen
  code: verified
  code_url: https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 81
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Tell players not to bet: a draw pays only if Provable answers again and warms the signer; the code cannot change.'
evidence_level: source
checks:
- id: project
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 20
  has: Mizhen Team
  says: the contract's own header names the Mizhen Team
  for: [notes, project]
- id: cb-sender
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1534
  has: require(msg.sender == oraclize_cbAddress());
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: gas
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1186
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1025
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1530
  has: function __callback(bytes32 queryId, string result, bytes proof)
  says: the oracle callback runs the draw
  for:
  - what
- id: skip
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1546
  has: if (oraclize_randomDS_proofVerify__returnCode(queryId, result, proof) != 0) {
  says: a failed proof takes the empty branch
  for:
  - evidence-2
  - what
- id: open
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 1561
  has: winnerCheck(now);
  says: only the passed-proof branch calls winnerCheck
  for:
  - evidence-2
  - what
- id: potopen
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 2081
  has: potOpen(_profitToDistributeTotal);
  says: winnerCheck opens the pot
  for:
  - what
- id: share
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 2429
  has: winningPerShare_[i] = SafeMath.add(winningPerShare_[i], winningPerShareNew_[i]);
  says: the winners' dividends grow only in the pot opening
  for:
  - what
- id: guessline
  source: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  file: MZT1.sol
  line: 2021
  has: _totalProfitPot = SafeMath.add(_totalProfitPot, _taxedEthereum);
  says: players' color bets fill the pot
  for:
  - whose
- id: pot
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: _totalProfitPot()(uint256)
  is: '40500000000000000'
  says: pot of 0.0405 ETH
  for:
  - what
  - whose
- id: boss
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: payoutsTo(address)(int256)
  args:
  - '0x16d29707a5f507f9252ae5b7fc5e86399725c663'
  is: '2250000000000000'
  says: fees owed to the MZBoss address
  for:
  - whose
- id: community
  call: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  fn: payoutsTo(address)(int256)
  args:
  - '0x43e8587acce957629c9fd2185dd700dcdde1dd1e'
  is: '2250000000000000'
  says: fees owed to the community address
  for:
  - whose
- id: no-proxy
  storage: '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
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
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bc146385d4a1b64bf214279d7b84784f1ade72b'
  is: '45000000000000000'
  says: the contract holds 0.045 ETH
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
- who: r-0bc14638, the row's refuter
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
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MZT1.sol:20 names Mizhen Team; 1186 fixes recovery gas, 1546-1561 gates winnerCheck on proof success, and 2081 opens the pot; pinned reads confirm the pot and credited fees."
  claims: "0a309643400fe60bd56a0e62dd7c1431501b7b94ab0741931c42c01c0aa72e4f"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mizhen: MZT1.sol:20 reads \"Mizhen Team\"; all 24 checks and the header facts hold on the node"
  claims: "11ad97b56cb3e7371e9db8b9db0161ffd7bfb7c1d939a1a0e28dc73ca258feda"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by cb-sender (line 1534), gas (line 1186), skip, open, potopen, pot (0.0405 ETH) and bal (0.045 ETH): players' pot stays shut; only Provable's sender could warm."
  claims: "1d4ba09f99566502e26e8698d2413511fbc149388a571d07e2d1abb03c0bb190"
related: []
---

## What happens

Mizhen Game One's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and its 0.0405 ETH pot stays shut. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x0bc146385d4a1b64bf214279d7b84784f1ade72b#code) does nothing on a failed proof; only a passed proof reaches winnerCheck, which opens the pot.

## Reviewer notes

### Mechanism

guessColor adds each bet, after a 10% fee, to _totalProfitPot (line 2021) and books the fees to the MZBoss and community addresses in payoutsTo_. __callback (line 1530) checks the Oraclize sender, then runs oraclize_randomDS_proofVerify__returnCode (line 1546); a failed proof leaves the empty branch and changes nothing. That proof check recovers the Ledger proof's signatures through verifySig (line 1025 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1186, a constant 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, no proof verifies. Only a passed proof can call winnerCheck (line 1561), whose potOpen (line 2081) pays the fees out (lines 2099-2100) and raises winningPerShare_ (line 2429), the only source of the dividends that withdraw pays. At block 26,438,999 the contract holds 0.045 ETH: a pot of 0.0405 ETH from players and 0.00225 ETH owed to each of the MZBoss and community addresses. No query is pending (sendRandomRequest true); the next guessColor asks the oracle again, so the game is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Team attribution: MZT1.sol:20 names the Mizhen Team, following the description of this game as part of the Mizhen family.
- Ruled out: an administrator path out: administrators set names, times, gas fees and extension addresses; no administrator function moves ETH, and extendFunctionUpdate writes only block data.
- Ruled out: other payouts: setColor and buyBlock credit block owners from the new payment, not from the existing pot; withdraw pays only dividendsOf, which grows from winningPerShare_ after a pot opening or from those block payments, and no block is painted (paintedBlockNumber 0).
- Ruled out: an update path for the gas: the contract is no proxy and the gas is a literal in safer_ecrecover; setGasFee sets only the oracle's callback gas and price.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
