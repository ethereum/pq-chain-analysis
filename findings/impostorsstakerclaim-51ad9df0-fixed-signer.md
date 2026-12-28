---
id: impostorsstakerclaim-51ad9df0-fixed-signer
format: 2
title: Impostors claims stop if the fixed claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and unlock and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  name: ImpostorsStakerClaim
  label: 'deployed by Impostors Genesis: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x77773f1e2ca26c2bd69e06e65d51800fbef1b468'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the claim signer's account free of real code, or deploy a new claim contract with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  file: contracts/staker/ImpostorsStakerClaim.sol
  line: 126
  has: return ecrecover(digest, _v, _r, _s) == signer;
  says: a claim is valid only when ecrecover returns the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  file: contracts/staker/ImpostorsStakerClaim.sol
  line: 45
  has: address public immutable signer;
  says: the signer is immutable, set once in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  fn: signer()(address)
  is: '0x9999c181c5F6a970FbeA7ED2E490581d5B5105F2'
  says: the claim signer at the block
  for:
  - action
- id: signer-code
  code: '0x9999c181c5f6a970fbea7ed2e490581d5b5105f2'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: sweep
  source: '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  file: contracts/staker/ImpostorsStakerClaim.sol
  line: 221
  has: external onlyOwner nonReentrant
  says: the owner can sweep tokens and ETH without a signature
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: unlock
  source: '0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5'
  file: contracts/staker/ImpostorsStakerClaim.sol
  lines:
  - 174
  - 183
  has: ITiny721(impostors).lockTransfer(impostorId, false);
  says: a claim also unlocks the claimant's staked Impostors
  for:
  - what
- id: "who-sends"
  source: "0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5"
  file: "contracts/staker/ImpostorsStakerClaim.sol"
  line: 150
  has: "if (claimed[_msgSender()]) {"
  says: "claim acts for its sender: claimants send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0x3110ef5f612208724ca51f5761a69081809f03b7"
  data: "0x33b5727400000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000000"
  from: "0x77773f1e2ca26c2bd69e06e65d51800fbef1b468"
  is: "0x"
  says: "the Impostors collection's owner can unlock a staked token by a direct call, with no signature"
  for:
  - notes
  - what
- id: staker
  call: "0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5"
  fn: "staker()(address)"
  is: "0xf9936bc175f4777d85351738ef869b3ad7e7072d"
  says: "the staker that holds the positions"
  for:
  - notes
- id: other-unlock
  source: "0xf9936bc175f4777d85351738ef869b3ad7e7072d"
  file: "contracts/staker/ImpostorsStaker.sol"
  line: 555
  has: "item.lockTransfer(tokenId, false);"
  says: "the staker's own withdraw unlocks a staked Impostor"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-51ad9df0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the contract holds $0 and had 0 calls in 90 days; the card should state that the claim
    contract is dormant (a live owner could refill it) and that a claim also unlocks the claimant''s staked Impostors
    (the card was edited after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Impostors staker claim (verified): a claim passes only when ecrecover returns the immutable signer
    (line 126; 0x9999c181, plain, nonce 0), no ERC-1271 path. Re-rated from MEDIUM to INFORMATIONAL PQ-17. The refuter''s
    two objections are corrected: What happens now says a claim also unlocks the claimant''s staked Impostors (lines
    174-183) and that it holds no ETH today; whether staked Impostors can be unlocked another way if claims stop
    is a question, so it stays a candidate. The live owner can sweep without a signature.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs ecrecover == immutable signer (ImpostorsStakerClaim.sol:126, :45), set only in the constructor; no setter or ERC-1271 path; signer has no code"
  claims: "e53c4ac75be336eeaa1af49416f258587d36e3afbbaeb759b8b867f689ab9c54"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validClaim compares ecrecover to immutable signer (lines 45, 85, 126), no setter or 1271; claim unlocks staked token, owner can sweep/unlock unsigned (sweep, exit); signer no code; claimants lose, unfixed third-party"
  claims: "3e120ed1516849ab145683e36bbbbf4feb6524fcf7883fc02e6e1bdbca622da0"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validClaim compares ecrecover to immutable signer (lines 45, 85, 126), no setter or 1271; claim unlocks staked token, staker withdraw and collection owner unlock unsigned; signer no code; claimants lose, unfixed third-party"
  claims: "85a3faaf20962718294490644bb3c89e51f3e52ce463bd5b8cac6999ed1ce493"
related: []
---

## What happens

This contract pays Impostors genesis season token claims, and unlocks the claimant's staked Impostors, when the caller presents a signature from one signer set at deployment. If that signer's account takes real code, no claim passes. Claimants cannot make it vouch. It holds no ETH today.

## Evidence

- [validClaim](https://etherscan.io/address/0x51ad9df02902fe652ea039fea7f4b23bc2d1e9b5#code) accepts a claim only when ecrecover returns the immutable signer.

## Reviewer notes

### Mechanism

claim (lines 141-205) calls validClaim (lines 102-127), which recovers the EIP-712 digest of (claimant, asset, amount) with ecrecover and compares it with the immutable signer (line 45, set in the constructor at line 85). There is no setter, no ERC-1271 path and no proxy. On success it unlocks the caller's staked Impostors and transfers the asset. The owner can sweep any token or ETH (lines 217-232) without a signature, so nothing is locked. At the block the signer 0x9999c181c5f6a970fbea7ed2e490581d5b5105f2 has no code and nonce 0 (presumed live), and the contract holds no ETH. Amended text: claimants need the key's signature and lose the claim and unlock when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). A staked Impostor whose claim is refused isn't stuck: the collection's owner unlocks it by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: validClaim has none (lines 102-127).
- Ruled out: a way to replace the signer: it is immutable and there is no proxy.
- Ruled out: funds locked: the owner can sweep with no signature (lines 217-232), and the contract holds no ETH at the block.
- Staked Impostors are not stuck: the staker's own withdraw unlocks them (other-unlock), and the collection's owner can also unlock by a direct call (exit), with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the other way to unlock was found: the staker's own withdraw.
