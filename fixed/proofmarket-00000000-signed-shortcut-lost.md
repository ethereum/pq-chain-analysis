---
id: proofmarket-00000000-signed-shortcut-lost
format: 2
title: ProofMarket payers lose signed intents if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a payer with real code; the prover sends and is paid the TAC, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  name: ProofMarket
  project: tacit
  code: verified
  code_url: https://etherscan.io/address/0x0000000033dd45b1686ba37e5f6e4abddac17609#code
  copies: 1
  upgradeable: 'no'
  admin: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Warn payers and tank delegates to finish open intents before their accounts take real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: recover-direct
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 298
  has: if (ECDSA.recoverCalldata(intentHash(i), signature) != i.payer) revert BadSignature();
  says: a direct intent is accepted only if ECDSA recovers the payer named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-tank-payer
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 312
  has: if (ECDSA.recoverCalldata(id, tankSig) != t.payer) revert BadSignature();
  says: the tank signature is accepted only if ECDSA recovers the payer named in it
  for:
  - evidence-1
  - justification
  - what
- id: recover-tank-delegate
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 313
  has: if (ECDSA.recoverCalldata(intentHash(i), intentSig) != t.delegate) revert BadSignature();
  says: the tank intent is accepted only if ECDSA recovers the delegate named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-direct
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 195
  - 198
  has: _checkDirect(i, signature);
  says: claim checks the payer's direct signature before recording the claim
  for:
  - action
  - evidence-1
  - what
- id: fulfill-direct
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 211
  - 223
  has: _checkDirect(i, signature);
  says: fulfill checks the same signature again before settling and paying
  for:
  - action
  - evidence-1
  - what
- id: claim-tank
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 200
  - 205
  has: _checkTank(t, tankSig, i, intentSig);
  says: claimFromTank checks the tank and intent signatures
  for:
  - action
  - evidence-1
  - what
- id: fulfill-tank
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 227
  - 240
  has: _checkTank(t, tankSig, i, intentSig);
  says: fulfillFromTank checks the same signatures again
  for:
  - action
  - evidence-1
  - what
- id: ecdsa-precompile
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: lib/solady/src/utils/ECDSA.sol
  line: 105
  has: staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20)
  says: recoverCalldata gives the ecrecover precompile all remaining gas
  for:
  - evidence-1
  - what
- id: ecdsa-revert
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 88
  - 109
  has: if returndatasize() { break }
  says: a recovery with no return data falls to the InvalidSignature revert
  for:
  - evidence-1
  - justification
  - what
- id: eip-7702
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 still recovers an account with an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets an account with real code vouch for a signature
  for:
  - notes
- id: no-1271
  bytecode: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  has: 1626ba7e
  absent: true
  says: the bytecode has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  has: 20c13b0b
  absent: true
  says: the bytecode has no legacy isValidSignature selector
  for:
  - evidence-1
- id: settle
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 287
  has: ISettlePool(POOL).settle(publicValues, proofBytes, memos);
  says: fulfill settles the proof through the pool
  for:
  - what
- id: pull-tac
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 288
  has: if (price != 0) SafeTransferLib.safeTransferFrom(TAC, i.payer, msg.sender, price);
  says: fulfill pulls the price in TAC from the payer
  for:
  - evidence-2
  - justification
  - what
- id: revoke-tank
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 185
  - 190
  has: tankRevoked[id] = true;
  says: the payer can revoke a tank at any time
  for:
  - evidence-2
  - justification
- id: tank-revoked
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 309
  has: if (tankRevoked[id]) revert TankRevoked();
  says: a revoked tank makes claimFromTank and fulfillFromTank revert
  for:
  - evidence-2
  - justification
- id: permit-try
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 286
  has: try ITac(TAC).permit(i.payer, address(this), permitValue, permitDeadline, v, r, s) {} catch {}
  says: the permit is tried and ignored on failure, so the pull needs an allowance
  for:
  - evidence-2
  - justification
- id: transfer-from
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: lib/solady/src/utils/SafeTransferLib.sol
  lines:
  - 254
  - 272
  has: '0x23b872dd000000000000000000000000'
  says: safeTransferFrom calls transferFrom and reverts if it fails
  for:
  - evidence-2
  - justification
