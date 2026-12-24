---
id: bootstrapballot-f1e667f4-fixed-signer
format: 2
title: Salty's airdrop ballot stops authorizing claims if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, voters lose the airdrop share and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  name: BootstrapBallot
  code: verified
  code_url: https://etherscan.io/address/0xf1e667f40460ec3327f1bb57d686f568d474b02c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while Airdrop 2 authorizations are still needed; no function
  can replace it.
evidence_level: source
checks:
- id: const
  source: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  file: src/SigningTools.sol
  line: 9
  has: address constant public EXPECTED_SIGNER = 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa;
  says: the signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  file: src/SigningTools.sol
  lines:
  - 26
  - 28
  has: return (recoveredAddress == EXPECTED_SIGNER);
  says: the recovered address must equal the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: auth2
  source: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  file: src/launch/BootstrapBallot.sol
  lines:
  - 110
  - 114
  has: airdrop2.authorizeWallet(msg.sender, saltAmount);
  says: authorizeAirdrop2 authorizes a user's Airdrop 2 share after the signature check
  for:
  - evidence-2
  - what
  - whose
- id: final
  call: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  fn: ballotFinalized()(bool)
  is: 'true'
  says: the ballot is finalized, so vote is closed
  for:
  - what
- id: open
  call: '0x69b1402e1399ec73ef775c37269a07592ffc91bf'
  fn: claimingAllowed()(bool)
  is: 'false'
  says: Airdrop 2 claiming has not been opened
  for:
  - action
  - what
- id: guard
  source: '0x69b1402e1399ec73ef775c37269a07592ffc91bf'
  file: src/launch/Airdrop.sol
  lines:
  - 44
  - 45
  has: require( claimingStartTimestamp == 0, "Cannot authorize after claiming is allowed" );
  says: authorization only before claiming starts, and only from the ballot
  for:
  - what
- id: ts2
  call: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  fn: claimableTimestamp2()(uint256)
  is: '1717545612'
  says: Airdrop 2's scheduled end, 2024-06-05
  for:
  - what
- id: fin-ok
  call: '0xf1e667f40460ec3327f1bb57d686f568d474b02c'
  data: '0x696703c0'
  is: 0x
  says: finalizeAirdrop2 succeeds for any caller at the block
  for:
  - what
- id: not-started
  call: '0x69b1402e1399ec73ef775c37269a07592ffc91bf'
  fn: claimingStartTimestamp()(uint256)
  is: '0'
  says: Airdrop 2 claiming not started
  for:
  - what
- id: salt-held
  call: '0xf2fed4a7a8d1cc2db73ae0439e07db21d0d58bd9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x69b1402e1399ec73ef775c37269a07592ffc91bf'
  is: '3000000000000000000000000'
  says: Airdrop 2 holds 3,000,000 SALT
  for:
  - what
- id: "who-sends"
  source: "0xf1e667f40460ec3327f1bb57d686f568d474b02c"
  file: "src/launch/BootstrapBallot.sol"
  line: 110
  has: "bytes32 messageHash = keccak256(abi.encodePacked(uint256(2), block.chainid, saltAmount, msg.sender));"
  says: "authorizeAirdrop2 acts for its sender: the user sends it with the signature"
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
- who: r-f1e667f4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: should add that Airdrop 2''s scheduled end passed on 2024-06-05 and anyone can call finalizeAirdrop2,
    which closes authorization for good (Airdrop.sol 45); 3,000,000 SALT await claims (the card was edited after
    this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Salty BootstrapBallot (verified): vote and authorizeAirdrop2 accept only a signature from EXPECTED_SIGNER,
    a constant (SigningTools.sol line 9), recovered with all gas, no setter or proxy. Voting is finalized; Airdrop
    2 (3,000,000 SALT) authorizes until claiming starts, which anyone may trigger since 2024-06-05. Re-rated from
    MEDIUM to INFORMATIONAL PQ-17. The refuter''s objection is corrected: the card now says Airdrop 2''s authorization
    ends when anyone calls finalizeAirdrop2, and what it holds.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizeAirdrop2 (BootstrapBallot.sol:110-114) needs a signature from the constant EXPECTED_SIGNER (SigningTools.sol:9,28); Airdrop 2 is still open at the block"
  claims: "8c565607f0becb129eeafded569355eee258b70b2e9e618a13b30d8b54b3e778"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: voters hold the key's signature and lose the airdrop share; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "2f90a3772a929afcce0c9d4964d382ecce54011fc5ab5dc43a89d78fe78cd30b"
related: []
---

## What happens

This ballot authorizes airdrop shares with a signature from one key fixed in its code. If its account takes real code, voters get no share and cannot make it vouch; a 7702 delegation still works. Voting is closed; Airdrop 2 still authorizes shares until claiming starts, which anyone may trigger.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xf1e667f40460ec3327f1bb57d686f568d474b02c#code) recovers the signature and compares it with the constant EXPECTED_SIGNER.
- [authorizeAirdrop2](https://etherscan.io/address/0xf1e667f40460ec3327f1bb57d686f568d474b02c#code) requires that signature before it authorizes a wallet's Airdrop 2 share.

## Reviewer notes

### Mechanism

vote (BootstrapBallot.sol 57-76) and authorizeAirdrop2 (105-115) hash (round, chainid, saltAmount, msg.sender) and call SigningTools._verifySignature, which recovers with OpenZeppelin ECDSA (Solidity ecrecover, all gas) and requires the result to equal the constant EXPECTED_SIGNER 0x1234519DCA2ef23207E1CA7fd70b96f281893bAa. No setter, no proxy. At the block ballotFinalized is true, so vote is closed for good; airdrop2.claimingAllowed is false and finalizeAirdrop2 has not been called, so authorizeAirdrop2 still runs. Airdrop.sol 44-45 lets authorizeWallet run only while claimingStartTimestamp is 0; finalizeAirdrop2 (BootstrapBallot.sol 119-124), open to anyone once claimableTimestamp2 (1717545612, 2024-06-05) has passed, starts claiming through allowClaiming and so ends authorization for good; a call to it succeeds at the block (refuter's reading). Amended text: voters send the key's signature and lose the airdrop share when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: none, only the recovered address is compared (SigningTools 26-28).
- Ruled out: fixed gas: recovery is Solidity ecrecover via OpenZeppelin, all gas forwarded.
- Ruled out: signer state: the signer has no code and nonce 0 at the block, so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
