---
id: dpos-5216db4d-rotate-signer-before-migrating
format: 2
title: Celer SGN staking stops counting a validator whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the largest validator's account takes code; the stakes can then move to a fresh
  candidate address.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  name: DPoS
  project: celer-network
  label: 'Celer Network: SGN DPoS staking'
  code: verified
  code_url: https://etherscan.io/address/0x5216db4d4cb22d1ba38866867c38d8e862974e82#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34dfa1226f8b3e36fe597b34eea809a2b5c0bbf9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Move the stakes of each validator pool to a fresh candidate address before that validator's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 2279
  has: addrs[i] = hash.recover(_sigs[i]);
  says: each signature is recovered with the ecrecover precompile inside the validator-signature check
  for:
  - evidence-1
  - what
- id: bonded
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 2284
  has: if (candidateProfiles[addrs[i]].status != DPoSCommon.CandidateStatus.Bonded)
  says: a recovered address counts toward the quorum only when its candidate status is Bonded; every other address
    is skipped
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 2134
  has: return getTotalValidatorStakingPool().mul(2).div(3).add(1);
  says: the signatures must cover two thirds of the validators' staked pool plus one
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: isValidSignature(bytes,bytes)(bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check, so a validator with real code is asked no other way
  for:
  - evidence-1
- id: multisig
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  lines:
  - 1986
  - 1995
  has: onlyRegisteredSidechains
  says: the validator-signature check is reachable by registered sidechain contracts
  for:
  - notes
- id: registered
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: registeredSidechains(address)(bool)
  args:
  - '0xfe413cf641478c0ac9fe4b6dd93776e0342621d6'
  is: true
  says: Celer's SGN contract is a registered sidechain at the block
  for:
  - evidence-2
- id: redeem
  source: '0xfe413cf641478c0ac9fe4b6dd93776e0342621d6'
  file: SGN.sol
  lines:
  - 959
  - 963
  has: dPoSContract.validateMultiSigMessage(_rewardRequest),
  says: the SGN contract requires this validator-signature check for every reward redemption; anyone may send the
    transaction
  for:
  - evidence-2
  - what
- id: payout
  source: '0xfe413cf641478c0ac9fe4b6dd93776e0342621d6'
  file: SGN.sol
  lines:
  - 975
  - 976
  has: celerToken.safeTransfer(reward.receiver, newServiceReward);
  says: the redeemed reward is paid to the receiver named in the signed request
  for:
  - evidence-2
  - what
- id: vnum
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getValidatorNum()(uint256)
  is: 3
  says: three validators sit in the set at the block
  for:
  - notes
- id: vs3
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: validatorSet(uint256)(address)
  args:
  - 3
  is: '0x333304fe914c308f5e91a994f7446e5cd53813e4'
  says: the first bonded validator address
  for:
  - notes
- id: vs6
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: validatorSet(uint256)(address)
  args:
  - 6
  is: '0xfdac5bd61399197f987ae332834cbf063ce29e14'
  says: the second bonded validator address
  for:
  - notes
- id: vs13
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: validatorSet(uint256)(address)
  args:
  - 13
  is: '0xe46927ba099877872db7723dc713b764d5a9c705'
  says: the third bonded validator address
  for:
  - notes
- id: pool0
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getCandidateInfo(address)(bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0x333304fe914c308f5e91a994f7446e5cd53813e4'
  is:
  - true
  - 100000000000000000000000
  - 71209478703154515803000000
  - 1
  - 0
  - 600
  - 11807677
  says: the largest validator is bonded, status 1, with a staking pool of about 71.2 million CELR
  for:
  - what
- id: pool1
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getCandidateInfo(address)(bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xfdac5bd61399197f987ae332834cbf063ce29e14'
  is:
  - true
  - 100000000000000000000000
  - 121607939000000000000000
  - 1
  - 0
  - 1500
  - 12040647
  says: the second validator is bonded, status 1, with a staking pool of about 121,608 CELR
  for:
  - notes
- id: pool2
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getCandidateInfo(address)(bool,uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '0xe46927ba099877872db7723dc713b764d5a9c705'
  is:
  - true
  - 10000000000000000000
  - 166960494000000000000000
  - 1
  - 0
  - 10
  - 13037880
  says: the third validator is bonded, status 1, with a staking pool of about 166,960 CELR
  for:
  - notes
- id: enum
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 995
  has: enum CandidateStatus { Unbonded, Bonded, Unbonding }
  says: candidate status 1 in the candidate reads is Bonded
  for:
  - notes
- id: totalpool
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getTotalValidatorStakingPool()(uint256)
  is: 71498047136154515803000000
  says: the three validators' staking pools sum to about 71.5 million CELR
  for:
  - notes
- id: minquorum
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getMinQuorumStakingPool()(uint256)
  is: 47665364757436343868666667
  says: the quorum at the block is about 47.7 million CELR, below the largest pool alone and far above the other
    two together
  for:
  - what
- id: valcode0
  code: '0x333304fe914c308f5e91a994f7446e5cd53813e4'
  is: empty
  says: the largest validator's account holds no code at the block
  for:
  - justification
- id: valcode1
  code: '0xfdac5bd61399197f987ae332834cbf063ce29e14'
  is: empty
  says: the second validator's account holds no code at the block
  for:
  - justification
- id: valcode2
  code: '0xe46927ba099877872db7723dc713b764d5a9c705'
  is: empty
  says: the third validator's account holds no code at the block
  for:
  - justification
- id: once
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 1645
  has: require(!candidate.initialized, 'Candidate is initialized');
  says: a candidate address is initialized once for good, so a validator cannot rotate its signing key in place
  for:
  - action
  - what
- id: claim
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  lines:
  - 1753
  - 1765
  has: candidate.stakingPool >= getUIntValue(uint256(ParamNames.MinStakeInPool)),
  says: a fresh candidate bonds by claiming with a staking pool at least the minimum stake parameter
  for:
  - action
  - justification
- id: minstake
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: getUIntValue(uint256)(uint256)
  args:
  - 5
  is: 100000000000000000000000
  says: the minimum stake parameter at the block is 100,000 CELR, what a replacement validator's pool must reach
  for:
  - action
- id: wlflag
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: enableWhitelist()(bool)
  is: true
  says: candidate registration is whitelist-gated at the block
  for:
  - notes
- id: wlsrc
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 320
  has: function addWhitelisted(address account) public onlyWhitelistAdmin
  says: a whitelist admin approves each new candidate address while the whitelist is on
  for:
  - action
- id: wladmin
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x34dfa1226f8b3e36fe597b34eea809a2b5c0bbf9'
  is: true
  says: the contract owner is a whitelist admin who can approve a replacement candidate
  for:
  - action
- id: withdraw
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  lines:
  - 1865
  - 1901
  has: celerToken.safeTransfer(msgSender, withdrawAmt);
  says: staked tokens are withdrawn by the delegator's own direct call, not by a signature
  for:
  - justification
  - what
  - whose
- id: slashoff
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: enableSlash()(bool)
  is: false
  says: penalty execution is switched off at the block
  for:
  - notes
- id: slashsrc
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 1917
  has: require(enableSlash, 'Slash is disabled');
  says: a switched-off flag stops every penalty execution
  for:
  - notes
- id: updsz
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 1523
  has: function updateEnableSlash(bool _enable) external onlyOwner
  says: only the contract owner can switch the penalty flag back on
  for:
  - notes
- id: owner
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: owner()(address)
  is: '0x34dfa1226f8b3e36fe597b34eea809a2b5c0bbf9'
  says: the contract owner at the block
  for:
  - notes
- id: ownereoa
  code: '0x34dfa1226f8b3e36fe597b34eea809a2b5c0bbf9'
  is: empty
  says: the owner is an externally owned account, able to send transactions
  for:
  - notes
- id: balance
  call: '0x4f9254c83eb525f9fcf346490bbb3ed28a81c667'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  is: 86214804989861315172682829
  says: the contract holds about 86.2 million CELR of staked tokens and reward pools
  for:
  - whose
- id: mining
  call: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  fn: miningPool()(uint256)
  is: 11917510564941752099682829
  says: the mining reward pool holds about 11.9 million CELR that receivers redeem through the signed path
  for:
  - evidence-3
- id: service
  call: '0xfe413cf641478c0ac9fe4b6dd93776e0342621d6'
  fn: servicePool()(uint256)
  is: 0
  says: the SGN service reward pool is empty at the block
  for:
  - notes
- id: noredeem
  logs: '0xfe413cf641478c0ac9fe4b6dd93776e0342621d6'
  topic: '0x09251621f2e88c5e7f8df91fe1d9e9a70610e20e122945470fddd48af0510426'
  from: 25799000
  count: 0
  says: no reward redemption event in the 90 days to the block
  for:
  - evidence-3
- id: nostake
  logs: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  topic: '0xf9edf8bcbb705aa22a96ed2eaeb81b1a55c2035868721a08555d82299fdc1949'
  from: 25799000
  count: 0
  says: no delegation, withdrawal or penalty changed any stake in the 90 days to the block
  for:
  - notes
- id: team
  ref: https://github.com/celer-network/sgn-networks/blob/f60537480079bfd1a079db3700bd17787e728be1/sgn-1/sgn.toml#L26
  says: Celer's own SGN network configuration names this address its DPoS contract
  for:
  - project
- id: team-source
  source: '0x5216db4d4cb22d1ba38866867c38d8e862974e82'
  file: DPoS.sol
  line: 1343
  has: This contract holds the basic logic of DPoS in Celer's coherent sidechain system
  says: the contract's own source calls it part of Celer's sidechain system
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5216db4d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-177, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Celer SGN''s DPoS staking contract (verified source, which the census''s no-source claim got wrong)
    recovers each validator signature with plain ecrecover and counts it only for a bonded candidate toward two
    thirds of the staked pool; three validators are bonded and the largest pool alone passes the quorum, so if that
    validator''s account takes real code, reward redemptions stop until the stakes move to a fresh candidate address.
    PQ-17, INFORMATIONAL, with unfixed: third-party — the receiver submits the validators'' signatures and cannot
    make a key vouch, the paying transaction has no signer caller gate, the money is users'' staked CELR, and the
    validator set is replaced by a stake flow the validators themselves drive; the card stays in findings/. The
    slash path shares the check but is switched off at the block (enableSlash false, owner-reversible), which the
    card states. The author''s draft was accepted and corrected the census''s no-source claim; the refuter agreed
    after 17 checks. The model check accepted; the card stays a candidate on two open questions (registered sidechains
    need a log scan; who holds each validator key today).'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the verified source recovers each signature with plain ecrecover and counts only bonded candidates, the three bonded pools and the quorum read as stated (the largest alone passes), the SGN's redemption path requires this check with no signer caller gate, and the stakes moving to a fresh candidate address is the live replacement, so the unfixed third-party reason stands"
  claims: "c750d15033bd5826a796faf47ae99ffa9b6a020ff2604b2e5cb3d8fbb991d49c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team name now rests on the contract's own verified source, which calls it part of Celer's sidechain system; every check passes again and no other claim changed."
  claims: "a8ca81e0878b0355b0b21818b7ff920b6eaa7836e11bdc7a3f407c5b984b28a8"
related: []
---

## What happens

Reward redemptions need signatures from bonded validators holding two thirds of the stake; the largest pool alone passes the quorum. If that validator's account takes real code, redemptions stop until the stakes move; the receiver cannot make it vouch. An EIP-7702 delegation still counts.

## Evidence

- The [verified source](https://etherscan.io/address/0x5216db4d4cb22d1ba38866867c38d8e862974e82#code) recovers each signature and counts it only for a bonded validator, toward two thirds of the pool.
- [Celer's SGN contract](https://etherscan.io/address/0xfe413cf641478c0ac9fe4b6dd93776e0342621d6#code) requires this check for every reward redemption, and anyone may send that transaction.
- The [mining reward pool](https://etherscan.io/address/0x5216db4d4cb22d1ba38866867c38d8e862974e82#code) still holds about 11.9 million CELR, and no redemption has happened in the 90 days to the block.

## Reviewer notes

### Mechanism

_checkValidatorSigs recovers every signature with the plain ecrecover precompile (lines 183, 2279) and counts a recovered address only when its candidate status is Bonded (2284-2288); the threshold is two thirds of the total validator pool plus one (2133-2134). validateMultiSigMessage (1986-1995) is callable by registered sidechains; Celer's SGN contract is registered, and its redeemReward requires the check before paying the receiver named in the signed request (SGN.sol 959-976). slash (1925) takes validator-signed penalty requests, but its flag is off at the block (1917); only the owner switches it on (1523). The signing identity is the candidate address itself: initializeCandidate runs once per address (1645), so a validator cannot rotate its key in place. A replacement must be whitelisted while the whitelist is on (1430, 320), then bond by claimValidator with a pool at least the minimum stake parameter (1753-1765, 100,000 CELR at the block); stakes move only by their owners' direct calls (delegate 1737, confirmWithdraw 1865). At the block three bonded validators hold 71,498,047 CELR; the largest alone is above the 47,665,364 quorum, the other two together 288,568. Under EIP-8151 an account with real code recovers to nothing: a migrated validator's pool stops counting and no quorum is reachable until the stakes move; an EIP-7702 delegation still recovers. The contract holds about 86.2 million CELR; nothing redeemed or restaked in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: the runtime code answers no isValidSignature selector, and the recovery returns the plain precompile result.
- Ruled out: The penalty path is switched off at the block, but the owner can switch it back on and the SGN redemption gate stays open: dormant, not closed.
- Ruled out: Not a later-check finding: the signed reward request is checked in the same call that pays it; the receiver holds nothing delivered against it.
- Ruled out: No gas claim: the recovery gets all remaining gas, and no redemption transaction of this contract is in the dossier's replays.
- Ruled out: Nothing is locked for good: stakes move by their owners' direct calls, and the owner can drain the token balance while paused.
- Ruled out: An EIP-7702 delegation still recovers, and only the largest validator's migration makes the quorum unreachable.

### Questions

- Which addresses besides Celer's SGN contract are registered sidechains needs a log scan over the contract's whole history; only the SGN contract's registration was read.
- Who holds each validator key today, the foundation, staking partners or others, is not shown on chain.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4840: the team name backed by a verified source line.
