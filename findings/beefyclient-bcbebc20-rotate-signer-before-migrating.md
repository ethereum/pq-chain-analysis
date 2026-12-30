---
id: beefyclient-bcbebc20-rotate-signer-before-migrating
format: 2
title: 'Snowbridge light client stalls for users if validators'' accounts take code'
status: confirmed
severity: HIGH
justification: 'Anyone submits validators'' signatures; a validator with code cannot vouch there, and only signed sets rotate.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  name: BeefyClient
  project: snowbridge
  code: verified
  code_url: https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 327
impact: funds-locked
unfixed: third-party
action: Ask Polkadot's validators to keep their BEEFY keys on plain accounts, and plan a new light client before
  a third of them takes real code.
evidence_level: source
checks:
- id: polkadot
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 15
  has: This is a client for verifying BEEFY commitments from the Polkadot network
  says: the client verifies BEEFY commitments from the Polkadot network
  for:
  - what
- id: recover
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 313
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: each validator proof is recovered with ECDSA and must equal the account it names
  for:
  - evidence-1
  - justification
  - what
- id: sampled
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 731
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: every sampled proof of a submission is checked the same way
  for:
  - evidence-1
- id: set
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  lines:
  - 850
  - 851
  has: return SubstrateMerkleProof.verify(vset.root, hashedLeaf, index, vset.length, proof);
  says: the proof's account must be a leaf of the validator set's Merkle root
  for:
  - what
- id: quorum
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 644
  has: return numValidators - (numValidators - 1) / 3;
  says: 'a bitfield must claim two thirds of the set: 334 of the 500 validators'
  for:
  - justification
  - what
- id: verified
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 411
  has: verifyCommitment(commitmentHash, ticketID, bitfield, vset, proofs);
  says: the stored set's proofs are verified before the set is replaced
  for:
  - action
  - evidence-2
  - what
- id: rotate
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  lines:
  - 427
  - 430
  has: nextValidatorSet.root = leaf.nextAuthoritySetRoot;
  says: submitFinal installs the next set from the signed commitment's leaf
  for:
  - action
  - evidence-2
  - justification
  - what
- id: current
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: currentValidatorSet()(uint128,uint128,bytes32)
  is:
  - 6016
  - 500
  - '0xad75d2a350a281b1442b1f0779176897578eeae06b3ecfa6d60ee85569cddab5'
  says: the current set holds 500 validators with root 0xad75d2a3...dab5
  for:
  - what
- id: next
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: nextValidatorSet()(uint128,uint128,bytes32)
  is:
  - 6017
  - 500
  - '0xad75d2a350a281b1442b1f0779176897578eeae06b3ecfa6d60ee85569cddab5'
  says: the next set names the same 500 validators
  for:
  - notes
- id: latest
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: latestBeefyBlock()(uint64)
  is: 33923005
  says: the client has verified Polkadot block 33,923,005, so it is in use
  for:
  - notes
- id: fiat
  call: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: fiatShamirRequiredSignatures()(uint256)
  is: 103
  says: a Fiat-Shamir submission carries 103 proofs
  for:
  - notes
- id: tx
  tx: '0xaa34c7fc073d14be70f83ed71dc718ca76b8379cb328dfbde68429eda4afb732'
  to: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  ok: true
  says: a real Fiat-Shamir submission to this client succeeded
  for:
  - notes
- id: gateway
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: BEEFY_CLIENT()(address)
  is: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  says: the Snowbridge gateway is configured with this client as its BEEFY light client
  for:
  - action
  - evidence-3
  - what
  - whose
- id: agentof
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: agentOf(bytes32)(address)
  args:
  - '0x81c5ab2571199e3188135178f3c2c8e2d268be1313d029b30f534fa579b69b79'
  is: '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  says: the gateway's Asset Hub agent is 0xd803472c...
  for:
  - evidence-3
  - whose
- id: agenteth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: 1054985091997278407627
  says: the agent holds 1,054.99 ETH at the block
  for:
  - evidence-3
  - whose
- id: v1
  code: '0x0b4e4e2744f42d3b7b450d91c47b04d3a41e009f'
  is: empty
  says: a validator recovered in a real submission holds no code at the block
  for:
  - notes