- id: tac-approve
  selector: '0xa1313eb9f3a445606d9583bcac3ebeb56a858279'
  fn: approve(address,uint256)
  says: TAC has approve, so a payer can change its allowance directly
  for:
  - evidence-2
  - justification
- id: tac-transfer
  selector: '0xa1313eb9f3a445606d9583bcac3ebeb56a858279'
  fn: transfer(address,uint256)
  says: TAC has transfer, so a payer can pay a prover directly
  for:
  - evidence-2
- id: no-escrow
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 37
  - 40
  has: 'There is no escrow: TAC is pulled at `fulfill`'
  says: the source states a payer can make fulfill revert after the proof
  for:
  - evidence-2
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: tac-bal
  call: '0xa1313eb9f3a445606d9583bcac3ebeb56a858279'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  is: 0
  says: the contract holds no TAC at the block
  for:
  - evidence-3
- id: claim-bond
  call: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: claimBond()(uint256)
  is: 0
  says: the claim bond is zero at the block
  for:
  - evidence-3
- id: no-proxy
  storage: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - evidence-3
- id: no-upgrade-2
  selector: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-3
- id: no-upgrade-3
  selector: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: upgrade(address,address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: owner
  call: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: OWNER()(address)
  is: '0x006cd14f36f65ecbb29b2519ccbe63a0dc8549f2'
  says: the owner that can set the claim bond
  for:
  - admin
- id: set-bond
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  lines:
  - 141
  - 147
  has: if (msg.sender != OWNER) revert NotOwner();
  says: only the owner can set the claim bond, capped at MAX_BOND
  for:
  - notes
- id: claim-window
  call: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: CLAIM_WINDOW()(uint64)
  is: 60
  says: a claim holds an op for 60 seconds
  for:
  - notes
- id: pool
  call: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  fn: POOL()(address)
  is: '0x000000000ed1eabd231be41d93b719056f7febfc'
  says: proofs settle through this pool
  for:
  - notes
- id: deadline
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 317
  has: if (block.timestamp > i.deadline) revert Expired();
  says: an intent expires at its deadline
  for:
  - action
- id: cancel-claimed
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 179
  has: if (claims[opId].until > block.timestamp) revert Claimed();
  says: cancel reverts while the op is claimed
  for:
  - notes
- id: team
  source: '0x0000000033dd45b1686ba37e5f6e4abddac17609'
  file: src/ProofMarket.sol
  line: 153
  has: return ("TacitProofMarket", "1");
  says: the EIP-712 domain names TacitProofMarket
  for:
  - project
- id: tac-name
  call: '0xa1313eb9f3a445606d9583bcac3ebeb56a858279'
  fn: name()(string)
  is: Tacit Token
  says: the TAC token is named Tacit Token
  for:
  - project
- id: "pays"
  source: "0x0000000033dd45b1686ba37e5f6e4abddac17609"
  file: "src/ProofMarket.sol"
  line: 288
  has: "SafeTransferLib.safeTransferFrom(TAC, i.payer, msg.sender, price)"
  says: "claim pays the payer's TAC to the prover that sends it"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 is marked Fixed by vouch, but the card has no unfixed: its own sentences show
    the prover claims and fulfills while the payer or tank delegate signs, so the recovery runs in the prover''s
    transaction where the signer is not the sender and its code cannot have run first; the card must say unfixed:
    no-vouch (and state why the vouch does not help) and stay in findings/. (the card was edited after this answer)'
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 signed-shortcut-lost: ProofMarket 0x00000000 recovers the payer''s or tank delegate''s
    ECDSA signature at claim and fulfill; the payer can already revoke the tank or move TAC, so migrating adds nothing
    and it is a migration notice INFORMATIONAL liveness. The prover sends claim/fulfill and the signer''s code does
    not run first, so the amended vouch does not help: unfixed no-vouch. Refuter objected to the missing unfixed
    and the vouch sentence; added unfixed no-vouch and corrected what/justification/ruled_out; settled with note.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show ProofMarket rechecks the payer's signature at claim and fulfill; the payer can already revoke or move TAC, and the prover sends so no vouch; PQ-19 no-vouch fits."
  claims: "bb6bf8e055eed8716034325d41712bcd7e093445b1a28ebf9033356f730b089f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the prover sends the call and is paid the TAC, so it calls the payer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The prover sends the call and is paid the TAC, so by the sender ruling it can call the payer's wallet first: covered."
  claims: "9101a56306ee68a6f4b1e1d5f15b4940b844226faff2148ef384dcf7da88f7e4"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-direct and recover-tank-payer show the prover sends the claims and is paid the TAC, so it loses when a payer's signature fails: covered"
  claims: "9101a56306ee68a6f4b1e1d5f15b4940b844226faff2148ef384dcf7da88f7e4"
related: []
---

## What happens

ProofMarket lets a payer sign an intent or tank so a prover can claim, settle and pull TAC. The prover sends the calls and is paid the TAC, so it loses if a signature fails and can call the payer's wallet first, which vouches. An EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x0000000033dd45b1686ba37e5f6e4abddac17609#code) recovers the payer's or delegate's ECDSA signature at claim and again at fulfill, with no ERC-1271 path.
- At the [source](https://etherscan.io/address/0x0000000033dd45b1686ba37e5f6e4abddac17609#code), a payer can revoke a tank at any time and TAC is pulled at fulfill, so fulfillment can already revert without migrating; TAC has transfer, so the payer can still pay directly.
- At the block the [contract](https://etherscan.io/address/0x0000000033dd45b1686ba37e5f6e4abddac17609#code) holds no ETH or TAC, its claim bond is zero, and it has no proxy slot or upgrade function.

## Reviewer notes

### Mechanism

ProofMarket takes an EIP-712 Intent signed by the payer, or a payer-signed Tank naming a delegate plus an intent signed by the delegate. claim/claimFromTank check the hashes and recover with ECDSA.recoverCalldata: the direct intent must recover i.payer (line 298); the tank signature t.payer (line 312) and the intent signature t.delegate (line 313). fulfill and fulfillFromTank re-check the same signatures before settling through POOL and pulling TAC from i.payer with safeTransferFrom (line 288). The contract holds no funds: TAC goes payer to prover; claimBond is 0; OWNER can only set claimBond (lines 141-147). A payer can already make fulfillment revert without migrating: revokeTank sets tankRevoked (lines 185-190), which _checkTank reverts (line 309); or the payer moves its TAC out or burns the permit nonce, so safeTransferFrom reverts (SafeTransferLib lines 254-272). Under EIP-8151 ecrecover returns nothing for a signer with real code, so recoverCalldata reverts (ECDSA.sol lines 88-109); an EIP-7702 delegation still recovers. No ERC-1271 path; no proxy or upgrade. The payer can still approve or send TAC directly. The prover sends the call and is paid the TAC, so it loses by a failure and can call the payer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated signature-rechecked finding: the signature is re-checked at fulfill after the claim, but the payer can already make fulfill revert without migrating by revoking the tank (revokeTank; line 309) or moving its TAC out (safeTransferFrom line 288), so migrating adds nothing.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recoverCalldata forwards all gas to the precompile (ECDSA.sol line 105); no constant below 5,900.
- Ruled out: an ERC-1271 path for a signer with code: no isValidSignature selector (0x1626ba7e or 0x20c13b0b) in the bytecode and the only recovery is ECDSA.recoverCalldata (lines 298, 312, 313).
- Ruled out: a stored, immutable or constant signer key: the recovered address is compared with i.payer, t.payer or t.delegate from the call (lines 298, 312, 313), not a key the contract stores.
- Ruled out: a direct call to create or claim an intent: all four entry points check the signer's ECDSA signature; the payer's direct calls cancel (reverts while claimed, line 179) and revokeTank only cancel.
- Ruled out: a contract holding funds: at the block it holds 0 ETH and 0 TAC; claimBond is 0; the owner can only set the bond up to MAX_BOND (lines 141-147).
- Ruled out: a sender gas limit: the dossier has no replay and the contract forwards all gas to the recovery.
- Ruled out: a copy of another card: the dossier lists no copies and no card names this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
