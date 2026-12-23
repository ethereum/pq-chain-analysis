---
id: aetheriafirststageproxy-82eb63af-rotate-signer-before-migrating
format: 2
title: Aetheria plot updates stop if the delegated signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  name: AetheriaFirstStageProxy
  code: verified
  code_url: https://etherscan.io/address/0x82eb63afbe74cc4ab9156936515eddfa92cdaa89#code
  copies: 1
  upgradeable: 'no'
  admin: '0x223fccf2baf102260e2fcd8c986eb74d283a1967'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the delegated signer with setDelegatedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  file: AetheriaFirstStageProxy.sol
  line: 179
  has: return ecrecover(prefixedHash, _v, _r, _s) == delegatedSigner;
  says: the signature is recovered with ecrecover and compared with the stored delegated signer
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  file: AetheriaFirstStageProxy.sol
  line: 184
  has: require(verifySender(msgHash, _v, _r, _s), "Invalid Sig");
  says: updatePlot reverts unless the signer check passes
  for:
  - evidence-1
  - what
- id: guard
  source: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  file: AetheriaFirstStageProxy.sol
  lines:
  - 186
  - 188
  has: if(replayProtection[plotIds[i]] > nonce) {
  says: the LAND call and the only write to replayProtection sit inside a branch that needs replayProtection above
    the nonce
  for:
  - what
- id: setter
  source: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  file: AetheriaFirstStageProxy.sol
  lines:
  - 156
  - 159
  has: function setDelegatedSigner(address newDelegate) external onlyOwner {
  says: the owner replaces the delegated signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  fn: getDelegatedSigner()(address)
  is: '0x30f27f2620cd8f348a4dfb85a9d66cd849fae095'
  says: the delegated signer at the block
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x30f27f2620cd8f348a4dfb85a9d66cd849fae095'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  fn: owner()(address)
  is: '0x223fccf2baf102260e2fcd8c986eb74d283a1967'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x223fccf2baf102260e2fcd8c986eb74d283a1967'
  is: 168
  says: the owner has sent 168 transactions
  for:
  - evidence-2
- id: rotate-ok
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  data: '0x538636130000000000000000000000000000000000000000000000000000000000000001'
  from: '0x223fccf2baf102260e2fcd8c986eb74d283a1967'
  is: 0x
  says: setDelegatedSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: rotate-other
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  data: '0x538636130000000000000000000000000000000000000000000000000000000000000001'
  from: '0x30f27f2620cd8f348a4dfb85a9d66cd849fae095'
  reverts_with: 'Ownable: caller is not the owner'
  says: setDelegatedSigner called by anyone else, the signer included, reverts
  for:
  - evidence-2
- id: badsig
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  data: '0x3968c82f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000001b1ff436e4ada0b5b0cd6bccd820ad64c21e7afe4dfdd4187a25b2fdecf2fbe2bb0e1db8f4423e4b90cae467f96f0de9c9b0269b347ba8c3221a490c22a226149300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000a0000000000000000000000000000000a'
  reverts_with: Invalid Sig
  says: updatePlot signed by a key that is not the delegated signer reverts
  for:
  - evidence-1
  - what
- id: goodsig
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  data: '0x3968c82f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000001b1ff436e4ada0b5b0cd6bccd820ad64c21e7afe4dfdd4187a25b2fdecf2fbe2bb0e1db8f4423e4b90cae467f96f0de9c9b0269b347ba8c3221a490c22a226149300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000a0000000000000000000000000000000a'
  override:
    '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with the signer replaced by a test key that signed it, the same updatePlot for plot (10,10) succeeds, so
    no LAND call is made
  for:
  - what
- id: landrefuses
  call: '0xf87e31492faf9a91b02ee0deaad50d51d56d5d4d'
  data: '0xb0b02c600000000000000000000000000000000a0000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  reverts_with: unauthorized user
  says: the LAND registry refuses setUpdateOperator for plot (10,10) from this contract
  for:
  - what
- id: land
  storage: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  slot: 1
  is: '0xf87e31492faf9a91b02ee0deaad50d51d56d5d4d'
  says: the LAND registry this contract calls
  for:
  - what
- id: landname
  call: '0xf87e31492faf9a91b02ee0deaad50d51d56d5d4d'
  fn: name()(string)
  is: Decentraland LAND
  says: that registry is Decentraland LAND
  for:
  - what
- id: landbal
  call: '0xf87e31492faf9a91b02ee0deaad50d51d56d5d4d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  is: 0
  says: this contract holds no LAND
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  is: 0
  says: this contract holds no ETH
  for:
  - notes
- id: used
  call: '0x82eb63afbe74cc4ab9156936515eddfa92cdaa89'
  fn: currentNonce()(uint256)
  is: 2
  says: currentNonce is 2; the constructor sets 1 and only updatePlot raises it
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-82eb63af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): Aetheria first-stage updatePlot reverts unless ecrecover
    returns the stored delegated signer; the owner (keyless, 168 txs) can setDelegatedSigner, passing at the block.
    The signature only controls an event and a nonce bump: the branch that would set a LAND update operator never
    runs. Holds no ETH or LAND. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, role or owner, no ERC-1271 path exists, and the stated party can replace the key, act directly or reopen the path as the calls show; no other card covers this address."
  claims: "883065357040985a51e7dcb501f690cb2ae3be1b25a7cfc4b52beac6cf6ccb94"
related: []
---

## What happens

updatePlot records a user against Decentraland LAND plots in an event when the stored delegated signer signs it; its step that would make the user a plot's update operator never runs. If that signer's account takes real code, every update reverts; an EIP-7702 delegation keeps working.

## Evidence

- [updatePlot](https://etherscan.io/address/0x82eb63afbe74cc4ab9156936515eddfa92cdaa89#code) reverts unless ecrecover returns the stored delegated signer.
- The [owner](https://etherscan.io/address/0x223fccf2baf102260e2fcd8c986eb74d283a1967) can replace the signer with setDelegatedSigner; other callers are refused.

## Reviewer notes

### Mechanism

updatePlot (lines 182-199) hashes (user, plotIds, nonce), adds the EIP-191 prefix and requires ecrecover to return delegatedSigner (verifySender, lines 176-180), else it reverts with Invalid Sig. For each plot it would call setUpdateOperator on the LAND registry stored in slot 1 only if replayProtection[plot] > nonce; replayProtection starts at zero and is raised only inside that branch, so the branch never runs for a uint nonce. A call with a valid signature (signer replaced by state override) succeeds for plot (10,10), which the LAND registry would refuse from this contract (unauthorized user), so no LAND call is made. What remains is a PlotOwnerUpdate event and the currentNonce bump. currentNonce is 2 at the block (constructor sets 1, only updatePlot raises it), so the signed path was used at least once. setDelegatedSigner (lines 156-159) is onlyOwner; the owner is an account with no code and nonce 168; the signer 0x30f2...e095 has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verifySender compares ecrecover with the stored signer only (lines 176-180).
- Ruled out: a proxy or unused template despite the name: the tool found no DELEGATECALL and no proxy slots; this address has its own owner, signer and currentNonce 2.
- Ruled out: a rated issue: the call forwards all gas to ecrecover (Solidity 0.5 builtin), and the contract holds no ETH and no LAND at the block.
- Ruled out: an unset or contract signer: getDelegatedSigner returns an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