- id: v2
  code: '0x51b3967d105e28eddb2c904283f5184ccc4f5d98'
  is: empty
  says: a validator recovered in a real submission holds no code at the block
  for:
  - notes
- id: v3
  code: '0xd67337e394e0f2376f5b878fff5125e683f74bdf'
  is: empty
  says: a validator recovered in a real submission holds no code at the block
  for:
  - notes
- id: no1271
  selector: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the client has no ERC-1271 entry point
  for:
  - notes
- id: gas
  bytecode: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  has: 82805260015afa15
  says: the recovery is a STATICCALL to precompile 1 given GAS, not a fixed amount
  for:
  - notes
- id: replaysigner
  replay: '0x7727ec89afa0dd864d861ae2f1a75bdb0cdea50272ea22bf396779349ffaa599'
  run: eip8151_signer_code
  ok: false
  says: with real code at the validator account the same relay submission fails
  for:
  - notes
- id: project
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: src/BeefyClient.sol
  line: 20
  has: docs.snowbridge.network
  says: the contract's own documentation link names Snowbridge
  for:
  - project
- id: gateway-onlyself
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: src/Gateway.sol
  lines:
  - 500
  - 503
  has: function v2_dispatchCommand(CommandV2 calldata command, bytes32 origin) external virtual onlySelf
  says: the gateway dispatches commands only to itself, from a message it has proven
  for:
  - what
- id: gateway-upgrade
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: src/Gateway.sol
  line: 506
  has: HandlersV2.upgrade(command.payload);
  says: the gateway's upgrade runs as a command inside a proven message
  for:
  - what
- id: agent-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: 1054985091997278407627
  says: the gateway's Asset Hub agent holds 1,054.99 ETH at the block
  for:
  - what
- id: open-final
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: 'src/BeefyClient.sol'
  line: 393
  has: ') external {'
  says: submitFinal is external with no sender check
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bcbebc20, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: ''before most of them take real code'' is too late: the bitfield must claim 334 of the
    500 and the 103 sampled proofs are drawn from the bitfield''s set bits, so the bridge stalls once more than
    a third (167) cannot sign; say ''before more than a third'' or ''before any''.; justification and impact: the
    stop is for good, not a liveness pause: the gateway''s only upgrade path is a v2_dispatchCommand (onlySelf)
    proven through this same client, so once the client stops the gateway cannot move to a  (the card was edited
    after this answer)'
- who: reader-62, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Snowbridge''s BeefyClient, verified, 13,352 bytes, holds nothing itself. Each Polkadot validator
    signature is recovered with ECDSA and must match a member of the stored set (a Merkle root); a validator whose
    account takes real code stops counting, and a new set needs signatures from the stored set. The quorum is two
    thirds (334 of 500) and the sampled proofs come from the bitfield''s own set bits, so once more than a third
    cannot sign the bridge stops verifying messages. It cannot recover by itself: the Snowbridge gateway 0x27ca963c
    uses this client as its BEEFY_CLIENT, its upgrade runs as a command inside a message it has proven (v2_dispatchCommand
    is onlySelf), and its Asset Hub agent 0xd803472c holds 1,054.99 ETH at the block, which then locks. PQ-17, INFORMATIONAL,
    funds-locked: a key holder''s own migration is what breaks it, but nothing else can move the gateway. The same
    address''s rated sender-gas-limits card (PQ-18) is a separate issue and is not absorbed; related links are added
    when filed. Corrections after the refuter: the action now says before a third of them takes real code, not most,
    and the impact is funds-locked, with the gateway and agent checks added.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Validator proofs recover with ECDSA and must equal the proof's account (no ERC-1271); the quorum is 334 of 500 and sampled proofs come from the bitfield, and the gateway's only upgrade path is a proven message through this client, so the agent's 1,054.99 ETH locks."
  claims: "15b08832dee07ef8a8fd2df8b90900b2ef8ada080e5bc8b12c10923040730a07"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The signing key is fixed, or replaced only by the same keys' signatures, and the affected users send the transaction themselves (the payout pays the caller, or the entry takes any caller, backed by the card's checks). Under the amended text that is the third-party case: the users who lose send, and the key's account runs no code there to vouch. It stays a migration notice at INFORMATIONAL."
  claims: "0fb80196fa30b403bbb11abb8f55a135ee0bd1c61486f5a9cea8d8b0999a4fcf"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (a new set signed by the current one), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "a07b4d4a2f50c8dfc55d9089d3fe355d975a645115dca7ca74641305b4ef14c2"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks and header facts re-ran ok: ECDSA-only proofs with no ERC-1271, 334-of-500 quorum, no owner or upgrade, 1,054.99 ETH at the gateway agent; no other card covers it."
  claims: "a07b4d4a2f50c8dfc55d9089d3fe355d975a645115dca7ca74641305b4ef14c2"
