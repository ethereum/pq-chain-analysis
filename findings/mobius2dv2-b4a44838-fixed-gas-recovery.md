---
id: mobius2dv2-b4a44838-fixed-gas-recovery
format: 2
title: 'Mobius2Dv2: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  name: Mobius2Dv2
  project: mobius2d
  code: verified
  code_url: https://etherscan.io/address/0xb4a448387403554616eb5b50aa4c48f75243a015#code
  copies: 1
  upgradeable: 'no'
  admin: '0x853012bce9eacabc6e9047be9630a7e6b3739a7a'
value:
  usd: 10
  whose: mixed
  basis: held
activity:
  txs_90d: 6
impact: funds-loss
unfixed: third-party
action: From the owner, raise setSecondaryPrice so new rounds never request a draw or pay for failing proofs; pots
  join the next round's jackpot.
evidence_level: source
checks:
- id: project
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines: [4, 6]
  has: MOBIUS 2D
  says: the contract's own header names MOBIUS 2D and links its m2d.win website
  for: [notes, project]
- id: cb-sender
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 916
  has: require(msg.sender == oraclize_cbAddress(), "You can't do that!");
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: gas
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 843
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 681
  - 686
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - evidence-1
  - what
- id: cb
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 913
  - 925
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0) { _onRandomFailed(_queryId);
  says: every oracle callback checks the Ledger proof and treats a failure as a failed draw
  for:
  - evidence-2
  - justification
  - what
- id: failed
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 1569
  - 1571
  has: emit FailedRNGVerification(_queryId);
  says: a failed proof only emits an event; no winner is drawn
  for:
  - evidence-2
  - what
- id: draw
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 1540
  - 1546
  has: if(rnd.dailyJackpot < rnd.secondaryPrice * 4) {
  says: a daily draw is requested only when the pot reaches four times the round's secondary price
  for:
  - action
  - evidence-3
- id: roll
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 1408
  has: jackpotSeed = add(jackpotSeed, rnd.dailyJackpot);
  says: an undrawn daily pot joins the next round's jackpot seed at finalization
  for:
  - action
  - evidence-2
- id: secset
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 1275
  - 1277
  has: function setSecondaryPrice(uint newPrice) public auth { _secondaryPrice = newPrice;
  says: an authorised caller sets the secondary price
  for:
  - action
- id: secround
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 1250
  has: rnd.secondaryPrice = _secondaryPrice;
  says: each new round takes the secondary price set at its start
  for:
  - action
- id: owner
  call: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  fn: owner()(address)
  is: '0x853012bce9eacabc6e9047be9630a7e6b3739a7a'
  says: the owner, which passes the auth check
  for:
  - action
- id: ownercode
  code: '0x853012bce9eacabc6e9047be9630a7e6b3739a7a'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x853012bce9eacabc6e9047be9630a7e6b3739a7a'
  is: 132
  says: the owner has sent transactions
  for:
  - action
- id: setsim
  call: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  fn: setSecondaryPrice(uint256)()
  args:
  - '1000000000000000000000000'
  from: '0x853012bce9eacabc6e9047be9630a7e6b3739a7a'
  is: ''
  says: a simulated setSecondaryPrice from the owner succeeds
  for:
  - action
- id: no-proxy
  storage: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: latest
  call: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  fn: latestRoundID()(uint256)
  is: '18'
  says: round 18 is the latest round
  for:
  - evidence-3
- id: round
  call: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  fn: roundInfo(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - '18'
  is:
  - '0x9c898c76ac34fda2e358bccf8ac204346ed2d0fd'
  - '1000000000000000'
  - '100000000000000000'
  - '1007500000000000000'
  - '3600'
  - '472644053537641'
  - '34128810707528'
  - '1793676827'
  - '1137627023584274000'
  - '1137627023584274'
  - '682576214150564'
  - '1793763227'
  - false
  says: 'round 18: deadline 2026-11-04, not finalized, jackpot 0.00047 ETH, half the daily pot 0.000034 ETH'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb4a448387403554616eb5b50aa4c48f75243a015'
  is: '5770797260850092'
  says: ETH held at the block
  for:
  - what
  - whose
- id: devb
  call: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  fn: devBalance()(uint256)
  is: '5046881351179213'
  says: the dev share, 0.00505 ETH of the balance, is the operator's
  for:
  - what
  - whose
- id: oar
  storage: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  slot: '0x2'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the contract resolves Provable through the mainnet resolver
  for:
  - what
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
  says: Provable's first known callback sender is not a registered callback address
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender, which answered this contract, is not registered either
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
- id: cbtx
  tx: '0x1c5534ce40d439d11c0dfefce14005639c0dc5a41eea76d18118d688f66524be'
  to: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  ok: false
  says: a 2018 Provable callback to this contract (sent by 0x000042425e06...324b), which failed
  for:
  - what
- id: pending
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 913
  - 915
  has: oraclizePending = false;
  says: every callback clears the pending flag, whatever the proof gives
  for:
  - what
- id: lastdaily
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 1591
  has: rnd.lastDailyJackpot = now;
  says: only a draw moves the daily timer, so a failed draw stays due
  for:
  - what
- id: retry
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  lines:
  - 1540
  - 1546
  has: _requestRandom(0);
  says: a purchase with the draw due and nothing pending requests a new random number
  for:
  - what
- id: pay
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 952
  has: return oraclize.queryN_withGasLimit.value(price)(0, datasource, args, gaslimit);
  says: each request pays Provable's price from the contract's ETH
  for:
  - what
- id: devsub
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 1298
  has: uint value = sub(devBalance, totalPaidOraclize);
  says: oracle fees are charged to the dev share
  for:
  - what
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - '300000'
  from: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  is: '6042379346001950'
  says: a random query at the current callback gas costs this contract 0.0060 ETH
  for:
  - what
- id: cbgas
  call: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  fn: oraclizeCallbackGas()(uint256)
  is: '300000'
  says: the callback gas the requests use
  for:
  - what
- id: seed
  source: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  file: Mobius2Dv2.sol
  line: 1256
  has: rnd.jackpot = jackpotSeed;
  says: the seed becomes the next round's jackpot
  for:
  - action
- id: netname
  storage: '0xb4a448387403554616eb5b50aa4c48f75243a015'
  slot: '0x4'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the proof's network name is eth_mainnet, so the check can pass today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b4a44838-b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Mobius2Dv2: the Provable proof check gives ecrecover a fixed 3,000 gas, so under EIP-8151 every
    proof fails; each failed daily draw is re-bought by later purchases at about 0.006 ETH from the dev share and
    then users'' money; no update path (upgrade() only flags a new deployment; setSecondaryPrice switches the draw
    off). LOW -> CRITICAL PQ-14 under AGENTS.md (fixed gas, no update path), funds-loss, whose mixed. Redone with
    the refuter''s three fixes; the same refuter agreed.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mobius2Dv2.sol:4-6 names Mobius 2D; 843 fixes recovery gas, 913-925 clears pending on proof failure, and 1540-1591 retries without moving the draw timer; pinned checks hold."
  claims: "8f6ba81673c64b5c0c663c167d3bbd1ac612690f1972cc6b1eeb7d96462aac60"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mobius2d: Mobius2Dv2.sol:4 reads \"MOBIUS 2D\"; all 40 checks and the header facts hold on the node"
  claims: "c766d30df3662533c17ec08774d686bfb73d2628fed6416f9fe9663088bc771c"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled by cb-sender (line 916), gas (line 843), cb, failed, retry, pay, devsub and price (0.0060 ETH per query at 300,000 gas): re-paid fees are lost; only Provable could warm."
  claims: "a090f6a32c915d8d88f2b78eb2a0f33e06334e0cbafa69c5ba27ce1acfad6713"
related: []
---

## What happens

Mobius2Dv2's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and later buys pay 0.006 ETH per retry. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb4a448387403554616eb5b50aa4c48f75243a015#code) calls the precompile with a fixed 3,000 gas; a failed call never matches the proof's key.
- [__callback](https://etherscan.io/address/0xb4a448387403554616eb5b50aa4c48f75243a015#code) only logs a failed proof; the unpaid daily pot rolls into the next round's jackpot.
- [roundInfo](https://etherscan.io/address/0xb4a448387403554616eb5b50aa4c48f75243a015#code): round 18 ended on 2026-11-04, unfinalized, with a daily pot under 0.0001 ETH; a draw needs four times the entry price.

## Reviewer notes

### Mechanism

A purchase calls _dailyJackpot (lines 1533-1556): once a day has passed since the last draw and the round's daily pot reaches four times its secondary price, it sends a Provable random query, paid from the contract's ETH (line 952; 0.0060 ETH at today's 300,000 callback gas); the owner can also send one with _triggerOraclize. __callback (913-925) clears oraclizePending and always runs oraclize_randomDS_proofVerify__returnCode; the Ledger proof's signatures go through verifySig (line 682) and safer_ecrecover: call(3000, 1, ...) at line 843. Left cold under the amended EIP-8151, the call fails, the address read back is the input hash, the proof fails and the callback only emits FailedRNGVerification. lastDailyJackpot moves only on a draw (1591), so the draw stays due and the next purchase requests and pays again, for as long as the round runs. The fees are charged against the dev share (1298); past it they are paid with players' money. The undrawn pot joins the jackpot seed at finalization (1408) and the next round's jackpot (1256). There is no proxy and no setting that skips the proof check. At the block round 18 has ended (soft deadline 2026-11-04) unfinalized, with a daily pot of about 0.000068 ETH. Mobius resolves Provable through 0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed (slot 2); 0x000042425e06...324b answered it in 2018; the known senders are unregistered.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Team attribution: Mobius2Dv2.sol:4-6 names MOBIUS 2D and links https://m2d.win in the contract's own header.
- Ruled out: an update path: setSecondaryPrice only stops new rounds from drawing (a draw is skipped below four times the round's secondary price); it does not give the draw another randomness source, so the rating stays CRITICAL.
- Ruled out: upgrade(): it only sets a flag that stops new rounds and lets the next version pull the jackpot seed; the code here does not change.
- Ruled out: locked funds: the undrawn pot joins the next round's jackpot, players' returns leave by withdrawReturns, and the dev share by withdrawDevShare; the loss is the re-paid oracle fees.
- Ruled out: the callback sender that answered this contract: Provable's 0x000042425e06b0b1e8e20a811c91d6864608324b sent __callback here in tx 0x1c5534ce40d439d11c0dfefce14005639c0dc5a41eea76d18118d688f66524be (block 6,584,196; that transaction failed); the study's table lists 32 recoveries here up to block 6,812,266 and none later.
- Ruled out: copies: the dossier lists none, and no proxy points here.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
