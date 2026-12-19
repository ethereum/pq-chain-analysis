---
id: ethereumpot-5a13caa8-fixed-gas-recovery
format: 2
title: 'EthereumPot: only Provable''s sender could warm its 3,000-gas check'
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
  address: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  name: EthereumPot
  code: verified
  code_url: https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Tell players not to join new pots: nothing can change the proof check; winnings already credited stay withdrawable.'
evidence_level: source
checks:
- id: gas
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 973
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover calls the precompile with a fixed 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb-sender
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 1078
  has: if(msg.sender != oraclize_cbAddress()) throw;
  says: only Provable's callback address may deliver the draw
  for:
  - justification
  - what
- id: sigcmp
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 814
  has: if (address(sha3(pubkey)) == signer) return true;
  says: verifySig accepts only when the recovered address matches the expected public key
  for:
  - what
- id: step5
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 914
  has: checkok = verifySig(sha256(tosign1), sig1, sessionPubkey);
  says: the proof check recovers the session key's signature on every callback
  for:
  - what
- id: revert
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 861
  has: if (proofVerified == false) throw;
  says: a failed proof makes the callback's modifier revert
  for:
  - what
- id: cb
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 1075
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId,
    _result, _proof)
  says: __callback, gated by the proof-verify modifier, is the only function that announces and credits a winner
  for:
  - what
- id: credit
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 1091
  has: balances[winnerAddress] += amountWon;
  says: the winner's balance is credited only inside __callback
  for:
  - action
  - evidence-2
  - whose
- id: withdraw
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 1065
  has: if(balances[msg.sender] > 0) {
  says: withdrawBalance pays only an address's own already-credited balance
  for:
  - action
  - evidence-2
  - whose
- id: joinpot
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 1122
  has: if(now > endTime) throw;
  says: joinPot is what players use to enter a pot, closed once endTime passes
  for:
  - action
  - whose
- id: update
  source: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  file: EthereumPot.sol
  line: 1178
  has: update();
  says: rewardWinner starts a new draw once two or more players have joined
  for:
  - notes
- id: players
  call: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  fn: getPlayers()(address[])
  is:
  - '0x2A3Ce3854762e057BA8296f4Ec18697D69140e1E'
  - '0x746F78f593A70ff1aF9a5e3Cfd8ecA5938E60a27'
  says: two addresses are in the open pot
  for:
  - what
- id: slots
  call: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  fn: potSize()(uint256)
  is: 3
  says: the open pot has 3 tickets, matching potSize
  for:
  - what
- id: endtime
  call: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  fn: getEndTime()(uint256)
  is: 1752311543
  says: the open pot's end time has already passed at the block
  for:
  - notes
- id: noproxy
  storage: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: noupgrade
  selector: '0x5a13caa82851342e14cd2ad0257707cddb8a31b7'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - evidence-3
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - evidence-3
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - evidence-3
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
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (line 1078) and gas (line 973) show only Provable's sender can warm the 3,000-gas check; the stakes sentence now adds 'unless Provable's sender answers and warms the signer'"
  claims: "05c54e1850a8f42fdf9a6e22edca5027690afcaa4836b13686a89b94dec8053b"
related: []
---

## What happens

EthereumPot's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and a pending draw never settles. Provable's known senders are silent since early 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code) gives the proof's signature check a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x5a13caa82851342e14cd2ad0257707cddb8a31b7#code) only credits the winner and fee inside the proof-gated block; nothing else pays a pending pot.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither of its two known callback senders, both unregistered at the block.

## Reviewer notes

### Mechanism

joinPot (line 1120) accepts ETH while now <= endTime. rewardWinner (line 1161), callable by anyone once now > endTime, sets locked = true and, since two addresses already joined (addresses.length != 1), calls update() (line 1178), requesting an Oraclize random-number query. Only __callback (line 1075), gated by the oraclize_randomDS_proofVerify modifier, can answer it: the modifier (line 861) throws unless oraclize_randomDS_proofVerify__main returns true, which calls verifySig (step 5, line 914) on the session key's signature over the result. verifySig calls safer_ecrecover, whose inline assembly (line 973) does call(3000, 1, ...): a fixed 3,000 gas. Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the CALL fails, the recovered address never matches, verifySig returns false and the modifier throws: the callback always reverts. balances[winnerAddress] (line 1091) is credited only inside that callback, and withdrawBalance (line 1064) pays only an address's own balances entry, so once a draw starts its stakes can never be credited or withdrawn unless Provable's sender answers and warms the signer. Provable's connector already answers from neither known sender at the block, so draws are already dormant, but its admin can still register a sender again (addCbAddress), so this path is not closed for good; the amended EIP-8151 keeps it shut even then unless Provable's sender warms the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner or admin rescue: EthereumPot has no onlyOwner modifier, no selfdestruct, and no function other than __callback that credits the balances mapping or sends ETH other than withdrawBalance (which pays only an already-credited balance).
- Ruled out: a path closed for good already by Oraclize alone: the connector's admin (an account with no code) can still call addCbAddress to register a sender, so the draw is dormant, not closed; under the amended EIP-8151 the fixed-gas check fails even if Provable answers again, unless its sender warms the signer.
- Ruled out: an update path for the gas: no proxy slot and no upgrade function in the 12,150-byte verified source.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