related: []
---

## What happens

Validator signatures are recovered with ECDSA and must match the stored set; anyone submits them. A validator whose account takes real code recovers nothing there, and a new set needs the old set's signatures. Once a third do, nothing can be proven: the gateway's agent ETH locks.

## Evidence

- [BeefyClient](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code) recovers every validator proof with ECDSA and reverts unless the address equals the account the proof names.
- [submitFinal](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code) installs the next validator set only after the proofs verify, so a validator cannot replace its own key.
- [Snowbridge's gateway](https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7#code) proves Polkadot messages against this client, and its Asset Hub agent holds 1,054.99 ETH.

## Reviewer notes

### Mechanism

submitInitial (src/BeefyClient.sol:279) proves the proof's account into the set's Merkle root (304, isValidatorInSet 844-851) and recovers the commitment hash with ECDSA.recover, reverting unless the recovered address is proof.account (313). verifyCommitment (658-700) and verifyFiatShamirCommitment (702-738) repeat the check for every sampled proof (680/690, 726/731); the bitfield must claim computeQuorum(length) = length - (length-1)/3 (643-644, used at 321, 520 and 562). The sets change only inside submitFinal (411 verifyCommitment, then 427-430 currentValidatorSet = nextValidatorSet and nextValidatorSet.root = leaf.nextAuthoritySetRoot) and submitFiatShamir (573, 587-590), from the MMR leaf of a commitment the stored current or next set signed; the contract has no owner, admin or upgrade function. At the block both sets hold 500 validators with the same root 0xad75d2a3... and latestBeefyBlock is 33,923,005. Under EIP-8151 a recovery of an account with real code returns nothing, so a validator whose account takes real code can never equal proof.account: its signatures are refused, and a relayer must leave it out of the bitfield. Amended text: submitFinal takes any caller (open-final); a validator's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the code calls precompile 1 with GAS (82805260015afa15), so it fixes no gas.
- Ruled out: An ERC-1271 path: selector 0x1626ba7e is absent from the code, and every proof is compared with a recovered address only.
- Ruled out: A proxy or an upgrade: the tool reads no proxy, no delegation and no admin, and the source has no owner or upgrade function.
- Ruled out: The address not in use: 327 transactions called it in the 90 days to the block, latestBeefyBlock() is 33,923,005, and a real Fiat-Shamir submission (0xaa34c7fc) succeeded.
- Ruled out: A validator with real code today: the three addresses recovered in the study's two-week window hold no code at the block; the rest of the 500-key set is a Merkle root and cannot be listed here.
- Ruled out: A separate issue on this address: transaction 0xaa34c7fc uses 2,057,477 of its 2,077,412 gas limit and fails under EIP-8151, which is its own card, not this notice.
- Ruled out: The replay 0x7727ec89 with real code at the validator account fails, but the same transaction also fails under EIP-8151 without code at the signer (139,433 gas), so the card rests on the source.
- Ruled out: a rated issue: proofs and the bitfield are call arguments (submitInitial 279-292, submitFinal 386-393) and nothing stores a signature; a commitment is resubmitted with other proofs, at the relayer's gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: rewritten from re-run checks.
- 2026-12-18: kept: users submit, keys can't vouch.
- 2026-12-25: INFORMATIONAL to HIGH (R4, the lead's reading).
- 2026-12-30: 320 validators since block 26,499,281 (#6541).
